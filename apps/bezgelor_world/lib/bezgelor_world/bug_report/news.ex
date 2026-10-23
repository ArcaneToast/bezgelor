defmodule BezgelorWorld.BugReport.News do
  @moduledoc """
  The News tab of the Field Kit and `/c news` (docs/design/field-kit.md, "News").

  Two parts, one source each:

  * **Fixes you helped with**: the account's own bug reports whose fix is in the running server
    (`BezgelorWorld.BugReport.Retest.state/2` is `:check`, waiting for the player's check, or
    `:works`, confirmed). Nothing is stored here; the retest queue decides, so a report reads the
    same on the News tab, in `/c bug list` and in the login line.
  * **Release notes**: the published notices of kind `release_notes` (`BezgelorDb.Notices.active/1`),
    which staff write in the portal. Their text is plain (notices cannot hold markup), newest
    first, at most `@max_notes`.

  `data/2` is what the add-on's `news` request answers; `chat_lines/2` is the same content as
  chat lines for a player without the add-on.
  """

  alias BezgelorDb.BugReports
  alias BezgelorDb.Notices
  alias BezgelorWorld.BugReport.{Chat, Retest}

  @max_notes 5
  @max_fixes 20

  @doc "The News tab's data: `%{fixes: [...], notes: [...]}`, plain lists of maps."
  @spec data(map() | nil, keyword()) :: %{fixes: [map()], notes: [map()]}
  def data(session, opts \\ []) do
    %{fixes: fixes(session, opts), notes: notes(opts)}
  end

  @doc "The fixes the account helped with that are deployed: `:check` (to confirm) or `:works`."
  @spec fixes(map() | nil, keyword()) :: [map()]
  def fixes(session, opts \\ [])

  def fixes(%{account_id: account_id}, opts) when is_integer(account_id) do
    account_id
    |> BugReports.fixed_for_account(@max_fixes)
    |> Enum.flat_map(fn report ->
      case Retest.state(report, opts) do
        :check -> [fix_entry(report, "check", opts)]
        :works -> [fix_entry(report, "works", opts)]
        _ -> []
      end
    end)
  end

  def fixes(_session, _opts), do: []

  defp fix_entry(report, state, opts) do
    Map.merge(Chat.facts(report), %{
      report_id: report.id,
      about: Retest.about(report),
      quest_id: report.quest_id,
      state: state,
      status_text: Retest.status_text(report, opts),
      note: report.reply_note
    })
  end

  @doc "The latest release notes published now, newest first."
  @spec notes(keyword()) :: [map()]
  def notes(opts \\ []) do
    now = Keyword.get(opts, :now, DateTime.utc_now())

    now
    |> Notices.active()
    |> Enum.filter(&(&1.kind == "release_notes"))
    |> Enum.sort_by(fn n -> {unix(n), n.id} end, :desc)
    |> Enum.take(@max_notes)
    |> Enum.map(fn n -> %{id: n.id, title: n.title, body: n.body || "", date: date(n)} end)
  end

  # Chronological order (DateTime structs do not compare as terms).
  defp unix(n), do: DateTime.to_unix(n.starts_at || n.inserted_at, :microsecond)

  defp date(%{starts_at: %DateTime{} = at}), do: at |> DateTime.to_date() |> Date.to_iso8601()
  defp date(%{inserted_at: %DateTime{} = at}), do: at |> DateTime.to_date() |> Date.to_iso8601()
  defp date(_), do: nil

  @doc """
  The same news as chat lines, for `/c news` and for a player without the add-on. The fix lines
  name the commands that answer them (the retest queue's own).
  """
  @spec chat_lines(map() | nil, keyword()) :: [String.t()]
  def chat_lines(session, opts \\ []) do
    %{fixes: fixes, notes: notes} = data(session, opts)

    fix_lines =
      case fixes do
        [] ->
          ["No fixes you reported are waiting for a check."]

        _ ->
          ["Fixes you reported:"] ++
            Enum.flat_map(fixes, fn f ->
              head =
                "  #{f.report_id}. #{f.about}: #{f.status_text}" <>
                  if(f.state == "check",
                    do:
                      " (/c bug confirm #{f.report_id}, or /c bug reopen #{f.report_id} <what happens>)",
                    else: ""
                  )

              [head] ++ Chat.detail_lines(f, "     ")
            end)
      end

    note_lines =
      case notes do
        [] -> ["No release notes yet."]
        _ -> ["Release notes:"] ++ Enum.map(notes, &note_line/1)
      end

    fix_lines ++ note_lines
  end

  defp note_line(%{title: title, body: body, date: date}) do
    head = if date, do: "  #{date} #{title}", else: "  #{title}"
    if body == "", do: head, else: head <> ": " <> body
  end
end
