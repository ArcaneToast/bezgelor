defmodule BezgelorWorld.DayOne.SettlerPlan do
  @moduledoc """
  What the day-one bot does for the Settler path missions, worked out from the data (pure; the bot
  walks, activates and builds, this says where and what).

  The rules are the server's (`BezgelorWorld.Path.Settler`, `BezgelorWorld.Path.Explorer`,
  `BezgelorWorld.Zone.PathHooks`); this module reads them through those modules, so a change of a
  rule there changes the plan here, and it invents none.

    * **Cache** (Scout 27): the nodes of the mission's PathExplorerArea, one bit each. A node counts
      when the player stands within its radius plus a margin (`Explorer.at_node?/2`).
  """

  import Bitwise

  alias BezgelorWorld.Path.Explorer

  @doc """
  The nodes of a node mission (Cache, Vista, Area) not yet reached, in `world`: `[%{index, position, radius}]`.
  `flags` are the mission's progress flags (bit `index` set: reached).
  """
  @spec unreached_nodes(map(), non_neg_integer(), non_neg_integer()) :: [map()]
  def unreached_nodes(row, flags, world) do
    for {index, node} <- Explorer.nodes(row),
        node.world == world,
        band(flags, bsl(1, index)) == 0,
        do: Map.put(node, :index, index)
  end

  @doc "The nodes of a mission outside `world` (reached only by going to that world)."
  @spec other_world_nodes(map(), non_neg_integer(), non_neg_integer()) :: [map()]
  def other_world_nodes(row, flags, world) do
    for {index, node} <- Explorer.nodes(row),
        node.world != world,
        band(flags, bsl(1, index)) == 0,
        do: Map.put(node, :index, index)
  end

  @doc "`nodes` in the order a walk visits them: always the nearest one to the last stop next, from `from`."
  @spec visit_order([map()], {number(), number(), number()}) :: [map()]
  def visit_order(nodes, from), do: visit_order(nodes, from, [])

  defp visit_order([], _from, acc), do: Enum.reverse(acc)

  defp visit_order(nodes, from, acc) do
    next = Enum.min_by(nodes, &distance(&1.position, from))
    visit_order(List.delete(nodes, next), next.position, [next | acc])
  end

  defp distance({a, _, c}, {x, _, z}), do: :math.sqrt((a - x) ** 2 + (c - z) ** 2)
end
