defmodule BezgelorProtocol.TaxiFlight do
  @moduledoc """
  Flying the connection's player along a purchased taxi route (design, not in
  NexusForever; see docs/research/2026-10-10-taxis.md).

  Each hop of the route has a client Spline2 (matched to its TaxiRoute at
  extraction). The server takes movement control from the client
  (ServerMovementControlRemove, as NexusForever's `SetControl(null)`) and
  seats the player in a taxi vehicle: an EntityType 9 (Taxi) unit created at
  the player, the player in its passenger seat (the zone instance builds it,
  `BezgelorWorld.Zone.TaxiVehicle`). The taxi then gets a SetPositionSpline
  entity command, the same command creatures patrol with: the client flies
  it along the spline by itself, the player riding on its platform. The state
  has Move without the ground bit 0x100, so the taxi is drawn at the spline's
  height instead of being snapped to the terrain
  (`BezgelorProtocol.CreatureMovement`). Every player in the zone, the rider
  included, gets the taxi's commands from the zone, in order after the
  taxi's creation.

  While flying, the server's idea of the player's position (and the taxi's)
  follows the spline (`BezgelorCore.Spline`, the client's own timing) once a
  second, so the zone, creature views and saves stay in step. At the end of a
  hop the next hop's spline starts, for the same taxi; after the last, the
  zone lands the taxi (its landing animation), then the player leaves it at
  the destination node's WorldLocation2 and gets control back
  (ServerMovementControl), and the taxi goes (`Zone.TaxiVehicle`).

  Without a taxi vehicle (none in `priv/data/taxi_vehicles.json`, or
  `config :bezgelor_world, taxi_flight: :spline`) the player's own unit flies
  the splines instead, as before the taxi vehicle was built: the commands go
  to the player's unit, the landing puts it down with SetPosition.

  A disconnect while flying lands the player at the destination (`land/1`).

  Runs in the connection process. Timers arrive as `{:taxi_flight, ref, event}`.
  """

  @compile {:no_warn_undefined, [BezgelorWorld.Zone.Instance]}

  alias BezgelorCore.Spline
  alias BezgelorProtocol.{CreatureMovement, CreatureView, PacketWriter}
  alias BezgelorProtocol.Handler.MovementHandler

  alias BezgelorProtocol.Packets.World.{
    ServerMovementControl,
    ServerMovementControlRemove
  }

  require Logger

  @tick_ms 1000
  # NexusForever StateFlags.Move, without Unknown100 (ground snapping)
  @state_flying 0x0002

  @type flight :: %{
          required(:splines) => [Spline.t()],
          required(:destination) => map(),
          optional(:vehicle) => map() | nil
        }
  @type packets :: [{atom(), binary()}]

  @doc "Is the session's player on a taxi?"
  @spec flying?(map()) :: boolean()
  def flying?(session_data), do: Map.has_key?(session_data, :taxi_flight)

  @doc """
  Start flying `flight` (`BezgelorWorld.Taxi.flight/1`): in its `vehicle` when
  it has one, else on the player's own unit. Returns the packets for the
  player's client and the new state.
  """
  @spec start(map(), flight()) :: {packets(), map()}
  def start(state, %{splines: [_ | _] = splines, destination: destination} = flight) do
    session = state.session_data

    taxi = %{
      ref: make_ref(),
      splines: splines,
      destination: destination,
      world_id: session[:world_id],
      instance_id: session[:instance_id] || 1,
      guid: session[:entity_guid]
    }

    # The unit that flies: the taxi vehicle, or the player's own.
    taxi = Map.put(taxi, :vehicle, board(taxi, flight[:vehicle]))
    taxi = Map.put(taxi, :unit, taxi.vehicle || taxi.guid)

    Logger.info(
      "Taxi flight for unit #{taxi.guid} (#{if taxi.vehicle, do: "in taxi #{taxi.vehicle}", else: "own unit"}): " <>
        "splines #{inspect(Enum.map(splines, & &1.spline_id))}, " <>
        "#{round(Enum.sum(Enum.map(splines, & &1.cycle_ms)) / 1000)} s to #{inspect(destination.position)}"
    )

    {hop_packets, taxi} = begin_hop(taxi)
    schedule(taxi.ref, :tick, @tick_ms)
    state = put_in(state.session_data[:taxi_flight], taxi)
    {[control_remove() | hop_packets], state}
  end

  @doc "Handle a flight timer message. Returns packets for the client and the new state."
  @spec handle({:taxi_flight, reference(), atom()}, map()) :: {packets(), map()}
  def handle({:taxi_flight, ref, event}, state) do
    case state.session_data[:taxi_flight] do
      %{ref: ^ref} = taxi -> on_event(event, taxi, state)
      # A flight that ended (landed, logged out) or was replaced.
      _ -> {[], state}
    end
  end

  @doc """
  Land at once: the player's position becomes the destination (used when the
  player leaves the world mid-flight, so it logs in where it paid to go).
  """
  @spec land(map()) :: map()
  def land(state) do
    case state.session_data[:taxi_flight] do
      nil ->
        state

      # The zone removes the taxi with its passenger when the player leaves it.
      taxi ->
        state
        |> move_to(taxi, taxi.destination.position, taxi.destination[:rotation])
        |> drop_flight()
    end
  end

  # -- the taxi vehicle --------------------------------------------------------------

  # Seat the player in `vehicle` (the zone creates it): its unit id, or nil
  # to fly the player's own unit (no vehicle, or the zone refused).
  defp board(_taxi, nil), do: nil
  defp board(%{world_id: nil}, _vehicle), do: nil

  defp board(taxi, vehicle) do
    case BezgelorWorld.Zone.Instance.board_taxi(
           {taxi.world_id, taxi.instance_id},
           taxi.guid,
           vehicle
         ) do
      {:ok, vehicle_guid} ->
        vehicle_guid

      other ->
        Logger.warning(
          "Taxi for unit #{taxi.guid} not boarded (#{inspect(other)}): flying its own unit"
        )

        nil
    end
  catch
    :exit, reason ->
      Logger.warning(
        "Taxi for unit #{taxi.guid} not boarded (#{inspect(reason)}): flying its own unit"
      )

      nil
  end

  # -- events ----------------------------------------------------------------------

  defp on_event(:tick, %{splines: [spline | _]} = taxi, state) do
    elapsed = now() - taxi.hop_started
    position = Spline.position_at(spline, min(elapsed, spline.cycle_ms))
    schedule(taxi.ref, :tick, @tick_ms)
    {[], state |> move_to(taxi, position, nil) |> CreatureView.maybe_sync()}
  end

  defp on_event(:hop_end, %{splines: [_done | []]} = taxi, state), do: finish(taxi, state)

  defp on_event(:hop_end, %{splines: [_done | rest]} = taxi, state) do
    {packets, taxi} = begin_hop(%{taxi | splines: rest})
    {packets, put_in(state.session_data[:taxi_flight], taxi)}
  end

  defp on_event(_event, _taxi, state), do: {[], state}

  defp begin_hop(%{splines: [spline | _]} = taxi) do
    taxi = Map.put(taxi, :hop_started, now())
    schedule(taxi.ref, :hop_end, round(spline.cycle_ms))
    {List.wrap(entity_command(taxi, hop_commands(spline))), taxi}
  end

  defp finish(taxi, state) do
    %{position: position} = destination = taxi.destination
    packets = landing(taxi, position, destination[:rotation])

    Logger.info("Taxi flight for unit #{taxi.guid} landed at #{inspect(position)}")

    state =
      state
      |> move_to(taxi, position, destination[:rotation])
      |> drop_flight()
      |> CreatureView.maybe_sync()

    {packets, state}
  end

  # In the taxi: the zone lands the taxi, then the player, and removes the
  # taxi, in order with the taxi's other packets (Zone.TaxiVehicle).
  defp landing(%{vehicle: vehicle} = taxi, position, rotation) when is_integer(vehicle) do
    BezgelorWorld.Zone.Instance.land_taxi(
      {taxi.world_id, taxi.instance_id},
      taxi.guid,
      position,
      rotation
    )

    []
  catch
    :exit, _ -> [control_back(taxi)]
  end

  defp landing(taxi, position, _rotation),
    do: [entity_command(taxi, landing_commands(position)), control_back(taxi)]

  defp control_back(taxi),
    do:
      {:server_movement_control,
       encode(%ServerMovementControl{ticket: 1, immediate: true, unit_id: taxi.guid})}

  # -- entity commands -------------------------------------------------------------

  @doc "Commands that fly a unit along `spline` from its start."
  @spec hop_commands(Spline.t()) :: [map()]
  def hop_commands(%Spline{} = spline) do
    [
      %{type: :set_state, state: @state_flying},
      %{type: :set_move_defaults, blend: false},
      # Face along the spline
      %{type: :set_rotation_defaults, blend: false},
      %{
        type: :set_position_spline,
        spline_id: spline.spline_id,
        speed: spline.speed,
        position: 0.0,
        mode: spline.mode,
        offset: 0,
        blend: false,
        is_continuing: false,
        adjust_speed_to_length: true
      }
    ]
  end

  @doc "Commands that put the unit down at `position` (back on the ground)."
  @spec landing_commands({float(), float(), float()}) :: [map()]
  def landing_commands(position) do
    [
      %{type: :set_state_default},
      %{type: :set_move_defaults, blend: false},
      %{type: :set_position, position: position, blend: true}
    ]
  end

  @doc """
  Commands for a passenger leaving its taxi at `position` facing `rotation`:
  off the platform (positions are the world's again), the default state, at
  the destination.
  """
  @spec off_vehicle_commands({float(), float(), float()}, {float(), float(), float()} | nil) :: [
          map()
        ]
  def off_vehicle_commands(position, rotation) do
    [
      %{type: :set_platform, unit_id: 0},
      %{type: :set_state_default},
      %{type: :set_move_defaults, blend: false},
      %{type: :set_position, position: position, blend: false},
      %{type: :set_rotation, rotation: rotation || {0.0, 0.0, 0.0}, blend: false}
    ]
  end

  # The flying unit's commands. The player's own unit: its client directly and
  # the other players through the zone. The taxi: everyone through the zone, so
  # they follow the taxi's creation there.
  defp entity_command(taxi, commands) do
    payload = CreatureMovement.encode(taxi.unit, commands)

    if taxi.vehicle do
      broadcast(taxi, {:server_entity_command, payload})
      nil
    else
      broadcast(taxi, {:server_entity_command, payload, taxi.guid})
      {:server_entity_command, payload}
    end
  end

  defp broadcast(%{world_id: world_id} = taxi, message) when not is_nil(world_id) do
    BezgelorWorld.Zone.Instance.broadcast({world_id, taxi.instance_id}, message)
  catch
    :exit, _ -> :ok
  end

  defp broadcast(_taxi, _message), do: :ok

  # -- position bookkeeping --------------------------------------------------------

  # The zone owns the player's position; the connection keeps its own copy
  # (trigger volumes, creature view, saves) - as for client movement.
  defp move_to(state, taxi, position, rotation) do
    if taxi.world_id && taxi.guid do
      BezgelorWorld.Zone.Instance.player_moved(
        {taxi.world_id, taxi.instance_id},
        taxi.guid,
        position,
        rotation
      )
    end

    MovementHandler.apply_movement(state, position, rotation)
  catch
    :exit, _ -> MovementHandler.apply_movement(state, position, rotation)
  end

  defp drop_flight(state), do: update_in(state.session_data, &Map.delete(&1, :taxi_flight))

  defp schedule(ref, event, ms), do: Process.send_after(self(), {:taxi_flight, ref, event}, ms)

  defp now, do: System.monotonic_time(:millisecond)

  defp control_remove,
    do: {:server_movement_control_remove, encode(%ServerMovementControlRemove{})}

  defp encode(%module{} = packet) do
    {:ok, writer} = module.write(packet, PacketWriter.new())
    PacketWriter.to_binary(writer)
  end
end
