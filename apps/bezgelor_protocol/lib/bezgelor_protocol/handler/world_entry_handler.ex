defmodule BezgelorProtocol.Handler.WorldEntryHandler do
  @moduledoc """
  Handler for ClientEnteredWorld packets.

  Called when the client finishes loading the world after receiving
  ServerWorldEnter. Spawns the player entity and sends initial game state.

  ## Flow

  1. Verify character is selected
  2. Generate unique entity GUID
  3. Create player entity
  4. Send ServerEntityCreate to spawn the player
  5. Load quests and send ServerQuestInit (ServerQuestList)
  6. Mark session as in-world
  """

  @behaviour BezgelorProtocol.Handler
  @compile {:no_warn_undefined,
            [
              BezgelorWorld.Zone.PlayerQuests,
              BezgelorWorld.Quest.QuestLog,
              BezgelorWorld.Handler.AchievementHandler,
              BezgelorWorld.Mail.Service,
              BezgelorWorld.Cinematic.CinematicManager,
              BezgelorWorld.TriggerManager,
              BezgelorWorld.CreatureManager,
              BezgelorWorld.WorldManager,
              BezgelorWorld.Zone.Instance,
              BezgelorWorld.Zone.InstanceSupervisor
            ]}

  alias BezgelorProtocol.Packets.World.{
    ServerEntityCreate,
    ServerQuestList,
    ServerPlayerEnteredWorld
  }

  alias BezgelorWorld.Quest.QuestLog
  alias BezgelorWorld.Zone.PlayerQuests

  alias BezgelorProtocol.PacketWriter
  alias BezgelorCore.Entity
  alias BezgelorWorld.Handler.AchievementHandler
  alias BezgelorWorld.TriggerManager
  alias BezgelorWorld.Cinematic.CinematicManager
  alias BezgelorWorld.WorldManager
  alias BezgelorWorld.Zone.Instance, as: ZoneInstance
  alias BezgelorWorld.Zone.InstanceSupervisor

  require Logger

  @impl true
  def handle(_payload, state) do
    character = state.session_data[:character]

    if is_nil(character) do
      Logger.warning("ClientEnteredWorld received without character selected")
      {:error, :no_character_selected}
    else
      spawn_player(character, state)
    end
  end

  defp spawn_player(character, state) do
    # The zone instance this connection is registered in, if any (see leave_other_zone/4).
    previous_zone = {state.session_data[:world_id], state.session_data[:instance_id] || 1}

    # Get spawn location from session or use character's last location
    # spawn_location comes from Zone.spawn_location/1 which returns:
    # %{world_id, zone_id, position: {x, y, z}, rotation: {rx, ry, rz}}
    spawn_location = state.session_data[:spawn_location]

    spawn =
      if spawn_location do
        %{
          position: spawn_location.position,
          rotation: spawn_location.rotation
        }
      else
        %{
          position:
            {character.location_x || 0.0, character.location_y || 0.0,
             character.location_z || 0.0},
          rotation:
            {character.rotation_x || 0.0, character.rotation_y || 0.0,
             character.rotation_z || 0.0}
        }
      end

    # Build entity spawn packet directly from character (preserves appearance data)
    entity_packet = ServerEntityCreate.from_character(character, spawn)

    # The GUID from from_character is character.id + 0x2000_0000
    guid = entity_packet.guid

    # Create entity for internal state tracking
    entity = Entity.from_character(character, guid)
    entity = %{entity | position: spawn.position, rotation: spawn.rotation}

    # Encode entity packet
    writer = PacketWriter.new()
    {:ok, writer} = ServerEntityCreate.write(entity_packet, writer)
    entity_packet_data = PacketWriter.to_binary(writer)

    # The quest log (NexusForever QuestManager.SendInitialPackets). The zone
    # instance loads the same log from the quest store when the player enters.
    quest_log = PlayerQuests.load(character)
    quest_list_packet = QuestLog.init_packet(quest_log)
    quest_writer = PacketWriter.new()
    {:ok, quest_writer} = ServerQuestList.write(quest_list_packet, quest_writer)
    quest_packet_data = PacketWriter.to_binary(quest_writer)

    # Note: Inventory is sent via ServerPlayerCreate in CharacterSelectHandler during loading.
    # ServerItemAdd packets are only for runtime item additions, not initial load.

    # Start achievement handler for this character
    account_id = state.session_data[:account_id]

    # Connection PID is self() since handlers run in the Connection GenServer
    connection_pid = self()

    # One achievement handler per connection: world entry happens again after
    # every teleport (NexusForever re-sends AchievementManager's initial packets).
    achievement_handler = achievement_handler(state, connection_pid, character, account_id)

    # Send achievement list to client
    AchievementHandler.send_achievement_list(connection_pid, character.id)

    # Update session state
    state = put_in(state.session_data[:entity_guid], guid)
    state = put_in(state.session_data[:entity], entity)
    state = put_in(state.session_data[:in_world], true)
    state = put_in(state.session_data[:achievement_handler], achievement_handler)

    # Load trigger volumes for the zone
    spawn_location = state.session_data[:spawn_location]
    zone_id = if spawn_location, do: spawn_location.zone_id, else: character.world_zone_id
    world_id = if spawn_location, do: spawn_location.world_id, else: character.world_id

    # Teleports to coordinates don't know the WorldZone (0): no trigger volumes.
    triggers = if zone_id in [nil, 0], do: [], else: TriggerManager.load_zone_triggers(zone_id)
    state = put_in(state.session_data[:zone_triggers], triggers)
    state = put_in(state.session_data[:active_triggers], MapSet.new())
    state = put_in(state.session_data[:zone_id], zone_id)
    # Single instance per zone for now
    state = put_in(state.session_data[:instance_id], 1)
    state = put_in(state.session_data[:world_id], world_id)

    Logger.debug("Loaded #{length(triggers)} trigger volumes for zone #{zone_id}")

    Logger.info(
      "Player '#{character.name}' (GUID: #{guid}, Level: #{character.level}) entered world " <>
        "zone_id=#{zone_id} world_id=#{world_id} at #{inspect(entity.position)} with #{map_size(quest_log.quests)} quests"
    )

    # Register session with WorldManager for multiplayer visibility
    # instance_id = 1 for now (single instance per zone)
    instance_id = 1
    WorldManager.register_session(account_id, character.id, character.name, self())
    WorldManager.set_entity_guid(account_id, guid)
    # Use world_id (not zone_id) since Zone.Instance is keyed by world_id
    WorldManager.update_session_zone(account_id, world_id, instance_id)

    # The inbox, to a fresh connection only (a teleport's re-entry sends nothing).
    BezgelorWorld.Mail.Service.login(character.id, connection_pid)

    # The zone instance owns the player's world state from here on. It also
    # introduces this player and the players already there to each other.
    # A teleport has already left the old instance (BezgelorProtocol.Teleport).
    leave_other_zone(previous_zone, world_id, instance_id, guid)
    # The zone instance needs the WorldZone the player is in (path episodes).
    # After a teleport to coordinates it is 0 until the client reports it
    # (ClientZoneChange); the stored one would be the old world's.
    character =
      if is_integer(zone_id) and is_map_key(character, :world_zone_id),
        do: %{character | world_zone_id: zone_id},
        else: character

    enter_zone(world_id, instance_id, entity, character, carried_cooldowns(state))

    # NexusForever Player.OnEnteredWorld: the teleport (if any) is complete.
    state =
      update_in(state.session_data, &Map.drop(&1, [:pending_teleport, :carried_cooldowns]))

    # Build ServerPlayerEnteredWorld packet - this dismisses the loading screen
    entered_world_writer = PacketWriter.new()

    {:ok, entered_world_writer} =
      ServerPlayerEnteredWorld.write(%ServerPlayerEnteredWorld{}, entered_world_writer)

    entered_world_data = PacketWriter.to_binary(entered_world_writer)

    # Check for zone entry cinematics (e.g., tutorial intro)
    cinematic_packets = build_cinematic_packets(state.session_data, zone_id)

    # Creatures near the player; registers this connection's visible set so later
    # movement updates and creature movement stay in sync (see CreatureView).
    {creature_packets, session_data} =
      BezgelorProtocol.CreatureView.enter_world(state.session_data, world_id, spawn.position)

    state = %{state | session_data: session_data}

    Logger.debug(
      "Sending #{length(creature_packets)} creature entity packets to player at #{inspect(spawn.position)}"
    )

    # Base packets always sent
    base_packets = [
      {:server_entity_create, entity_packet_data},
      {:server_quest_list, quest_packet_data}
    ]

    # Order: player entity, creatures, quest list, cinematics, entered_world (dismisses loading)
    # Note: Inventory already sent via ServerPlayerCreate in CharacterSelectHandler
    final_packets =
      base_packets ++
        creature_packets ++
        cinematic_packets ++
        [{:server_player_entered_world, entered_world_data}]

    {:reply_multi_world_encrypted, final_packets, state}
  end

  # Build cinematic packets if a cinematic should play on zone entry
  defp build_cinematic_packets(session_data, zone_id) do
    case CinematicManager.on_zone_enter(session_data, zone_id) do
      {:play, packets} ->
        Logger.info("Playing zone entry cinematic with #{length(packets)} packets")
        encode_cinematic_packets(packets)

      :none ->
        []
    end
  end

  # Encode a list of cinematic packet structs to binary format
  defp encode_cinematic_packets(packets) do
    Enum.map(packets, fn packet ->
      opcode = packet.__struct__.opcode()
      writer = PacketWriter.new()
      {:ok, writer} = packet.__struct__.write(packet, writer)
      data = PacketWriter.to_binary(writer)
      {opcode, data}
    end)
  end

  defp achievement_handler(state, connection_pid, character, account_id) do
    case state.session_data[:achievement_handler] do
      pid when is_pid(pid) ->
        if Process.alive?(pid), do: pid, else: start_achievement_handler(connection_pid, character, account_id)

      _ ->
        start_achievement_handler(connection_pid, character, account_id)
    end
  end

  defp start_achievement_handler(connection_pid, character, account_id) do
    {:ok, pid} = AchievementHandler.start_link(connection_pid, character.id, account_id: account_id)
    pid
  end

  # Still registered in another zone instance (ClientEnteredWorld without a
  # teleport having left it): leave it first.
  defp leave_other_zone({nil, _}, _world_id, _instance_id, _guid), do: :ok
  defp leave_other_zone({world_id, instance_id}, world_id, instance_id, _guid), do: :ok

  defp leave_other_zone(previous_zone, _world_id, _instance_id, guid) do
    ZoneInstance.leave(previous_zone, guid)
  catch
    :exit, _ -> :ok
  end

  # Spell cooldowns a teleport carried over (deadlines), as remaining ms.
  defp carried_cooldowns(state) do
    now = System.monotonic_time(:millisecond)

    for {id, deadline} <- state.session_data[:carried_cooldowns] || %{},
        deadline > now,
        into: %{},
        do: {id, deadline - now}
  end

  defp enter_zone(world_id, instance_id, entity, character, cooldowns) do
    case InstanceSupervisor.get_or_start_instance(world_id, instance_id) do
      {:ok, _pid} ->
        ZoneInstance.enter({world_id, instance_id}, entity, character, self(), cooldowns)

      {:error, reason} ->
        Logger.error(
          "Could not enter zone instance #{world_id}/#{instance_id}: #{inspect(reason)}"
        )
    end
  end
end
