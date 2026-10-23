defmodule BezgelorWorld.BugReport.ReleaseNotes do
  @moduledoc """
  The release notes shipped with the server: `apps/bezgelor_world/priv/release_notes.json`, read at
  compile time (a malformed file stops the build, with the reason from `Parser.parse/1`).

  One entry per release or deploy day, newest first:

      {"date": "2026-10-23", "title": "short plain title",
       "server": ["plain sentence", ...],
       "field_kit": {"version": "1.1.9", "items": ["plain sentence", ...]}}

  Either part may be left out, but not both. The text is for players: plain sentences, no issue
  ids, commit hashes, code names or markup. `tools/release_notes.py` writes the same entries as the
  player help page (`docs/players/release-notes.md`); the News tab and `/c news` read them through
  `BezgelorWorld.BugReport.News`.
  """

  alias BezgelorWorld.BugReport.ReleaseNotes.Parser

  @path Path.expand("../../../priv/release_notes.json", __DIR__)
  @external_resource @path

  @entries (case Parser.parse(File.read!(@path)) do
              {:ok, entries} -> entries
              {:error, reason} -> raise ArgumentError, "#{@path}: #{reason}"
            end)

  @typedoc "A checked entry: `date` (ISO 8601), `title`, the `server` and `field_kit` items, and the Field Kit version."
  @type entry :: %{
          date: String.t(),
          title: String.t(),
          server: [String.t()],
          field_kit: [String.t()],
          field_kit_version: String.t() | nil
        }

  @doc "The shipped entries, newest first. Checked when this module compiles."
  @spec entries() :: [entry()]
  def entries, do: @entries

  @doc "Checks the JSON text of a release notes file (see `Parser.parse/1`)."
  defdelegate parse(json), to: Parser

  @doc """
  The entry's plain body: the sections that have items, one bullet a line ("Server:" then "- ...",
  "Field Kit 1.1.9:" then "- ..."). Older add-ons and `/c news` show this text.
  """
  @spec body(entry()) :: String.t()
  def body(entry) do
    [
      section("Server:", entry.server),
      section(field_kit_heading(entry.field_kit_version), entry.field_kit)
    ]
    |> Enum.reject(&(&1 == ""))
    |> Enum.join("\n")
  end

  @doc "The heading of the Field Kit part: \"Field Kit 1.1.9:\" (or \"Field Kit:\" without a version)."
  @spec field_kit_heading(String.t() | nil) :: String.t()
  def field_kit_heading(nil), do: "Field Kit:"
  def field_kit_heading(version), do: "Field Kit #{version}:"

  defp section(_heading, []), do: ""
  defp section(heading, items), do: Enum.join([heading | Enum.map(items, &("- " <> &1))], "\n")
end
