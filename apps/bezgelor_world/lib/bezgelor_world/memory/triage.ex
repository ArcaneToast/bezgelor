defmodule BezgelorWorld.Memory.Triage do
  @moduledoc """
  The helper behind `mix bezgelor.memories` (docs/design/player-commands.md, "Triage of
  memories"): it lists the memories nobody has reviewed, grouped by creature, by quest and by
  zone, and flags those that touch a labelled guess in `docs/community/wildstar-delta.md`
  (the same matching as the bug triage, `BezgelorWorld.BugReport.Triage`).

  A memory is a *lead*, not a fact. A flag means "this memory is about something we guessed":
  it is a reason to look for a second source (`docs/research/2026-10-12-ground-truth-sources.md`),
  never a reason to change the data. The task decides nothing.

  ## Grouping

  A memory appears once under each key it has: its creature (the target, else the nearest
  encounter's boss), its quest, its zone. The groups with most memories come first, because
  several veterans remembering the same thing is the best lead there is.

  ## Matching the guesses

  The terms are the target's name, the encounter's name, the quest title, the zone name and
  the quest and creature ids written the way the delta document writes them. The memory's
  own text is not searched: it is for the person reading it.
  """

  alias BezgelorWorld.BugReport.Triage, as: BugTriage

  @type group :: %{kind: :creature | :quest | :zone, key: term(), label: String.t(), memories: [map()]}

  @doc "Group memories (schema structs or maps) by creature, quest and zone: `[group]`, biggest first within each kind."
  @spec group([map()]) :: [group()]
  def group(memories) do
    for kind <- [:creature, :quest, :zone],
        group <- groups_of(kind, memories),
        do: group
  end

  defp groups_of(kind, memories) do
    memories
    |> Enum.flat_map(fn m ->
      case key(kind, m) do
        nil -> []
        key -> [{key, m}]
      end
    end)
    |> Enum.group_by(&elem(&1, 0), &elem(&1, 1))
    |> Enum.map(fn {key, ms} -> %{kind: kind, key: key, label: label(kind, key, ms), memories: Enum.sort_by(ms, & &1.id)} end)
    |> Enum.sort_by(fn g -> {-length(g.memories), inspect(g.key)} end)
  end

  defp key(:creature, m), do: m.target_creature_id || m.encounter_creature_id
  defp key(:quest, m), do: m.quest_id
  defp key(:zone, m), do: m.zone_id

  defp label(:creature, id, [m | _]) do
    name = m.target_name || m.encounter_name
    if name, do: "#{name} (creature #{id})", else: "creature #{id}"
  end

  defp label(:quest, id, [m | _]) do
    title = get_in(m.context, ["quest", "title"])
    if title, do: "#{title} (quest #{id})", else: "quest #{id}"
  end

  defp label(:zone, id, [m | _]) do
    name = get_in(m.context, ["world", "zone_name"])
    if name, do: "#{name} (zone #{id})", else: "zone #{id}"
  end

  @doc "The words and ids of a memory to look for in the guess bullets."
  @spec terms(map()) :: [String.t()]
  def terms(m) do
    ctx = m.context || %{}

    ids =
      (if m.quest_id, do: ["quest #{m.quest_id}", "quest giver #{m.quest_id}"], else: []) ++
        (if m.target_creature_id, do: ["creature #{m.target_creature_id}", "giver #{m.target_creature_id}"], else: []) ++
        (if m.encounter_creature_id, do: ["creature #{m.encounter_creature_id}"], else: [])

    ([m.target_name, m.encounter_name, get_in(ctx, ["quest", "title"]), get_in(ctx, ["world", "zone_name"])] ++ ids)
    |> Enum.filter(&(is_binary(&1) and String.length(&1) >= 5))
    |> Enum.uniq()
  end

  @doc "The guess bullets a memory touches: up to `limit` (default 3), each with the matching term."
  @spec guesses_for(map(), [map()], keyword()) :: [map()]
  def guesses_for(memory, index, opts \\ []), do: BugTriage.guesses_for_terms(terms(memory), index, opts)

  @doc "The delta document's guess bullets (the bug triage's reader)."
  defdelegate guess_index(path), to: BugTriage
  defdelegate guess_index(), to: BugTriage

  @doc "The unreviewed memories as text for a terminal."
  @spec render([map()], [map()]) :: String.t()
  def render([], _index), do: "No unreviewed memories."

  def render(memories, index) do
    flagged = Enum.count(memories, &(guesses_for(&1, index) != []))

    header =
      "#{length(memories)} unreviewed memor#{if length(memories) == 1, do: "y", else: "ies"}, #{flagged} touching a labelled guess.\n" <>
        "A memory is a lead, not a fact: look for a second source before changing any data.\n"

    body =
      group(memories)
      |> Enum.chunk_by(& &1.kind)
      |> Enum.map_join("\n", fn [%{kind: kind} | _] = groups ->
        "== By #{kind}\n" <> Enum.map_join(groups, "\n", &render_group(&1, index))
      end)

    header <> "\n" <> body
  end

  defp render_group(%{label: label, memories: ms}, index) do
    "  #{label}: #{length(ms)}\n" <> Enum.map_join(ms, "\n", &render_memory(&1, index))
  end

  defp render_memory(m, index) do
    place = [get_in(m.context, ["world", "zone_name"]), m.encounter_name && "near #{m.encounter_name}"] |> Enum.filter(& &1) |> Enum.join(", ")

    lines =
      ["    ##{m.id} #{DateTime.to_date(m.inserted_at)}#{if place != "", do: " (#{place})"}: " <> inspect(m.text)] ++
        guess_lines(m, index)

    Enum.join(lines, "\n")
  end

  defp guess_lines(memory, index) do
    case guesses_for(memory, index) do
      [] ->
        []

      matches ->
        ["      GUESS (a lead about something we guessed; find a second source):"] ++
          for m <- matches, do: "        wildstar-delta.md:#{m.line} [#{m.section}] (#{m.term}) " <> String.slice(m.text, 0, 160)
    end
  end
end
