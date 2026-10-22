defmodule BezgelorWorld.Taxi do
  @moduledoc """
  Flight-path taxis (taxi vendor NPCs): which nodes are unlocked, validating a
  purchased route, its price and the flight plan. Pure functions over client
  table data; NexusForever has none of this, so it follows the client's own
  rules (WildStar64, see docs/research/2026-10-10-taxis.md):

  * **Vendor.** A creature whose Creature2.taxiNodeId is set opens the taxi
    map on interaction (InteractionType 0x2E FlightPathSettler, 0x2F
    FlightPathNew, 0x30 FlightPath); that node is the flight's origin.
  * **Unlocked** (`IsTaxiNodeUnlocked` 0x1404ad9b0): in the set the server sent
    (ServerFlightPathUpdate), or taxiNodeTypeEnum <= 1 with flags 0x1, or
    autoUnlockLevel > 0, taxiNodeTypeEnum 0 or 1 and the player's level at
    least autoUnlockLevel. On a settler taxi (origin flags 0x4) the other
    settler nodes count as unlocked too (`GetFlightPaths` 0x14065d8f0,
    `PurchaseFlightPath` 0x1404acfa0).
  * **Faction** (0x1404adb70): taxiNodeFactionEnum 0 (any), 1 Exile (167),
    2 Dominion (166).
  * **Route** (0x1404ad310 / 0x1404ad660): within one world, a chain of
    TaxiRoute hops through unlocked nodes of the player's faction. The client
    sends the TaxiRoute ids (ClientPurchaseFlightPath). Cross-world routes
    (flightPathTypeEnum 1) use a separate client table and aren't supported.
  * **Price** (0x1404ae170): per hop, `trunc(tier * f * tier)` where tier is the
    hop destination's contentTier and f GameFormula 952 datafloat0 (132.75);
    the route's price is the sum (tPriceInfo.monPrice1, what the map shows).
    TaxiRoute.price isn't read by the client and differs (it looks like the
    larger of the two nodes' tiers): we charge what the player was shown.
  """

  alias BezgelorCore.Spline
  alias BezgelorData.Store

  require Logger

  @exile 167
  @dominion 166

  # TaxiNode flags
  @flag_auto_unlocked 0x1
  @flag_settler 0x4

  @game_formula_price 952
  # Flight speed along a route's spline, units/s. The client tables have no
  # taxi speed (the Spline2Node frameTime is cumulative distance, i.e. 1 u/s);
  # 30 is the speed of the settler mini-taxi vehicles ("Generic Speeder -
  # Settler Mini-Taxi - Exile - Speed 30", Creature2 23955). Overridable with
  # `config :bezgelor_world, taxi_flight_speed: n` (tests fly faster).
  @flight_speed 30.0
  # One-shot spline mode: travel the spline once and stop.
  @spline_one_shot 0

  @type ctx :: %{
          level: non_neg_integer(),
          faction_id: non_neg_integer(),
          unlocked: MapSet.t(non_neg_integer())
        }

  @type hop :: %{
          route_id: non_neg_integer(),
          from: non_neg_integer(),
          to: non_neg_integer(),
          spline_id: non_neg_integer(),
          price: non_neg_integer()
        }

  @type plan :: %{
          origin: non_neg_integer(),
          destination: non_neg_integer(),
          world_id: non_neg_integer(),
          hops: [hop()],
          price: non_neg_integer()
        }

  @doc "InteractionTypes that open the taxi map (0x2E settler, 0x2F, 0x30)."
  @spec interaction?(non_neg_integer()) :: boolean()
  def interaction?(type), do: type in [0x2E, 0x2F, 0x30]

  @doc "The taxi node a creature is the vendor of (Creature2.taxiNodeId), or nil."
  @spec vendor_node(non_neg_integer() | nil) :: non_neg_integer() | nil
  def vendor_node(nil), do: nil

  def vendor_node(creature_id) do
    case Store.get_creature_full(creature_id) do
      {:ok, %{taxiNodeId: node}} when is_integer(node) and node > 0 -> node
      _ -> nil
    end
  end

  @doc """
  The taxi nodes the server has unlocked for a player beyond the client's own
  rules (ServerFlightPathUpdate). None are tracked: by the client's rules
  world taxi nodes unlock with level (autoUnlockLevel) or always (flags 0x1),
  and settler taxis list their settler nodes as unlocked. What the explicit
  set was for in retail (settler-built taxis? nodes with autoUnlockLevel 0
  such as the test nodes 1-4) is an open question.
  """
  @spec unlocked_nodes(map()) :: [non_neg_integer()]
  def unlocked_nodes(_session_data), do: []

  @doc "Is `node` (a TaxiNode row) unlocked for the player (client IsTaxiNodeUnlocked)?"
  @spec unlocked?(map(), ctx()) :: boolean()
  def unlocked?(node, ctx) do
    type = node.taxiNodeTypeEnum
    unlock_level = node.autoUnlockLevel

    MapSet.member?(ctx.unlocked, node.id) or
      (type <= 1 and Bitwise.band(node.flags, @flag_auto_unlocked) != 0) or
      (unlock_level > 0 and type in [0, 1] and ctx.level >= unlock_level)
  end

  @doc "May the player use `node` (taxiNodeFactionEnum)?"
  @spec faction_allowed?(map(), non_neg_integer()) :: boolean()
  def faction_allowed?(node, faction_id) do
    case node.taxiNodeFactionEnum do
      0 -> true
      1 -> faction_id == @exile
      2 -> faction_id == @dominion
      _ -> false
    end
  end

  @doc "A settler taxi node (flags 0x4)?"
  def settler?(node), do: Bitwise.band(node.flags, @flag_settler) != 0

  @doc "The client's price of flying one hop to `destination` (a TaxiNode row)."
  @spec hop_price(map()) :: non_neg_integer()
  def hop_price(destination) do
    factor =
      case Store.get_game_formula(@game_formula_price) do
        {:ok, %{datafloat0: f}} -> f
        :error -> 0.0
      end

    tier = destination.contentTier
    max(trunc(tier * factor * tier), 0)
  end

  @doc """
  Validate a purchased route (TaxiRoute ids in travel order) from the vendor's
  `origin` node. Returns the flight plan or `{:error, reason}`.
  """
  @spec plan([non_neg_integer()], non_neg_integer(), ctx()) :: {:ok, plan()} | {:error, term()}
  def plan([], _origin, _ctx), do: {:error, :empty_route}

  def plan(route_ids, origin_id, ctx) do
    with {:ok, origin} <- taxi_node(origin_id),
         {:ok, world_id} <- node_world(origin),
         :ok <- check(faction_allowed?(origin, ctx.faction_id), {:faction, origin_id}),
         :ok <- check(usable?(origin, origin, ctx), {:locked, origin_id}),
         {:ok, hops} <- hops(route_ids, origin, world_id, ctx, MapSet.new([origin_id]), []) do
      {:ok,
       %{
         origin: origin_id,
         destination: List.last(hops).to,
         world_id: world_id,
         hops: hops,
         price: hops |> Enum.map(& &1.price) |> Enum.sum()
       }}
    end
  end

  defp hops([], _origin, _world, _ctx, _seen, acc), do: {:ok, Enum.reverse(acc)}

  defp hops([route_id | rest], origin, world_id, ctx, seen, acc) do
    from = if acc == [], do: origin.id, else: hd(acc).to

    with {:ok, route} <- route(route_id),
         :ok <- check(route.taxiNodeIdSource == from, {:not_connected, route_id, from}),
         to_id = route.taxiNodeIdDestination,
         :ok <- check(not MapSet.member?(seen, to_id), {:revisits, to_id}),
         {:ok, to} <- taxi_node(to_id),
         {:ok, to_world} <- node_world(to),
         :ok <- check(to_world == world_id, {:other_world, to_id}),
         :ok <- check(faction_allowed?(to, ctx.faction_id), {:faction, to_id}),
         :ok <- check(usable?(to, origin, ctx), {:locked, to_id}) do
      hop = %{
        route_id: route_id,
        from: from,
        to: to_id,
        spline_id: route.spline2Id || 0,
        price: hop_price(to)
      }

      hops(rest, origin, world_id, ctx, MapSet.put(seen, to_id), [hop | acc])
    end
  end

  # Unlocked, or settler nodes on a settler taxi.
  defp usable?(node, origin, ctx),
    do: unlocked?(node, ctx) or (settler?(origin) and settler?(node))

  defp taxi_node(id) do
    case Store.get_taxi_node(id) do
      {:ok, node} -> {:ok, node}
      :error -> {:error, {:unknown_node, id}}
    end
  end

  defp route(id) do
    case Store.get_taxi_route(id) do
      {:ok, route} -> {:ok, route}
      :error -> {:error, {:unknown_route, id}}
    end
  end

  defp node_world(node) do
    case Store.get_world_location(node.worldLocation2Id) do
      {:ok, %{worldId: world_id}} -> {:ok, world_id}
      _ -> {:error, {:no_location, node.id}}
    end
  end

  defp check(true, _reason), do: :ok
  defp check(false, reason), do: {:error, reason}

  @doc """
  The flight along a plan: for each hop the Spline2 to follow (`BezgelorCore.Spline`
  at the taxi speed, one-shot), then the destination node's WorldLocation2
  (`%{world_id, zone_id, position, rotation}`), the origin node's (`origin`, the
  pad the taxi takes off from; nil when unknown), and the taxi vehicle that
  carries the player (`vehicle/1`, nil when there is none).
  `{:error, {:no_spline, route_id}}` when a hop has no usable spline
  (GenericError EmbarkNoSplineForTaxi).
  """
  @spec flight(plan()) ::
          {:ok,
           %{splines: [Spline.t()], destination: map(), origin: map() | nil, vehicle: map() | nil}}
          | {:error, term()}
  def flight(%{hops: hops, destination: destination} = plan) do
    with {:ok, splines} <- splines(hops, []),
         {:ok, location} <- destination_location(destination) do
      origin =
        case destination_location(Map.get(plan, :origin)) do
          {:ok, origin} -> origin
          _ -> nil
        end

      {:ok,
       %{
         splines: splines,
         destination: location,
         origin: origin,
         vehicle: vehicle(Map.get(plan, :world_id))
       }}
    end
  end

  defp splines([], acc), do: {:ok, Enum.reverse(acc)}

  defp splines([hop | rest], acc) do
    case spline(hop.spline_id) do
      {:ok, spline} -> splines(rest, [spline | acc])
      _ -> {:error, {:no_spline, hop.route_id}}
    end
  end

  @doc "Spline2 `id` as a one-shot flight at `speed` (units/s; the taxi speed by default)."
  @spec spline(non_neg_integer(), number() | nil) :: {:ok, Spline.t()} | :error | {:error, atom()}
  def spline(id, speed \\ nil)
  def spline(0, _speed), do: :error

  def spline(id, speed) do
    with {:ok, spline} <- Store.get_spline(id) do
      nodes =
        Enum.map(spline.nodes, fn node ->
          %{
            position: {node.position0 / 1, node.position1 / 1, node.position2 / 1},
            delay: (node.delay || 0.0) / 1,
            frame_time: (node.frame_time || 0.0) / 1
          }
        end)

      Spline.new(id, nodes, spline.spline_type || 1, @spline_one_shot, speed || flight_speed())
    end
  end

  # A node's WorldLocation2 (the pad: the taxi lands there and takes off from it).
  defp destination_location(nil), do: {:error, {:no_location, nil}}

  defp destination_location(node_id) do
    with {:ok, node} <- taxi_node(node_id),
         {:ok, location} <- BezgelorProtocol.Teleport.world_location(node.worldLocation2Id) do
      {:ok, location}
    else
      _ -> {:error, {:no_location, node_id}}
    end
  end

  @doc """
  The taxi vehicle for flights within `world_id` (`priv/data/taxi_vehicles.json`,
  a designed choice: no client table links a route to a creature): the
  creature, its own UnitVehicle (Creature2.unitVehicleId), display info (its
  display group's entry), faction (Creature2.factionId) and the spell cast on
  the passenger for the ride. `nil` without a usable record (the flight then
  moves the player's own unit).
  """
  @spec vehicle(non_neg_integer() | nil) :: map() | nil
  def vehicle(world_id) do
    with {:ok, %{creature_id: creature_id} = record} <- Store.get_taxi_vehicle(world_id),
         {:ok, creature} <- Store.get_creature_full(creature_id),
         vehicle_id when is_integer(vehicle_id) and vehicle_id > 0 <-
           Map.get(creature, :unitVehicleId) do
      group = Map.get(creature, :creature2DisplayGroupId) || 0

      %{
        creature_id: creature_id,
        vehicle_id: vehicle_id,
        display_info: Store.display_info_for_group(group) || 0,
        faction: Map.get(creature, :factionId) || 0,
        passenger_spell4_id: Map.get(record, :passenger_spell4_id)
      }
    else
      _ -> nil
    end
  end

  @doc "Taxi flight speed (units/s)."
  def flight_speed, do: Application.get_env(:bezgelor_world, :taxi_flight_speed, @flight_speed) / 1
end
