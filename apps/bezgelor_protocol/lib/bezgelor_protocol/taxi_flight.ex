defmodule BezgelorProtocol.TaxiFlight do
  @moduledoc """
  Flying the connection's player along a purchased taxi route (design, not in
  NexusForever; see docs/research/2026-10-10-taxis.md).

  Each hop of the route has a client Spline2 (matched to its TaxiRoute at
  extraction). The server takes movement control from the client
  (ServerMovementControlRemove, as NexusForever's `SetControl(null)`), then
  sends the player's own unit a SetPositionSpline entity command, the same
  command creatures patrol with: the client flies the unit along the spline
  by itself. The state has Move without the ground bit 0x100, so the unit is
  drawn at the spline's height instead of being snapped to the terrain
  (`BezgelorProtocol.CreatureMovement`). Other players get the same command.

  While flying, the server's idea of the player's position follows the spline
  (`BezgelorCore.Spline`, the client's own timing) once a second, so the zone,
  creature views and saves stay in step. At the end of a hop the next hop's
  spline starts; after the last, the unit is put on the destination node's
  WorldLocation2 (SetPosition, state back to default) and control is given
  back (ServerMovementControl).

  Retail most likely seated the player on a taxi vehicle (GenericError
  Embark* codes, `GameLib.GetPlayerTaxiUnit`); which vehicle creature isn't in
  the client tables, so the player's own unit flies.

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

  @type flight :: %{splines: [Spline.t()], destination: map()}
  @type packets :: [{atom(), binary()}]

  @doc "Is the session's player on a taxi?"
  @spec flying?(map()) :: boolean()
  def flying?(session_data), do: Map.has_key?(session_data, :taxi_flight)

  @doc """
  Start flying `flight` (`BezgelorWorld.Taxi.flight/1`). Returns the packets for
  the player's client and the new state.
  """
  @spec start(map(), flight()) :: {packets(), map()}
  def start(state, %{splines: [_ | _] = splines, destination: destination}) do
    session = state.session_data

    taxi = %{
      ref: make_ref(),
      splines: splines,
      destination: destination,
      world_id: session[:world_id],
      instance_id: session[:instance_id] || 1,
      guid: session[:entity_guid]
    }

    Logger.info(
      "Taxi flight for unit #{taxi.guid}: splines #{inspect(Enum.map(splines, & &1.spline_id))}, " <>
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

      taxi ->
        state
        |> move_to(taxi, taxi.destination.position, taxi.destination[:rotation])
        |> drop_flight()
    end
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
    {[entity_command(taxi, hop_commands(spline))], taxi}
  end

  defp finish(taxi, state) do
    %{position: position} = destination = taxi.destination

    packets = [
      entity_command(taxi, landing_commands(position)),
      {:server_movement_control,
       encode(%ServerMovementControl{ticket: 1, immediate: true, unit_id: taxi.guid})}
    ]

    Logger.info("Taxi flight for unit #{taxi.guid} landed at #{inspect(position)}")

    state =
      state
      |> move_to(taxi, position, destination[:rotation])
      |> drop_flight()
      |> CreatureView.maybe_sync()

    {packets, state}
  end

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

  # The player's own client and the other players in the zone get the same command.
  defp entity_command(taxi, commands) do
    payload = CreatureMovement.encode(taxi.guid, commands)
    broadcast(taxi, payload)
    {:server_entity_command, payload}
  end

  defp broadcast(%{world_id: world_id} = taxi, payload) when not is_nil(world_id) do
    BezgelorWorld.Zone.Instance.broadcast(
      {world_id, taxi.instance_id},
      {:server_entity_command, payload, taxi.guid}
    )
  catch
    :exit, _ -> :ok
  end

  defp broadcast(_taxi, _payload), do: :ok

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
