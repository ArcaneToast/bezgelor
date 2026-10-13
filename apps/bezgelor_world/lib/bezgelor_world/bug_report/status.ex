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
  def reply_note(bead) do
    bead
    |> Map.get("comments", [])
    |> List.wrap()
    |> Enum.reverse()
    |> Enum.find_value(fn comment ->
      case Regex.run(~r/^\s*Reply to player:\s*(.+)$/is, to_string(comment["text"])) do
        [_, note] -> note |> String.trim() |> String.slice(0, 600)
        _ -> nil
      end
    end)
  end
end
