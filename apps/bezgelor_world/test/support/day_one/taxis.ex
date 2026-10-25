defmodule BezgelorWorld.DayOne.Taxis do
  @moduledoc """
  Flight-path taxis for the day-one bot. When a flight beats walking for a trip, the bot walks to a
  taxi vendor, buys the route to the node nearest the destination and rides it, as a player does
  (`ClientEntityInteract` FlightPath, `ClientPurchaseFlightPath`, the flight the server runs). It does
  not teleport, and the flight is the server's own: the bot waits for the landing.

  The choice (`plan/6`) is pure. What the bot knows is what a player knows: the unlocked nodes are the
  client's rule (`BezgelorWorld.Taxi.unlocked?/2`: a node that unlocks at the character's level or is
  always unlocked, of the character's faction), the routes are the TaxiRoute rows between nodes of the
  world, the vendors are the creatures spawned in the world that the client knows as a taxi vendor
  (Creature2 names a node).

  Times: walking takes `distance / walk_mps` (the bot walks at the run speed, `BezgelorProtocol.TrustChecks`),
  flying takes the straight-line distance between the nodes times `@route_factor` (the splines curve)
  over `flight_mps` (the taxi speed, `BezgelorWorld.Taxi.flight_speed/0`), and boarding, takeoff,
  descent and landing add `@overhead_s`. A flight is taken only when it saves at least `@margin_s`,
  and only between points the bot would walk to without a teleport (`@max_leg_m`).
  """

  alias BezgelorData.Store
  alias BezgelorWorld.DayOne.Knowledge
  alias BezgelorWorld.Taxi

  @route_factor 1.3
  @overhead_s 12.0
  @margin_s 15.0
  @max_leg_m 400.0
  @default_walk_mps 9.6
  @default_flight_mps 30.0

  @doc """
  The flight that saves the most time for a trip from `from` to `target` (both `{x, y, z}`), or nil when
  walking is as quick or the saving is under `@margin_s`. `nodes` are the unlocked nodes of the world
  (`%{id, position}`), `routes` the TaxiRoute hops (`%{id, from, to}`), `vendors` the spawned taxi vendors
  (`%{node, creature, position}`). Options: `:walk_mps`, `:flight_mps`.

  Returns `%{origin, vendor_creature, vendor_position, route_ids, destination, walk_s, flight_s, est_s, direct_s}`.
  """
  def plan(nodes, routes, vendors, from, target, opts \\ []) do
    case decide(nodes, routes, vendors, from, target, opts) do
      {:flight, plan} -> plan
      {:walk, _reason, _info} -> nil
    end
  end

  @doc """
  The decision for a trip from `from` to `target`: `{:flight, plan}` with the flight that saves the most
  time, or `{:walk, reason, info}` with why there is none:

    * `:no_unlocked_nodes` - no taxi node of the world is unlocked for the character;
    * `:no_vendor_in_reach` - no vendor of an unlocked node within `@max_leg_m` of the start;
    * `:no_route` - the vendors in reach have no route to another unlocked node;
    * `:no_node_near_target` - the reachable nodes are all more than `@max_leg_m` from the target;
    * `:margin` - the best flight saves less than `@margin_s` (`info` has its estimate and the walk).

  `nodes` are the unlocked nodes of the world (`%{id, position}`), `routes` the TaxiRoute hops
  (`%{id, from, to}`), `vendors` the spawned taxi vendors (`%{node, creature, position}`).
  Options: `:walk_mps`, `:flight_mps`.
  """
  def decide(nodes, routes, vendors, from, target, opts \\ []) do
    walk = Keyword.get(opts, :walk_mps, @default_walk_mps)
    flight = Keyword.get(opts, :flight_mps, @default_flight_mps)
    by_id = Map.new(nodes, &{&1.id, &1})
    edges = routes |> Enum.filter(&(Map.has_key?(by_id, &1.from) and Map.has_key?(by_id, &1.to))) |> Enum.group_by(& &1.from)
    direct_s = distance(from, target) / walk

    in_reach = Enum.filter(vendors, &(Map.has_key?(by_id, &1.node) and distance(from, &1.position) <= @max_leg_m))

    reached =
      for v <- in_reach,
          {dest, {route_ids, flight_m}} <- reach(edges, by_id, v.node),
          route_ids != [],
          do: {v, dest, route_ids, flight_m}

    cond do
      nodes == [] ->
        {:walk, :no_unlocked_nodes, %{}}

      in_reach == [] ->
        {:walk, :no_vendor_in_reach, %{vendors: length(vendors)}}

      reached == [] ->
        {:walk, :no_route, %{vendors_in_reach: length(in_reach)}}

      true ->
        candidates =
          for {v, dest, route_ids, flight_m} <- reached,
              distance(by_id[dest].position, target) <= @max_leg_m do
            walk_s = distance(from, v.position) / walk + distance(by_id[dest].position, target) / walk
            flight_s = flight_m / flight

            %{
              origin: v.node,
              vendor_creature: v.creature,
              vendor_position: v.position,
              route_ids: route_ids,
              destination: dest,
              walk_s: walk_s,
              flight_s: flight_s,
              est_s: walk_s + @overhead_s + flight_s,
              direct_s: direct_s
            }
          end

        case candidates do
          [] ->
            {:walk, :no_node_near_target, %{reachable: length(reached)}}

          _ ->
            best = Enum.min_by(candidates, & &1.est_s)

            if direct_s - best.est_s >= @margin_s,
              do: {:flight, best},
              else: {:walk, :margin, %{est_s: round(best.est_s), direct_s: round(direct_s)}}
        end
    end
  end

  # Every node reachable from `origin` over the routes, fewest hops first: node => {route ids, metres flown}.
  defp reach(edges, by_id, origin), do: bfs([{origin, [], 0.0}], edges, by_id, MapSet.new([origin]), %{})

  defp bfs([], _edges, _by_id, _seen, acc), do: acc

  defp bfs([{node, route_ids, metres} | rest], edges, by_id, seen, acc) do
    {new, seen} =
      edges
      |> Map.get(node, [])
      |> Enum.reduce({[], seen}, fn route, {new, seen} ->
        if MapSet.member?(seen, route.to) do
          {new, seen}
        else
          leg = distance(by_id[node].position, by_id[route.to].position) * @route_factor
          {[{route.to, route_ids ++ [route.id], metres + leg} | new], MapSet.put(seen, route.to)}
        end
      end)

    new = Enum.reverse(new)
    acc = Enum.reduce(new, acc, fn {n, ids, m}, a -> Map.put(a, n, {ids, m}) end)
    bfs(rest ++ new, edges, by_id, seen, acc)
  end

  @doc """
  The decision (see `decide/6`) for a trip in `world_id` by a character of `level` and `faction`, read
  from the tables.
  """
  def trip(world_id, level, faction, from, target, opts \\ []) do
    static = static(world_id)
    ctx = %{level: level, faction_id: faction, unlocked: MapSet.new()}

    nodes =
      for %{node: node, id: id, position: position} <- static.nodes,
          Taxi.unlocked?(node, ctx),
          Taxi.faction_allowed?(node, faction),
          do: %{id: id, position: position}

    unlocked = MapSet.new(nodes, & &1.id)
    vendors = Enum.filter(static.vendors, &MapSet.member?(unlocked, &1.node))
    decide(nodes, static.routes, vendors, from, target, opts)
  end

  # The world's nodes, routes and vendors (the rows do not change within a run): cached.
  defp static(world_id) do
    case :persistent_term.get({__MODULE__, world_id}, nil) do
      nil ->
        value = load(world_id)
        :persistent_term.put({__MODULE__, world_id}, value)
        value

      value ->
        value
    end
  end

  defp load(world_id) do
    nodes =
      for node <- Store.list(:taxi_nodes),
          {:ok, loc} <- [Store.get_world_location(node.worldLocation2Id)],
          loc.worldId == world_id,
          do: %{node: node, id: node.id, position: {loc.position0 * 1.0, loc.position1 * 1.0, loc.position2 * 1.0}}

    ids = MapSet.new(nodes, & &1.id)

    routes =
      for route <- Store.list(:taxi_routes),
          MapSet.member?(ids, route.taxiNodeIdSource) and MapSet.member?(ids, route.taxiNodeIdDestination),
          do: %{id: route.id, from: route.taxiNodeIdSource, to: route.taxiNodeIdDestination}

    vendors =
      Enum.flat_map(Knowledge.spawns(world_id), fn {creature, spawns} ->
        node = Taxi.vendor_node(creature)

        if node != nil and MapSet.member?(ids, node),
          do: Enum.map(spawns, &%{node: node, creature: creature, position: &1.position}),
          else: []
      end)

    %{nodes: nodes, routes: routes, vendors: vendors}
  end

  defp distance({a, b, c}, {x, y, z}), do: :math.sqrt((a - x) ** 2 + (b - y) ** 2 + (c - z) ** 2)
end
