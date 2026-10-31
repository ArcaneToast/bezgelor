defmodule BezgelorWorld.Why.Ability do
  @moduledoc """
  Why an ability cannot be used (`/c why <ability name>`, docs/design/player-commands.md), from
  what the server already knows about the player's abilities: whether it is learned (the
  player's known abilities, and the level a class ability is learned at, `SpellLevel`), whether
  it is on the Limited Action Set, and its cooldown (`BezgelorWorld.Spell.Caster`). Nothing
  else: a stance or a resource the server does not check is not guessed at.

  Pure over the snapshot (`known`, `action_set` on its unit, `cooldowns`, `level`, `character`).
  """

  alias BezgelorData.{Abilities, Store}
  alias BezgelorWorld.BugReport.Context

  @type match :: %{base_id: non_neg_integer(), name: String.t(), level: non_neg_integer() | nil}

  @doc "Abilities of the player's class (and ones they know) whose name contains `query`: best matches first."
  @spec find(String.t(), map()) :: [match()]
  def find(query, snap) do
    needle = String.downcase(String.trim(query))

    if String.length(needle) < 3 do
      []
    else
      (class_abilities(Map.get(snap.character, :class)) ++ known_abilities(snap))
      |> Enum.uniq_by(& &1.base_id)
      |> Enum.filter(&String.contains?(String.downcase(&1.name), needle))
      |> Enum.sort_by(&{String.downcase(&1.name) != needle, String.length(&1.name)})
    end
  end

  defp known_abilities(snap) do
    for base <- Map.get(snap.unit, :abilities, []), is_integer(base), name = Context.ability_name(base), is_binary(name) do
      %{base_id: base, name: name, level: nil}
    end
  end

  # The class table of unlock levels, read once per class.
  defp class_abilities(nil), do: []

  defp class_abilities(class) do
    key = {__MODULE__, :class, class}

    case :persistent_term.get(key, nil) do
      nil ->
        list =
          for row <- Store.get_class_spell_levels(class),
              {:ok, spell4} <- [Store.get(:spells, row.spell4Id)],
              base = Map.get(spell4, :base_spell_id),
              is_integer(base),
              name = Context.ability_name(base),
              is_binary(name) do
            %{base_id: base, name: name, level: row.characterLevel}
          end

        if list != [], do: :persistent_term.put(key, list)
        list

      list ->
        list
    end
  end

  @doc """
  The reasons the ability cannot be used now: `[%{kind: :known, tag: nil, text: ...}]`, `[]` when
  the server sees nothing in the way.
  """
  @spec blockers(match(), map()) :: [map()]
  def blockers(match, snap) do
    known = Map.get(snap.unit, :abilities, [])
    on_bar = Map.get(snap.unit, :action_set, [])
    level = snap.level || 1

    cond do
      match.base_id not in known and match.level && level < match.level ->
        [r("you learn it at level #{match.level} (you are level #{level})")]

      match.base_id not in known ->
        [r("you have not learned it yet; your class trainer teaches it")]

      match.base_id not in on_bar ->
        [r("it is not on your action bar; put it there in the abilities window")] ++ cooldown(match, snap)

      true ->
        cooldown(match, snap)
    end
  end

  defp cooldown(match, snap) do
    tiers = 1..max(Abilities.max_tier(match.base_id), 1)
    spell4_ids = for t <- tiers, id = Abilities.tier_spell4(match.base_id, t), do: id
    left = for id <- spell4_ids, ms = Map.get(snap[:cooldowns] || %{}, id), ms > 0, do: ms

    case left do
      [] -> []
      ms -> [r("it is on cooldown for another #{max(div(Enum.max(ms) + 999, 1000), 1)} seconds")]
    end
  end

  defp r(text), do: %{kind: :known, tag: nil, text: text}
end
