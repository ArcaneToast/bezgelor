defmodule BezgelorWorld.BugReport.Sync do
  @moduledoc """
  The sync job between the reports in Postgres and the beads in the `br` tracker
  (docs/design/bug-reports.md). `run/1` is what the scheduled process
  (`BezgelorWorld.BugReport.Syncer`) and `mix bezgelor.bugs.sync` call.

  One run:

  1. `br list --label player-report` once: every bead, open and closed.
  2. **File**: each report without a bead gets one (`br create`, labels `player-report`,
     `area-*`, the external reference `bugreport:<id>`). A bead that already carries the
     reference (a run that died between `br create` and the database write) is adopted, not
     duplicated.
  3. **Mirror**: each report with a bead takes its status from the bead
     (`BezgelorWorld.BugReport.Status`); a change emits `bug.status_changed`.
  4. **Reply**: when the status is one the player is told about and was not told yet, the
     player is mailed (`BezgelorWorld.BugReport.Replies`, the bead's `Reply to player:` comment
     is added). The status is marked as told only after the mail was stored, so a failed mail is
     retried by the next run and never sent twice.

  Safe to run twice, and from two nodes at once: every step is a compare against the stored
  state, and `bead_id` is unique. Returns a summary map; errors from `br` stop the run (nothing
  half-done is left that the next run cannot finish).
  """

  alias BezgelorDb.BugReports
  alias BezgelorWorld.BugReport.{Bead, Br, Replies, Status}

  require Logger

  @type summary :: %{
          filed: non_neg_integer(),
          adopted: non_neg_integer(),
          changed: non_neg_integer(),
          mailed: non_neg_integer(),
          mail_failed: non_neg_integer()
        }

  @doc """
  Run one sync. `opts` go to `Br` (`:workspace`, `:br_path`); `:reply` (default true) turns the
  mails off.
  """
  @spec run(keyword()) :: {:ok, summary()} | {:error, term()}
  def run(opts \\ []) do
    started = System.monotonic_time(:millisecond)

    with {:ok, beads} <- Br.list_reports(opts) do
      by_id = Map.new(beads, &{&1["id"], &1})
      by_ref = beads |> Enum.filter(& &1["external_ref"]) |> Map.new(&{&1["external_ref"], &1})

      summary = %{filed: 0, adopted: 0, changed: 0, mailed: 0, mail_failed: 0}

      with {:ok, summary, new_ids} <- file_new(summary, by_ref, opts),
           {:ok, summary} <- mirror(summary, by_id, new_ids, opts) do
        if summary |> Map.values() |> Enum.sum() > 0 do
          Logger.info(
            "[BugReport] sync: #{summary.filed} filed, #{summary.adopted} adopted, #{summary.changed} changed, " <>
              "#{summary.mailed} mailed (#{System.monotonic_time(:millisecond) - started} ms)"
          )
        end

        :telemetry.execute([:bezgelor, :bug, :sync], Map.merge(summary, %{count: 1, duration_ms: System.monotonic_time(:millisecond) - started}), %{})
        {:ok, summary}
      end
    else
      {:error, reason} = error ->
        Logger.warning("[BugReport] sync failed: #{inspect(reason)}")
        error
    end
  end

  # -- filing -----------------------------------------------------------------------------

  defp file_new(summary, by_ref, opts) do
    BugReports.unfiled()
    |> Enum.reduce_while({:ok, summary, MapSet.new()}, fn report, {:ok, summary, new_ids} ->
      case by_ref[Bead.external_ref(report.id)] do
        nil ->
          case Br.create(Bead.build(report), opts) do
            {:ok, bead_id} ->
              link(report, bead_id)
              {:cont, {:ok, %{summary | filed: summary.filed + 1}, MapSet.put(new_ids, bead_id)}}

            {:error, reason} ->
              {:halt, {:error, {:create_failed, report.id, reason}}}
          end

        bead ->
          link(report, bead["id"])
          {:cont, {:ok, %{summary | adopted: summary.adopted + 1}, new_ids}}
      end
    end)
  end

  defp link(report, bead_id) do
    case BugReports.update(report, %{bead_id: bead_id, bead_status: "open", status: "filed", synced_at: DateTime.utc_now()}) do
      {:ok, report} ->
        Logger.info("[BugReport] report #{report.id} filed as #{bead_id}")
        Bezgelor.Events.emit(:bug_filed, %{bug_report_id: report.id, bead_id: bead_id, area: report.area})

      {:error, changeset} ->
        Logger.warning("[BugReport] report #{report.id}: bead #{bead_id} could not be linked: #{inspect(changeset.errors)}")
    end
  end

  # -- mirroring and replying -------------------------------------------------------------

  defp mirror(summary, by_id, new_ids, opts) do
    summary =
      Enum.reduce(BugReports.with_bead(), summary, fn report, summary ->
        case by_id[report.bead_id] do
          nil ->
            # A bead made in this very run is not in the list read at its start; the next run mirrors it.
            unless MapSet.member?(new_ids, report.bead_id),
              do: Logger.warning("[BugReport] report #{report.id}: bead #{report.bead_id} is not in the tracker (deleted?)")

            summary

          bead ->
            mirror_one(summary, report, bead, opts)
        end
      end)

    {:ok, summary}
  end

  defp mirror_one(summary, report, bead, opts) do
    status = Status.from_bead(bead)
    needs_note? = status in Status.notify() and report.notified_status != status
    note = if needs_note?, do: note_for(bead, opts)

    {report, summary} =
      if status != report.status or bead["status"] != report.bead_status or (note && note != report.reply_note) do
        previous = report.status
        attrs = %{status: status, bead_status: bead["status"], synced_at: DateTime.utc_now()}
        attrs = if note, do: Map.put(attrs, :reply_note, note), else: attrs

        case BugReports.update(report, attrs) do
          {:ok, updated} ->
            if previous != status do
              Logger.info("[BugReport] report #{updated.id}: #{previous} -> #{status} (bead #{updated.bead_id})")

              Bezgelor.Events.emit(:bug_status_changed, %{
                bug_report_id: updated.id,
                character_id: updated.character_id,
                account_id: updated.account_id,
                from: previous,
                to: status,
                bead_id: updated.bead_id
              })

              # A player with the Field Kit open sees it at once; the reply mail still follows.
              BezgelorWorld.FieldKit.push(updated.character_id, "bug.status", %{
                report_id: updated.id,
                status: status,
                status_text: BezgelorDb.Schema.BugReport.status_text(status)
              })
            end

            {updated, if(previous != status, do: %{summary | changed: summary.changed + 1}, else: summary)}

          {:error, _} ->
            {report, summary}
        end
      else
        {report, summary}
      end

    if needs_note? and Keyword.get(opts, :reply, true), do: reply(summary, report, status), else: summary
  end

  # The comments are only in `br show`, so read them only when a reply is about to be sent.
  defp note_for(bead, opts) do
    case bead do
      %{"comments" => comments} when is_list(comments) -> Status.reply_note(bead)
      _ ->
        case Br.show(bead["id"], opts) do
          {:ok, full} -> Status.reply_note(full)
          _ -> nil
        end
    end
  end

  defp reply(summary, report, status) do
    case Replies.send(report, status, report.reply_note) do
      {:ok, mail} ->
        {:ok, _} = BugReports.update(report, %{notified_status: status, notified_at: DateTime.utc_now()})

        Bezgelor.Events.emit(:bug_reply_sent, %{
          bug_report_id: report.id,
          character_id: report.character_id,
          account_id: report.account_id,
          status: status,
          mail_id: mail.id
        })

        %{summary | mailed: summary.mailed + 1}

      {:error, reason} ->
        Logger.warning("[BugReport] report #{report.id}: the reply mail failed (#{inspect(reason)}); the next sync tries again")
        %{summary | mail_failed: summary.mail_failed + 1}
    end
  end
end
