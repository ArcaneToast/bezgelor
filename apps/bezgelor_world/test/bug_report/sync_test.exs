defmodule BezgelorWorld.BugReport.SyncTest do
  @moduledoc """
  The sync job against a real `br` in a temporary workspace: a bead per new report, no duplicates,
  status mirrored back, the player mailed once per decision (docs/design/bug-reports.md).
  Skipped when the `br` command is not installed.
  """
  use BezgelorDb.DataCase, async: false
  @moduletag no_client_data: :database

  import Ecto.Query, only: [from: 2]

  import BezgelorWorld.BugReportFixtures

  alias BezgelorDb.BugReports
  alias BezgelorDb.Mail, as: MailDb
  alias BezgelorWorld.BugReport.{Bead, Br, Reports, Sync, Triage}

  @moduletag skip: System.find_executable("br") == nil && "br is not installed"

  setup do
    {account, character} = account_with_character()
    dir = br_workspace()
    on_exit(fn -> File.rm_rf(dir) end)
    {:ok, account: account, character: character, session: session(account, character), dir: dir, opts: [workspace: dir]}
  end

  defp file_report(ctx, attrs \\ %{}, context \\ nil) do
    context = context || %{"character" => %{"name" => ctx.character.name, "class_name" => "Warrior", "level" => 3}, "quest" => %{"id" => 7, "title" => "Hunting Nex", "state" => "accepted", "objectives" => []}}
    attrs = Map.merge(%{area: :quest, quest_id: 7, issue: "didnt_count", description: "does not count"}, attrs)
    {:ok, report} = Reports.file(ctx.session, attrs, context: context, now: DateTime.add(DateTime.utc_now(), 10_000 * System.unique_integer([:positive]), :second))
    report
  end

  defp br!(ctx, args) do
    {out, 0} = System.cmd("br", args ++ ["--json"], cd: ctx.dir, env: [{"RUST_LOG", "error"}], stderr_to_stdout: false)
    out
  end

  defp bead(ctx, id) do
    {:ok, b} = Br.show(id, ctx.opts)
    b
  end

  defp mails(ctx), do: MailDb.list_all(ctx.character.id)

  test "a new report becomes a bead with the labels, the link and no names", ctx do
    report = file_report(ctx)

    assert {:ok, %{filed: 1, adopted: 0, changed: 0, mailed: 0}} = Sync.run(ctx.opts)

    report = BugReports.get(report.id)
    assert report.status == "filed"
    assert "bz-" <> _ = report.bead_id

    bead = bead(ctx, report.bead_id)
    assert bead["external_ref"] == "bugreport:#{report.id}"
    assert Enum.sort(bead["labels"]) == ["area-quest", "player-report", "quest-7", "source-chat"]
    assert bead["title"] =~ "Hunting Nex"
    assert bead["description"] =~ "does not count"
    refute bead["description"] =~ ctx.character.name
    assert bead["issue_type"] == "bug"
  end

  test "a second run changes nothing (no duplicate beads)", ctx do
    file_report(ctx)
    assert {:ok, %{filed: 1}} = Sync.run(ctx.opts)
    assert {:ok, %{filed: 0, adopted: 0, changed: 0, mailed: 0}} = Sync.run(ctx.opts)
    assert {:ok, beads} = Br.list_reports(ctx.opts)
    assert length(beads) == 1
  end

  test "a bead made before a crash is adopted, not duplicated", ctx do
    report = file_report(ctx)
    {:ok, id} = Br.create(Bead.build(report), ctx.opts)

    assert {:ok, %{filed: 0, adopted: 1}} = Sync.run(ctx.opts)
    assert BugReports.get(report.id).bead_id == id
    assert {:ok, [_one]} = Br.list_reports(ctx.opts)
  end

  test "confirmed, then fixed with a note: status mirrored, the player mailed once for each", ctx do
    report = file_report(ctx)
    {:ok, _} = Sync.run(ctx.opts)
    bead_id = BugReports.get(report.id).bead_id

    br!(ctx, ["update", bead_id, "--add-label", "confirmed"])
    assert {:ok, %{changed: 1, mailed: 1}} = Sync.run(ctx.opts)
    r = BugReports.get(report.id)
    assert r.status == "confirmed" and r.notified_status == "confirmed"
    assert [mail] = mails(ctx)
    assert mail.subject == "We can see the problem"
    assert mail.message =~ "Hunting Nex"
    assert mail.sender_name == "Game Master"

    # Nothing new: no second mail.
    assert {:ok, %{changed: 0, mailed: 0}} = Sync.run(ctx.opts)
    assert length(mails(ctx)) == 1

    br!(ctx, ["comments", "add", bead_id, "Reply to player: It counts again after the next restart."])
    br!(ctx, ["close", bead_id, "--reason", "Fixed: objective 767 now counts"])
    assert {:ok, %{changed: 1, mailed: 1}} = Sync.run(ctx.opts)

    r = BugReports.get(report.id)
    assert r.status == "fixed"
    assert r.bead_status == "closed"
    assert r.reply_note == "It counts again after the next restart."
    assert [fixed, _confirmed] = Enum.sort_by(mails(ctx), & &1.id, :desc)
    assert fixed.subject =~ "Fixed"
    assert fixed.message =~ "It counts again after the next restart."

    assert {:ok, %{mailed: 0}} = Sync.run(ctx.opts)
    assert length(mails(ctx)) == 2
  end

  test "won't fix and duplicate close with their own replies", ctx do
    r1 = file_report(ctx)
    r2 = file_report(ctx)
    {:ok, _} = Sync.run(ctx.opts)
    b1 = BugReports.get(r1.id).bead_id
    b2 = BugReports.get(r2.id).bead_id

    br!(ctx, ["close", b1, "--reason", "Won't fix: as designed"])
    br!(ctx, ["update", b2, "--add-label", "duplicate"])
    br!(ctx, ["close", b2, "--reason", "Duplicate of #{b1}"])
    assert {:ok, %{changed: 2, mailed: 2}} = Sync.run(ctx.opts)

    assert BugReports.get(r1.id).status == "wont_fix"
    assert BugReports.get(r2.id).status == "duplicate"
    subjects = Enum.map(mails(ctx), & &1.subject)
    assert "About your report" in subjects
    assert "Someone else found it too" in subjects
  end

  test "a failed mail is retried by the next run and never sent twice", ctx do
    {:ok, orphan} =
      BugReports.create(%{account_id: ctx.account.id, character_id: 999_999_999, character_name: "Gone", source: "chat", area: "other", description: "x"})

    {:ok, _} = Sync.run(ctx.opts)
    bead_id = BugReports.get(orphan.id).bead_id
    br!(ctx, ["close", bead_id, "--reason", "Fixed: yes"])

    assert {:ok, %{changed: 1, mailed: 0, mail_failed: 1}} = Sync.run(ctx.opts)
    assert BugReports.get(orphan.id).notified_status == nil

    # The character exists again (re-point the report); the next run delivers.
    orphan_id = orphan.id
    BezgelorDb.Repo.update_all(from(r in BezgelorDb.Schema.BugReport, where: r.id == ^orphan_id), set: [character_id: ctx.character.id])
    assert {:ok, %{mailed: 1}} = Sync.run(ctx.opts)
    assert {:ok, %{mailed: 0}} = Sync.run(ctx.opts)
  end

  test "the sync events are emitted: bug.filed, bug.status_changed, bug.reply_sent", ctx do
    test_pid = self()
    handler = "sync-events-#{System.unique_integer([:positive])}"

    :telemetry.attach_many(
      handler,
      [[:bezgelor, :bug, :filed], [:bezgelor, :bug, :status_changed], [:bezgelor, :bug, :reply_sent]],
      fn event, _m, meta, _ -> send(test_pid, {:event, List.last(event), meta}) end,
      nil
    )

    on_exit(fn -> :telemetry.detach(handler) end)

    report = file_report(ctx)
    {:ok, _} = Sync.run(ctx.opts)
    assert_receive {:event, :filed, %{bead_id: _}}
    br!(ctx, ["close", BugReports.get(report.id).bead_id, "--reason", "Fixed: x"])
    {:ok, _} = Sync.run(ctx.opts)
    assert_receive {:event, :status_changed, %{from: "filed", to: "fixed"}}
    assert_receive {:event, :reply_sent, %{status: "fixed"}}
  end

  test "no br or no workspace is an error, not a crash", ctx do
    assert {:error, :br_not_found} = Sync.run(workspace: ctx.dir, br_path: "/nonexistent/br")
    empty = Path.join(System.tmp_dir!(), "no-beads-#{System.unique_integer([:positive])}")
    File.mkdir_p!(empty)
    on_exit(fn -> File.rm_rf(empty) end)
    assert {:error, _} = Sync.run(workspace: empty)
  end

  test "the triage inbox lists untriaged beads with their report, groups duplicates and flags guesses", ctx do
    quest = %{"id" => 7, "title" => "Hunting Nex", "state" => "accepted", "objectives" => [%{"id" => 767, "done" => false, "progress" => 0, "max" => 10}]}
    context = %{"quest" => quest}
    a = file_report(ctx, %{}, context)
    b = file_report(ctx, %{description: "same thing"}, context)
    c = file_report(ctx, %{area: :housing, quest_id: nil, issue: nil, description: "my door"}, %{})
    {:ok, _} = Sync.run(ctx.opts)

    br!(ctx, ["update", BugReports.get(c.id).bead_id, "--add-label", "triaged"])

    {:ok, items} = Triage.inbox(ctx.opts)
    assert Enum.map(items, & &1.report.id) |> Enum.sort() == [a.id, b.id]
    assert [%{key: {:quest, 7, 767}, items: [_, _]}] = Triage.group(items)

    index = Triage.parse_delta("### Quest spawns\n\nGuesses (1 of 2 records)\n\n* `spawns[0]` Nex Scout: objective 767 has no marker: guess\n")
    text = Triage.render(items, index)
    assert text =~ "2 untriaged player report(s) in 1 group(s)"
    assert text =~ "likely the same problem"
    assert text =~ "GUESS"
    assert text =~ "wildstar-delta.md:5"

    {:ok, all} = Triage.inbox([all: true] ++ ctx.opts)
    assert length(all) == 3
  end
end
