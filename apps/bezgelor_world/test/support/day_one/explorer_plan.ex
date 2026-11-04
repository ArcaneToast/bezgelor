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
  """

  alias BezgelorData.Paths, as: PathData
  alias BezgelorWorld.Path.Explorer

  @type reason :: :no_door_creature | {:door_no_spawn, [non_neg_integer()]}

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

  # -- the words of a gap ----------------------------------------------------------------------------

  @doc "The report words for a gap of mission `id`."
  @spec describe_gap(non_neg_integer(), reason()) :: String.t()
  def describe_gap(id, :no_door_creature) do
    door = PathData.mission(id) |> Map.get(:objectId)

    "path mission #{id} (door): server gap, PathExplorerDoor #{door} names no activate or kill creature and its entrances have no surface creature; the server credits a door only by a creature"
  end

  def describe_gap(id, {:door_no_spawn, ids}),
    do: "path mission #{id} (door): server gap, none of its creatures #{inspect(ids)} has a spawn in the world"
end
