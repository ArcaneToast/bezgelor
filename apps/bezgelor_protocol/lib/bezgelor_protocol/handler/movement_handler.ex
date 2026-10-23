defmodule BezgelorProtocol.Handler.MovementHandler do
  @moduledoc """
  Handler for ClientMovement packets.

  Updates character position and broadcasts to nearby players.
  Position updates are throttled to reduce database writes.

  ## Flow

  1. Parse movement packet
  2. Validate player is in world
  3. Update entity position in memory
  4. Periodically persist to database
  5. Broadcast to nearby players (future)
  """

  @behaviour BezgelorProtocol.Handler
  @compile {:no_warn_undefined, [BezgelorWorld.TriggerManager, BezgelorWorld.EventDispatcher]}

  alias BezgelorProtocol.Packets.World.ClientMovement
  alias BezgelorProtocol.PacketReader
  alias BezgelorDb.Characters
  alias BezgelorCore.Entity

  require Logger

  # Minimum time between database position saves (milliseconds)
  @position_save_interval_ms 5000

  @impl true
  def handle(payload, state) do
    reader = PacketReader.new(payload)

    case ClientMovement.read(reader) do
      {:ok, packet, _reader} ->
        process_movement(packet, state)

      {:error, reason} ->
        Logger.warning("Failed to parse ClientMovement: #{inspect(reason)}")
        {:error, reason}
    end
  end

  defp process_movement(packet, state) do
    unless state.session_data[:in_world] do
      Logger.warning("Movement received before player entered world")
      {:error, :not_in_world}
    else
      do_process_movement(packet, state)
    end
  end

  defp do_process_movement(packet, state) do
    {:ok, apply_movement(state, ClientMovement.position(packet), ClientMovement.rotation(packet))}
  end

  @doc """
  Apply a new player position (and optional rotation) to the session.

  Updates the in-memory entity (persisted on logout), saves to the database at
  most every #{@position_save_interval_ms}ms, and checks trigger volumes. Used by
  `EntityCommandHandler`, which decodes the client's real movement packet.
  """
  @spec apply_movement(map(), {float(), float(), float()}, {float(), float(), float()} | nil) ::
          map()
  def apply_movement(state, new_position, new_rotation) do
    entity = state.session_data[:entity]

    if entity do
      old_position = entity.position || new_position
      rotation = new_rotation || entity.rotation || {0.0, 0.0, 0.0}
      updated_entity = Entity.update_position(entity, new_position, rotation)

      state
      |> put_in([Access.key(:session_data), :entity], updated_entity)
      |> maybe_save_position(state.session_data[:character_id], updated_entity)
      |> maybe_sample_position(new_position, rotation)
      |> check_trigger_volumes(old_position, new_position)
      # The zone the position is in, from the map (BezgelorProtocol.WorldZone).
      |> BezgelorProtocol.WorldZone.moved(new_position)
    else
      state
    end
  end

  @doc """
  The player turned without moving (a ClientEntityCommand with a SetRotation and no
  SetPosition): only the connection's copy of its facing changes, so the next periodic
  save and the creature view use it. Nothing that depends on position runs.
  """
  @spec apply_rotation(map(), {float(), float(), float()}) :: map()
  def apply_rotation(state, rotation) do
    case state.session_data[:entity] do
      %{} = entity ->
        put_in(state, [Access.key(:session_data), :entity], %{entity | rotation: rotation})

      _ ->
        state
    end
  end

  # The event stream's debug tier: a position sample at most every 2 s while the
  # character's debug recording is on (one :persistent_term read otherwise).
  @debug_sample_ms 2_000

  defp maybe_sample_position(state, {x, y, z}, rotation) do
    cid = state.session_data[:character_id]

    with true <- is_integer(cid) and Bezgelor.Events.debug?(cid),
         now = System.monotonic_time(:millisecond),
         true <- now - (state.session_data[:last_debug_sample] || 0) >= @debug_sample_ms do
      Bezgelor.Events.emit(:debug_position, %{
        character_id: cid,
        world_id: state.session_data[:world_id],
        world_zone_id: state.session_data[:zone_id],
        instance_id: state.session_data[:instance_id],
        x: x,
        y: y,
        z: z,
        rotation: elem(rotation, 0)
      })

      put_in(state.session_data[:last_debug_sample], now)
    else
      _ -> state
    end
  end

  # Check if player entered any trigger volumes
  defp check_trigger_volumes(state, old_position, new_position) do
    triggers = state.session_data[:zone_triggers] || []
    active_triggers = state.session_data[:active_triggers] || MapSet.new()

    if triggers == [] do
      state
    else
      alias BezgelorWorld.TriggerManager

      {entered, _exited, new_active} =
        TriggerManager.check_triggers(triggers, old_position, new_position, active_triggers)

      state = put_in(state.session_data[:active_triggers], new_active)

      # Fire events for entered triggers
      if entered != [] do
        zone_id = state.session_data[:zone_id] || 0
        fire_trigger_events(entered, zone_id, state)
      else
        state
      end
    end
  end

  defp fire_trigger_events([], _zone_id, state), do: state

  defp fire_trigger_events([trigger_id | rest], zone_id, state) do
    alias BezgelorWorld.EventDispatcher

    Logger.info("Player entered trigger #{trigger_id} in zone #{zone_id}")

    # Dispatch enter_area event for quest objectives
    {updated_session, _packets} =
      EventDispatcher.dispatch_enter_area(state.session_data, trigger_id, zone_id)

    state = %{state | session_data: updated_session}

    fire_trigger_events(rest, zone_id, state)
  end

  # Throttle database position saves
  defp maybe_save_position(state, character_id, entity) do
    now = System.monotonic_time(:millisecond)
    last_save = state.session_data[:last_position_save] || 0

    if character_id && now - last_save >= @position_save_interval_ms do
      save_position(character_id, entity)
      put_in(state.session_data[:last_position_save], now)
    else
      state
    end
  end

  defp save_position(character_id, entity) do
    case Characters.get_character(character_id) do
      nil ->
        Logger.warning("Character #{character_id} not found for position update")
        :ok

      character ->
        {x, y, z} = entity.position
        {rx, ry, rz} = entity.rotation || {0.0, 0.0, 0.0}

        position_attrs = %{
          location_x: x,
          location_y: y,
          location_z: z,
          rotation_x: rx,
          rotation_y: ry,
          rotation_z: rz
        }

        case Characters.update_position(character, position_attrs) do
          {:ok, _} ->
            :ok

          {:error, reason} ->
            Logger.warning(
              "Failed to save position for character #{character_id}: #{inspect(reason)}"
            )

            :ok
        end
    end
  end
end
