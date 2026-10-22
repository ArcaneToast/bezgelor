defmodule BezgelorWorld.BugReport.Replies do
  @moduledoc """
  The mail a player gets when staff decide about their report (docs/design/bug-reports.md).

  It is a system mail through the existing mail system (`BezgelorWorld.Mail.send_system/2`,
  sender "Game Master", no attachments, `source: "bug_report"` in the mail log). The text is
  short and plain; staff can add a sentence of their own with a bead comment that starts with
  `Reply to player:` (`BezgelorWorld.BugReport.Status.reply_note/1`).
  """

  alias BezgelorDb.Schema.BugReport
  alias BezgelorWorld.BugReport.Categories

  require Logger

  @doc "The subject and message for a report in `status`."
  @spec text(BugReport.t(), String.t(), String.t() | nil) :: {String.t(), String.t()}
  def text(%BugReport{} = report, status, note \\ nil) do
    thanks =
      "Thank you for your report about #{about(report)}#{sent_on(report)}." <> quoted(report)

    {subject, body} =
      case status do
        "confirmed" ->
          {"We can see the problem",
           thanks <>
             "We looked into it and we can see the problem too. " <>
             "We are working on it and will write to you again when it is fixed."}

        "fixed" ->
          {"Fixed: thank you",
           thanks <>
             "We fixed it. It may take until the next server update " <>
             "before you see the change. Thank you for helping us make the game better."}

        "wont_fix" ->
          {"About your report",
           thanks <>
             "We looked at it carefully. For now it will stay as it is, " <>
             "or we cannot change it at the moment, so we closed the report. We are glad you told us."}

        # The player checked the fix and said it works (`BezgelorWorld.BugReport.Retest`).
        "verified" ->
          {"Thank you for checking",
           "Thank you for checking our fix for #{about(report)}#{sent_on(report)}. " <>
             "We are glad it works for you now, so we closed your report. " <>
             "Players like you make the game better."}

        "duplicate" ->
          {"Someone else found it too",
           thanks <>
             "Another player reported the same problem, so we joined " <>
             "the two reports. We will keep working on it from there."}

        _ ->
          {"About your report",
           thanks <> "We looked at it and closed it. Thank you for telling us."}
      end

    body = if note in [nil, ""], do: body, else: body <> "\n\n" <> note
    {subject, body}
  end

  defp about(%BugReport{context: ctx, area: area}) do
    case get_in(ctx || %{}, ["quest", "title"]) do
      nil -> "\"#{String.downcase(Categories.area_label(area))}\""
      title -> "the quest \"#{title}\""
    end
  end

  # " of 21 October": the day the report was sent, so a player with several reports knows which one.
  defp sent_on(%BugReport{inserted_at: %{day: day} = at}),
    do: " of #{day} #{Calendar.strftime(at, "%B")}"

  defp sent_on(_report), do: ""

  # The player's own words (up to @quote_length characters), then a paragraph break before the decision.
  @quote_length 160

  defp quoted(%BugReport{description: text}) when is_binary(text) do
    case text |> String.split() |> Enum.join(" ") do
      "" -> " "
      words -> "\n\nYou wrote: \"#{shorten(words)}\"\n\n"
    end
  end

  defp quoted(_report), do: " "

  defp shorten(text) do
    if String.length(text) <= @quote_length do
      text
    else
      cut = String.slice(text, 0, @quote_length)

      cut =
        case String.split(cut, " ") do
          [_single] -> cut
          words -> words |> Enum.drop(-1) |> Enum.join(" ")
        end

      String.trim_trailing(cut, ".,;:!? ") <> "…"
    end
  end

  @doc """
  Mail the reply for `report` (already updated to `status`). `{:ok, mail}` or `{:error, reason}`;
  the sync job tries again on its next run after an error.
  """
  @spec send(BugReport.t(), String.t(), String.t() | nil) :: {:ok, term()} | {:error, term()}
  def send(%BugReport{character_id: nil}, _status, _note), do: {:error, :no_character}

  def send(%BugReport{} = report, status, note) do
    {subject, message} = text(report, status, note)

    BezgelorWorld.Mail.send_system(report.character_id,
      sender: {:name, "Game Master"},
      subject: subject,
      message: message,
      source: "bug_report"
    )
  end
end
