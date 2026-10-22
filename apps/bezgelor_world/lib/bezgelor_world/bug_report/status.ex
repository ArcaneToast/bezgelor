defmodule BezgelorWorld.BugReport.Status do
  @moduledoc """
  How a bead in the `br` tracker becomes a report status (docs/design/bug-reports.md,
  "What staff do with a bead"). Pure.

  | bead | report status |
  |---|---|
  | open or deferred, no `confirmed` label | `filed` |
  | `in_progress`, or the label `confirmed` | `confirmed` |
  | closed, label `duplicate` or reason starting "Duplicate" | `duplicate` |
  | closed, label `wontfix` or reason starting "Won't fix" / "Wontfix" | `wont_fix` |
  | closed, label `fixed` or reason starting "Fixed" / "Completed" | `fixed` |
  | closed, anything else | `closed` |

  The player-visible reply note is the last bead comment that starts with `Reply to player:`
  (`reply_note/1`); without one the standard text of the status is used.
  """

  @final ~w(fixed wont_fix duplicate closed)
  @notify ~w(confirmed fixed wont_fix duplicate closed)

  @doc "Statuses that end the report."
  def final, do: @final

  @doc "Statuses the player is mailed about."
  def notify, do: @notify

  @doc "The report status for a bead map (br's JSON: `status`, `labels`, `close_reason`)."
  @spec from_bead(map()) :: String.t()
  def from_bead(bead) do
    labels = bead |> Map.get("labels", []) |> List.wrap()
    reason = bead |> Map.get("close_reason") |> to_string() |> String.trim()

    case Map.get(bead, "status") do
      "closed" -> closed(labels, reason)
      "in_progress" -> "confirmed"
      _ -> if "confirmed" in labels, do: "confirmed", else: "filed"
    end
  end

  defp closed(labels, reason) do
    cond do
      "duplicate" in labels or starts?(reason, ~r/^duplicate/i) -> "duplicate"
      "wontfix" in labels or starts?(reason, ~r/^won'?t ?fix/i) -> "wont_fix"
      "fixed" in labels or starts?(reason, ~r/^(fixed|completed)/i) -> "fixed"
      true -> "closed"
    end
  end

  defp starts?(reason, regex), do: Regex.match?(regex, reason)

  @doc "The note for the player from a bead's comments, or nil."
  @spec reply_note(map()) :: String.t() | nil
  def reply_note(bead), do: comment(bead, "Reply to player")

  @doc """
  The text of the bead's last comment that starts with `prefix` and a colon (any case), without
  the prefix, at most 600 characters; nil when there is none. Staff mark text for players this way
  (`Reply to player:`, `Known issue:`, `Workaround:`, `GM workaround:`, `Retest:`); no other
  comment text ever leaves the tracker.
  """
  @spec comment(map(), String.t()) :: String.t() | nil
  def comment(bead, prefix) do
    regex = ~r/^\s*#{Regex.escape(prefix)}:\s*(.+)$/is

    bead
    |> Map.get("comments", [])
    |> List.wrap()
    |> Enum.reverse()
    |> Enum.find_value(fn comment ->
      case Regex.run(regex, to_string(comment["text"])) do
        [_, text] -> text |> String.trim() |> String.slice(0, 600)
        _ -> nil
      end
    end)
  end

  @doc """
  The commit a bead's close reason names (`Fixed: objective 767 counts (4f2a9c1)`): the first
  word of 7 to 40 hex digits with at least one digit and one letter, so neither a report number
  nor an English word is taken for one; nil when there is none.
  """
  @spec fix_commit(map()) :: String.t() | nil
  def fix_commit(bead) do
    ~r/\b[0-9a-f]{7,40}\b/i
    |> Regex.scan(to_string(Map.get(bead, "close_reason")))
    |> Enum.map(&(&1 |> hd() |> String.downcase()))
    |> Enum.find(&(&1 =~ ~r/[0-9]/ and &1 =~ ~r/[a-f]/))
  end

  @doc "When the bead was closed (`closed_at`), or nil."
  @spec closed_at(map()) :: DateTime.t() | nil
  def closed_at(bead) do
    with at when is_binary(at) <- Map.get(bead, "closed_at"),
         {:ok, dt, _} <- DateTime.from_iso8601(at) do
      dt
    else
      _ -> nil
    end
  end

  @doc "The ids in a bead's labels `<prefix>-<id>` (`quest-3480`), in order."
  @spec label_ids(map(), String.t()) :: [integer()]
  def label_ids(bead, prefix) do
    for label <- List.wrap(Map.get(bead, "labels", [])),
        [_, id] <- [Regex.run(~r/^#{Regex.escape(prefix)}-(\d+)$/, to_string(label))],
        uniq: true,
        do: String.to_integer(id)
  end
end
