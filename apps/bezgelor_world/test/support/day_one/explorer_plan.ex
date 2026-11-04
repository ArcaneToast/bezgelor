defmodule BezgelorWorld.DayOne.ExplorerPlan do
  @moduledoc """
  What the day-one bot does for the Explorer path missions that are more than a walk to a node, worked out
  from the data (pure; the bot walks, activates, kills and digs, this says where and what). Nodes (Area,
  Vista) are `DayOne.SettlerPlan.unreached_nodes/3`, shared with the Settler's caches.

  The rules are the server's (`BezgelorWorld.Path.Explorer`, `BezgelorWorld.Zone.PathHooks`); this module reads
  them through `Explorer`, so a change of a rule there changes the plan here, and it invents none. What the
  server cannot credit from its data is a gap, returned with the reason (`describe_gap/2` words it for the
  report) and never played around:

    * **Door** (12): activating or killing one of its creatures completes it. A door row that names none
      (`PathExplorerDoor` with no target group and entrances with creature 0) has nothing to use.
    * **Scavenger hunt** (13): activate the start creature, then solve every clue: an ActivateCreature clue by
      activating a unit of its creatures, a CreatureDrop clue by killing one, a Dig clue by searching within
      its radius of its place. A clue that names no creature (a kill clue with creature and group 0), or a
      creature with no spawn in the world, cannot be solved, so the hunt cannot be finished.
  """

  alias BezgelorData.Paths, as: PathData
  alias BezgelorData.Store
  alias BezgelorWorld.Path.Explorer

  @type reason ::
          :no_door_creature
          | {:door_no_spawn, [non_neg_integer()]}
          | :no_hunt
          | {:start_no_spawn, non_neg_integer()}
          | {:clue_no_creature, non_neg_integer(), :activate | :kill}
          | {:clue_no_spawn, non_neg_integer(), :activate | :kill, [non_neg_integer()]}
          | {:clue_object, non_neg_integer(), [non_neg_integer()]}
          | {:clue_no_site, non_neg_integer()}
          | {:clue_other_world, non_neg_integer(), non_neg_integer()}

  # -- doors (12) -----------------------------------------------------------------------------

  @doc """
  The way to open a door mission: `{:ok, %{activate: ids, kill: ids}}`, the creatures with a spawn in the world
  (`spawned?` says), to be tried in that order (the entrance and the activate group by activating, the kill group
  by killing); or `{:error, :no_door_creature}` (the row names none) or `{:error, {:door_no_spawn, ids}}`.
  """
  @spec door_plan(map(), (non_neg_integer() -> boolean())) ::
          {:ok, %{activate: [non_neg_integer()], kill: [non_neg_integer()]}} | {:error, reason()}
  def door_plan(row, spawned?) do
    %{activate: a, kill: k, entrance: e} = Explorer.door_targets(row)

    cond do
      a ++ k ++ e == [] ->
        {:error, :no_door_creature}

      true ->
        # An entrance is used (activated); a creature in both groups is used, not fought.
        activate = Enum.uniq(e ++ a) |> Enum.filter(spawned?)
        kill = (k -- activate) |> Enum.filter(spawned?)

        if activate == [] and kill == [],
          do: {:error, {:door_no_spawn, Enum.uniq(a ++ k ++ e)}},
          else: {:ok, %{activate: activate, kill: kill}}
    end
  end

  # -- scavenger hunts (13) ----------------------------------------------------------------------

  @doc """
  The plan of a scavenger hunt mission whose clues are not yet solved (`flags`: the mission's bits):
  `{:ok, %{start: creature, clues: [%{index, kind, creatures} | %{index, kind: :dig, site}]}}`, the clues
  in order; else `{:error, reason}` for the first thing the hunt cannot do. `spawned?` says whether a creature has a
  spawn in `world`, `unit?` whether one of its spawns is a unit (entity type 0) a kill can reach.
  """
  @spec hunt_plan(
          map(),
          non_neg_integer(),
          non_neg_integer(),
          (non_neg_integer() -> boolean()),
          (non_neg_integer() -> boolean())
        ) :: {:ok, map()} | {:error, reason()}
  def hunt_plan(row, flags, world, spawned?, unit? \\ fn _ -> true end) do
    case Explorer.hunt(row) do
      nil ->
        {:error, :no_hunt}

      hunt ->
        start = hunt.creature2IdStart

        # The clues whose bit is not set, in order, each turned into what the bot does or the gap it hits.
        steps =
          for {index, clue} <- Explorer.clues(row), Bitwise.band(flags, Bitwise.bsl(1, index)) == 0 do
            clue_step(index, clue, world, spawned?, unit?)
          end

        cond do
          # The zone keeps a hunt as started in memory only, so the start creature is always used first.
          start != 0 and not spawned?.(start) ->
            {:error, {:start_no_spawn, start}}

          (gap = Enum.find(steps, &match?({:error, _}, &1))) != nil ->
            gap

          true ->
            {:ok, %{start: start, clues: Enum.map(steps, fn {:ok, step} -> step end)}}
        end
    end
  end

  defp clue_step(index, clue, world, spawned?, unit?) do
    case Explorer.clue_kind(clue) do
      :dig ->
        dig_step(index, clue, world)

      kind ->
        case Explorer.clue_creatures(clue) do
          [] ->
            {:error, {:clue_no_creature, index, kind}}

          ids ->
            case Enum.filter(ids, spawned?) do
              [] ->
                {:error, {:clue_no_spawn, index, kind, ids}}

              # A kill needs a creature that is a unit; most CreatureDrop clues name crates, mounds and
              # lockboxes, placed as objects, which no attack reaches.
              here when kind == :kill ->
                case Enum.filter(here, unit?) do
                  [] -> {:error, {:clue_object, index, here}}
                  units -> {:ok, %{index: index, kind: kind, creatures: units}}
                end

              here ->
                {:ok, %{index: index, kind: kind, creatures: here}}
            end
        end
    end
  end

  defp dig_step(index, clue, world) do
    with %{} = site <- Explorer.dig_site(clue),
         {:ok, wl} <- Store.get(:world_locations, Map.get(clue, :worldLocation2IdMiniMap, 0)) do
      if wl.worldId == world,
        do: {:ok, %{index: index, kind: :dig, clue: clue.id, site: site}},
        else: {:error, {:clue_other_world, index, wl.worldId}}
    else
      _ -> {:error, {:clue_no_site, index}}
    end
  end

  # -- the words of a gap ----------------------------------------------------------------------------

  @doc "The report words for a gap of mission `id`."
  @spec describe_gap(non_neg_integer(), reason()) :: String.t()
  def describe_gap(id, :no_door_creature) do
    door = PathData.mission(id) |> Map.get(:objectId)

    "path mission #{id} (door): server gap, PathExplorerDoor #{door} names no activate or kill creature and its entrances have no surface creature; the server credits a door only by a creature"
  end

  def describe_gap(id, {:door_no_spawn, ids}),
    do: "path mission #{id} (door): server gap, none of its creatures #{inspect(ids)} has a spawn in the world"

  def describe_gap(id, :no_hunt), do: "path mission #{id} (scavenger hunt): the hunt row is missing from the data"

  def describe_gap(id, {:start_no_spawn, creature}),
    do: "path mission #{id} (scavenger hunt): server gap, the start creature #{creature} has no spawn in the world"

  def describe_gap(id, {:clue_no_creature, index, kind}),
    do:
      "path mission #{id} (scavenger hunt): server gap, clue #{index} is a #{kind_word(kind)} clue that names no creature and no target group (only a place and a radius); the server solves it only by a creature, so the hunt cannot be finished"

  def describe_gap(id, {:clue_no_spawn, index, kind, ids}),
    do:
      "path mission #{id} (scavenger hunt): server gap, clue #{index} (#{kind_word(kind)}) names creatures #{inspect(Enum.take(ids, 6))}, none with a spawn in the world"

  def describe_gap(id, {:clue_object, index, ids}),
    do:
      "path mission #{id} (scavenger hunt): server gap, clue #{index} (kill) names #{inspect(Enum.take(ids, 6))}, which are placed as objects (entity type 10 or 32, not units): an attack on one is refused (cast result 0x33), and the server solves a kill clue only by a kill; an activation counts for an activate clue only"

  def describe_gap(id, {:clue_no_site, index}),
    do: "path mission #{id} (scavenger hunt): clue #{index} (dig) has no minimap place in the data"

  def describe_gap(id, {:clue_other_world, index, world}),
    do: "path mission #{id} (scavenger hunt): clue #{index} (dig) is in world #{world}, not the one played"

  defp kind_word(:kill), do: "kill"
  defp kind_word(:activate), do: "activate"
end
