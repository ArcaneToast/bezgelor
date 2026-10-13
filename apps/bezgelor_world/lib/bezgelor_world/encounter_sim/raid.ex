defmodule BezgelorWorld.EncounterSim.Raid do
  @moduledoc """
  Group compositions for the encounter simulator's open-world and raid runs
  (pure): how many tanks and healers a group of `n` brings, which classes
  they are, and who joins mid-fight.

  Retail balanced its level-50 world bosses "for 20: 1-2 tanks, 2-3 healers,
  the rest damage" (reference: the official 2015 world-boss post,
  http://www.wildstar-online.com/en/news/2015-11-12-world-bosses/ via
  web.archive.org). The rule here scales that to any size (designed,
  docs/design/designed-values.md "Encounter simulator"):

    * tanks: 1, and 2 from 15 players;
    * healers: one per 8 players, at least 1 (20 players: 3, 10: 1, 40: 5);
    * the rest damage dealers.

  Classes rotate so every class shows up (the client has six): tanks
  Warrior and Stalker, healers Medic, Esper and Spellslinger, damage dealers
  Stalker, Spellslinger, Engineer, Esper and Warrior. A group of exactly five
  is the dungeon group (`EncounterSim.default_group/0`).
  """

  @tank_classes [1, 5]
  @healer_classes [4, 3, 7]
  @dps_classes [5, 7, 2, 3, 1]

  @doc "The roles and classes of a group of `n`: `[%{role, class}]`, tanks first, then healers, then damage."
  @spec composition(pos_integer()) :: [%{role: :tank | :healer | :dps, class: pos_integer()}]
  def composition(5), do: BezgelorWorld.EncounterSim.default_group()

  def composition(n) when is_integer(n) and n > 0, do: composition(n, %{})

  @doc """
  `composition/1` with the counts of `tanks` and `healers` given (`opts`): a
  raid's guides ask for more healers than a world boss (the Genetic Archives:
  2 tanks, 4-5 healers; reference, docs/raids/genetic-archives.md).
  """
  def composition(n, opts) when is_integer(n) and n > 0 do
    opts = Map.new(opts)
    tanks = Map.get(opts, :tanks) || if(n >= 15, do: 2, else: 1)
    healers = Map.get(opts, :healers) || if(n < 4, do: 0, else: max(1, round(n / 8)))
    dps = max(n - tanks - healers, 0)

    cycle(:tank, @tank_classes, min(tanks, n)) ++
      cycle(:healer, @healer_classes, healers) ++
      cycle(:dps, @dps_classes, dps)
  end

  defp cycle(role, classes, count) do
    for i <- 0..(count - 1)//1, do: %{role: role, class: Enum.at(classes, rem(i, length(classes)))}
  end

  @doc """
  Late joiners: `[%{at_s, count}]` becomes bots with a `join_at_s`, damage
  dealers and (every fifth) a healer, in the order given.
  """
  @spec joiners([map()]) :: [%{role: atom(), class: pos_integer(), join_at_s: number()}]
  def joiners(joins) do
    joins
    |> Enum.flat_map(fn %{at_s: at, count: count} ->
      for i <- 0..(count - 1)//1 do
        if rem(i, 5) == 4,
          do: %{role: :healer, class: Enum.at(@healer_classes, rem(i, length(@healer_classes))), join_at_s: at},
          else: %{role: :dps, class: Enum.at(@dps_classes, rem(i, length(@dps_classes))), join_at_s: at}
      end
    end)
  end

  @doc "How many of each role."
  def roles(group), do: Enum.frequencies_by(group, & &1.role)
end
