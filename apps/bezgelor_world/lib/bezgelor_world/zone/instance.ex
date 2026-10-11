defmodule BezgelorWorld.Zone.Instance do
  @moduledoc """
  Zone instance GenServer.

  Each instance represents an active shard of a zone containing:
  - Entities (players, creatures, objects)
  - Zone-specific state
  - Spatial index for range queries

  ## Instance Types

  - **Open World**: Shared instances (e.g., main world zones)
  - **Dungeon**: Private instances per group
  - **Housing**: Private instances per player/guild

  ## Player ownership

  The instance is the authority for its players' world state: the entity
  (position, rotation, health, ...), the player's connection process, and the
  data needed to describe the player to others. Connections register with
  `enter/4`, forward movement with `player_moved/4` and leave with `leave/2`
  (which returns the final entity for persistence). The instance monitors each
  connection, so a dropped connection is cleaned up even if it never calls
  `leave/2`. Packets to players go straight to their connections - no
  WorldManager lookup per broadcast.

  ## Usage

      # Add a player to the zone
      Zone.Instance.add_entity(instance, player_entity)

      # Find entities in range
      Zone.Instance.entities_in_range(instance, {x, y, z}, 100.0)

      # Broadcast to all entities
      Zone.Instance.broadcast(instance, {:chat, sender, message})
  """

  use GenServer

  alias BezgelorCore.{Entity, SpatialGrid}
  alias BezgelorProtocol.{AbilityPackets, Connection, PacketWriter}

  alias BezgelorProtocol.Packets.World.{
    ServerEntityCreate,
    ServerEntityDestroy,
    ServerEntityStatUpdateFloat
  }

  alias BezgelorWorld.{CreatureManager, HarvestNodeManager}
  alias BezgelorWorld.Zone.PlayerQuests
  alias BezgelorWorld.Spell.{Caster, DefaultAttack, PlayerProperties, Unit, Vital}

  require Logger

  @type instance_id :: non_neg_integer()

  @type state :: %{
          zone_id: non_neg_integer(),
          instance_id: instance_id(),
          zone_data: map(),
          entities: %{non_neg_integer() => Entity.t()},
          spatial_grid: SpatialGrid.t(),
          players: MapSet.t(non_neg_integer()),
          creatures: MapSet.t(non_neg_integer()),
          player_info: %{non_neg_integer() => player_info()}
        }

  # Per-player data the instance needs besides the entity.
  @type player_info :: %{
          connection: pid(),
          monitor: reference(),
          character: map(),
          properties: map(),
          vitals: %{non_neg_integer() => float()},
          caster: Caster.t()
        }

  # Client API

  @doc """
  Start a zone instance.
  """
  def start_link(opts) do
    zone_id = Keyword.fetch!(opts, :zone_id)
    instance_id = Keyword.fetch!(opts, :instance_id)

    GenServer.start_link(__MODULE__, opts, name: via_tuple(zone_id, instance_id))
  end

  @doc """
  Get the registry name for a zone instance.
  """
  def via_tuple(zone_id, instance_id) do
    {:via, Registry, {BezgelorWorld.ZoneRegistry, {zone_id, instance_id}}}
  end

  @doc """
  Add an entity to the zone.
  """
  @spec add_entity(pid() | {non_neg_integer(), instance_id()}, Entity.t()) :: :ok
  def add_entity(instance, %Entity{} = entity) when is_pid(instance) do
    GenServer.cast(instance, {:add_entity, entity})
  end

  def add_entity({zone_id, instance_id}, %Entity{} = entity) do
    GenServer.cast(via_tuple(zone_id, instance_id), {:add_entity, entity})
  end

  @doc """
  Remove an entity from the zone.
  """
  @spec remove_entity(pid() | {non_neg_integer(), instance_id()}, non_neg_integer()) :: :ok
  def remove_entity(instance, guid) when is_pid(instance) do
    GenServer.cast(instance, {:remove_entity, guid})
  end

  def remove_entity({zone_id, instance_id}, guid) do
    GenServer.cast(via_tuple(zone_id, instance_id), {:remove_entity, guid})
  end

  # Timeout for GenServer calls to prevent deadlocks (10 seconds)
  @call_timeout 10_000

  @doc """
  Register a player (owned by `connection`) in the zone.

  `character` is the character record used to describe the player to others
  (name, race, class, appearance, gear). Other players are sent this player's
  ServerEntityCreate and this player is sent theirs.
  """
  @spec enter({non_neg_integer(), instance_id()}, Entity.t(), map(), pid()) :: :ok
  def enter({zone_id, instance_id}, %Entity{type: :player} = entity, character, connection) do
    GenServer.call(
      via_tuple(zone_id, instance_id),
      {:enter, entity, character, connection},
      @call_timeout
    )
  end

  @doc "Remove a player; returns its final entity (authoritative state for persistence)."
  @spec leave({non_neg_integer(), instance_id()}, non_neg_integer()) :: {:ok, Entity.t()} | :error
  def leave({zone_id, instance_id}, guid) do
    GenServer.call(via_tuple(zone_id, instance_id), {:leave, guid}, @call_timeout)
  end

  @doc """
  A player cast an ability (resolved to its Spell4Base id and tier by the
  connection). Non-blocking; results go to the players as spell packets.
  """
  @spec cast_spell({non_neg_integer(), instance_id()}, non_neg_integer(), Caster.request()) :: :ok
  def cast_spell({zone_id, instance_id}, guid, request) do
    GenServer.cast(via_tuple(zone_id, instance_id), {:cast_spell, guid, request})
  end

  @doc """
  A player's default attack (ClientCastDefaultAttack): casts its class's
  default attack spell (`BezgelorWorld.Spell.DefaultAttack`) at its target.
  """
  @spec default_attack({non_neg_integer(), instance_id()}, non_neg_integer()) :: :ok
  def default_attack({zone_id, instance_id}, guid) do
    GenServer.cast(via_tuple(zone_id, instance_id), {:default_attack, guid})
  end

  @doc "A player selected a target (ClientEntitySelect); 0 clears it."
  @spec set_target({non_neg_integer(), instance_id()}, non_neg_integer(), non_neg_integer()) ::
          :ok
  def set_target({zone_id, instance_id}, guid, target_guid) do
    GenServer.cast(via_tuple(zone_id, instance_id), {:set_target, guid, target_guid})
  end

  @doc "A player cancelled one of its casts (ClientSpellStopCast)."
  @spec stop_cast({non_neg_integer(), instance_id()}, non_neg_integer(), non_neg_integer()) :: :ok
  def stop_cast({zone_id, instance_id}, guid, cast_id) do
    GenServer.cast(via_tuple(zone_id, instance_id), {:stop_cast, guid, cast_id})
  end

  @doc "A player moved (from its decoded ClientEntityCommand). Non-blocking."
  @spec player_moved(
          {non_neg_integer(), instance_id()},
          non_neg_integer(),
          Entity.position(),
          Entity.rotation() | nil
        ) ::
          :ok
  def player_moved({zone_id, instance_id}, guid, position, rotation) do
    GenServer.cast(via_tuple(zone_id, instance_id), {:player_moved, guid, position, rotation})
  end

  # Quests (NexusForever QuestManager, see BezgelorWorld.Zone.PlayerQuests).
  # Non-blocking; results go to the player as quest packets.

  @doc "ClientQuestAccept: accept `quest_id` (`location` 300 = not from an item)."
  def quest_accept({zone_id, instance_id}, guid, quest_id, location \\ 300),
    do: GenServer.cast(via_tuple(zone_id, instance_id), {:quest_accept, guid, quest_id, location})

  @doc "ClientQuestAbandon."
  def quest_abandon({zone_id, instance_id}, guid, quest_id),
    do: GenServer.cast(via_tuple(zone_id, instance_id), {:quest_abandon, guid, quest_id})

  @doc "ClientQuestComplete: turn in `quest_id` with Quest2Reward `reward` (0 = none)."
  def quest_complete({zone_id, instance_id}, guid, quest_id, reward, communicator),
    do:
      GenServer.cast(
        via_tuple(zone_id, instance_id),
        {:quest_complete, guid, quest_id, reward, communicator}
      )

  @doc "ClientQuestSetTracked."
  def quest_track({zone_id, instance_id}, guid, quest_id, tracked),
    do: GenServer.cast(via_tuple(zone_id, instance_id), {:quest_track, guid, quest_id, tracked})

  @doc """
  Progress a player's objectives of QuestObjectiveType `type` with `data`
  directly, like NexusForever's `quest objective` GM command (for objective
  types the server can't detect yet, e.g. SucceedCSI).
  """
  def quest_objective({zone_id, instance_id}, guid, type, data, progress \\ 1),
    do:
      GenServer.cast(
        via_tuple(zone_id, instance_id),
        {:quest_objective, guid, type, data, progress}
      )

  @doc "ClientEntityInteract: quest objectives for interacting with unit `unit_id`."
  def entity_interact({zone_id, instance_id}, guid, unit_id),
    do: GenServer.cast(via_tuple(zone_id, instance_id), {:entity_interact, guid, unit_id})

  @doc """
  Get an entity by GUID.
  """
  @spec get_entity(pid() | {non_neg_integer(), instance_id()}, non_neg_integer()) ::
          {:ok, Entity.t()} | :error
  def get_entity(instance, guid) when is_pid(instance) do
    GenServer.call(instance, {:get_entity, guid}, @call_timeout)
  end

  def get_entity({zone_id, instance_id}, guid) do
    GenServer.call(via_tuple(zone_id, instance_id), {:get_entity, guid}, @call_timeout)
  end

  @doc """
  Get the creature_id (template ID) for an entity by GUID.

  Returns {:ok, creature_id} if the entity exists and is a creature,
  or :error if not found or not a creature.
  """
  @spec get_entity_creature_id(pid() | {non_neg_integer(), instance_id()}, non_neg_integer()) ::
          {:ok, non_neg_integer()} | :error
  def get_entity_creature_id(instance, guid) when is_pid(instance) do
    GenServer.call(instance, {:get_entity_creature_id, guid}, @call_timeout)
  end

  def get_entity_creature_id({zone_id, instance_id}, guid) do
    GenServer.call(
      via_tuple(zone_id, instance_id),
      {:get_entity_creature_id, guid},
      @call_timeout
    )
  end

  @doc """
  Update an entity's state.
  """
  @spec update_entity(
          pid() | {non_neg_integer(), instance_id()},
          non_neg_integer(),
          (Entity.t() -> Entity.t())
        ) ::
          :ok | :error
  def update_entity(instance, guid, update_fn) when is_pid(instance) do
    GenServer.call(instance, {:update_entity, guid, update_fn}, @call_timeout)
  end

  def update_entity({zone_id, instance_id}, guid, update_fn) do
    GenServer.call(
      via_tuple(zone_id, instance_id),
      {:update_entity, guid, update_fn},
      @call_timeout
    )
  end

  @doc """
  Update an entity's position efficiently.

  This is more efficient than update_entity when only the position changes,
  as it avoids the overhead of a full entity update.
  """
  @spec update_entity_position(
          pid() | {non_neg_integer(), instance_id()},
          non_neg_integer(),
          Entity.position()
        ) ::
          :ok | :error
  def update_entity_position(instance, guid, position) when is_pid(instance) do
    GenServer.call(instance, {:update_entity_position, guid, position}, @call_timeout)
  end

  def update_entity_position({zone_id, instance_id}, guid, position) do
    GenServer.call(
      via_tuple(zone_id, instance_id),
      {:update_entity_position, guid, position},
      @call_timeout
    )
  end

  @doc """
  Find entities within range of a position.
  """
  @spec entities_in_range(pid() | {non_neg_integer(), instance_id()}, Entity.position(), float()) ::
          [Entity.t()]
  def entities_in_range(instance, position, radius) when is_pid(instance) do
    GenServer.call(instance, {:entities_in_range, position, radius}, @call_timeout)
  end

  def entities_in_range({zone_id, instance_id}, position, radius) do
    GenServer.call(
      via_tuple(zone_id, instance_id),
      {:entities_in_range, position, radius},
      @call_timeout
    )
  end

  @doc """
  Get all players in the zone.
  """
  @spec list_players(pid() | {non_neg_integer(), instance_id()}) :: [Entity.t()]
  def list_players(instance) when is_pid(instance) do
    GenServer.call(instance, :list_players, @call_timeout)
  end

  def list_players({zone_id, instance_id}) do
    GenServer.call(via_tuple(zone_id, instance_id), :list_players, @call_timeout)
  end

  @doc """
  Get player count in the zone.
  """
  @spec player_count(pid() | {non_neg_integer(), instance_id()}) :: non_neg_integer()
  def player_count(instance) when is_pid(instance) do
    GenServer.call(instance, :player_count, @call_timeout)
  end

  def player_count({zone_id, instance_id}) do
    GenServer.call(via_tuple(zone_id, instance_id), :player_count, @call_timeout)
  end

  @doc """
  Broadcast a message to all player entities in the zone.
  """
  @spec broadcast(pid() | {non_neg_integer(), instance_id()}, term()) :: :ok
  def broadcast(instance, message) when is_pid(instance) do
    GenServer.cast(instance, {:broadcast, message})
  end

  def broadcast({zone_id, instance_id}, message) do
    GenServer.cast(via_tuple(zone_id, instance_id), {:broadcast, message})
  end

  @doc """
  Get zone info.
  """
  @spec info(pid() | {non_neg_integer(), instance_id()}) :: map()
  def info(instance) when is_pid(instance) do
    GenServer.call(instance, :info, @call_timeout)
  end

  def info({zone_id, instance_id}) do
    GenServer.call(via_tuple(zone_id, instance_id), :info, @call_timeout)
  end

  # Server Callbacks

  @impl true
  def init(opts) do
    zone_id = Keyword.fetch!(opts, :zone_id)
    instance_id = Keyword.fetch!(opts, :instance_id)
    zone_data = Keyword.get(opts, :zone_data, %{})

    # Note: Registration with metadata happens via the :via tuple in start_link
    # The Registry stores metadata as the value during registration

    state = %{
      zone_id: zone_id,
      instance_id: instance_id,
      zone_data: zone_data,
      entities: %{},
      spatial_grid: SpatialGrid.new(50.0),
      players: MapSet.new(),
      creatures: MapSet.new(),
      player_info: %{}
    }

    Logger.info("Zone instance started: #{zone_data[:name] || zone_id} (instance #{instance_id})")

    # Load creature spawns asynchronously after init completes
    {:ok, state, {:continue, :load_spawns}}
  end

  @impl true
  def handle_continue(:load_spawns, state) do
    # Load spawns asynchronously - don't block zone startup
    # Managers log results directly
    CreatureManager.load_zone_spawns_async(state.zone_id)
    HarvestNodeManager.load_zone_spawns_async(state.zone_id)

    {:noreply, state}
  end

  @impl true
  def handle_cast({:add_entity, entity}, state) do
    entities = Map.put(state.entities, entity.guid, entity)
    spatial_grid = SpatialGrid.insert(state.spatial_grid, entity.guid, entity.position)

    # Track by type
    state =
      case entity.type do
        :player ->
          %{
            state
            | entities: entities,
              spatial_grid: spatial_grid,
              players: MapSet.put(state.players, entity.guid)
          }

        :creature ->
          %{
            state
            | entities: entities,
              spatial_grid: spatial_grid,
              creatures: MapSet.put(state.creatures, entity.guid)
          }

        _ ->
          %{state | entities: entities, spatial_grid: spatial_grid}
      end

    Logger.debug("Entity #{entity.guid} (#{entity.type}) added to zone #{state.zone_id}")
    {:noreply, publish_player_count(state)}
  end

  @impl true
  def handle_cast({:remove_entity, guid}, state) when is_map_key(state.player_info, guid) do
    {:noreply, drop_player(state, guid, :disconnect)}
  end

  def handle_cast({:remove_entity, guid}, state) do
    entity = Map.get(state.entities, guid)
    entities = Map.delete(state.entities, guid)
    spatial_grid = SpatialGrid.remove(state.spatial_grid, guid)

    state =
      if entity do
        case entity.type do
          :player ->
            %{
              state
              | entities: entities,
                spatial_grid: spatial_grid,
                players: MapSet.delete(state.players, guid)
            }

          :creature ->
            %{
              state
              | entities: entities,
                spatial_grid: spatial_grid,
                creatures: MapSet.delete(state.creatures, guid)
            }

          _ ->
            %{state | entities: entities, spatial_grid: spatial_grid}
        end
      else
        %{state | entities: entities, spatial_grid: spatial_grid}
      end

    Logger.debug("Entity #{guid} removed from zone #{state.zone_id}")
    {:noreply, publish_player_count(state)}
  end

  @impl true
  def handle_cast({:broadcast, message}, state) do
    case message do
      # Packet broadcast: {opcode, packet_data}
      {opcode, packet_data} when is_atom(opcode) and is_binary(packet_data) ->
        send_to_players(state, opcode, packet_data, nil)

      # Packet broadcast with exclusion: {opcode, packet_data, exclude_guid}
      {opcode, packet_data, exclude_guid} when is_atom(opcode) and is_binary(packet_data) ->
        send_to_players(state, opcode, packet_data, exclude_guid)

      # Legacy/debug message format
      _ ->
        Logger.debug(
          "Zone #{state.zone_id} broadcast: #{inspect(message)} to #{map_size(state.player_info)} players"
        )
    end

    {:noreply, state}
  end

  @impl true
  def handle_cast({:cast_spell, guid, request}, state) do
    now = System.monotonic_time(:millisecond)

    {:noreply,
     update_caster(state, guid, fn caster, unit -> traced_cast(caster, request, unit, now) end)}
  end

  @impl true
  def handle_cast({:default_attack, guid}, state) do
    now = System.monotonic_time(:millisecond)

    {:noreply,
     update_caster(state, guid, fn caster, unit, info ->
       case info.default_attack do
         nil ->
           {caster, []}

         spell4_id ->
           request = %{spell4_id: spell4_id, target_id: info.target || 0}
           traced_cast(caster, request, unit, now)
       end
     end)}
  end

  @impl true
  def handle_cast({:set_target, guid, target_guid}, state) do
    case Map.get(state.player_info, guid) do
      nil ->
        {:noreply, state}

      info ->
        target = if target_guid > 0, do: target_guid
        {:noreply, put_in(state.player_info[guid], %{info | target: target})}
    end
  end

  @impl true
  def handle_cast({:stop_cast, guid, cast_id}, state),
    do: {:noreply, update_caster(state, guid, fn caster -> Caster.stop(caster, cast_id) end)}

  @impl true
  def handle_cast({:player_moved, guid, position, rotation}, state) do
    case Map.get(state.entities, guid) do
      %Entity{type: :player} = entity ->
        updated = %{entity | position: position, rotation: rotation || entity.rotation}

        state = %{
          state
          | entities: Map.put(state.entities, guid, updated),
            spatial_grid: SpatialGrid.update(state.spatial_grid, guid, position)
        }

        # Only an actual change of position interrupts casts (rotation alone doesn't).
        state =
          if position != entity.position,
            do: update_caster(state, guid, fn caster -> Caster.moved(caster) end),
            else: state

        {:noreply, state}

      _ ->
        {:noreply, state}
    end
  end

  @impl true
  def handle_cast({:quest_accept, guid, quest_id, location}, state) do
    {:noreply,
     update_quests(state, guid, fn info, entity ->
       PlayerQuests.accept(info, quest_id, location, quest_ctx(state, entity, info))
     end)}
  end

  def handle_cast({:quest_abandon, guid, quest_id}, state),
    do: {:noreply, update_quests(state, guid, &PlayerQuests.abandon(&1, quest_id))}

  def handle_cast({:quest_complete, guid, quest_id, reward, communicator}, state) do
    {:noreply,
     update_quests(state, guid, fn info, entity ->
       PlayerQuests.complete(info, quest_id, reward, communicator, quest_ctx(state, entity, info))
     end)}
  end

  def handle_cast({:quest_track, guid, quest_id, tracked}, state),
    do: {:noreply, update_quests(state, guid, &PlayerQuests.track(&1, quest_id, tracked))}

  def handle_cast({:quest_objective, guid, type, data, progress}, state),
    do:
      {:noreply, update_quests(state, guid, &PlayerQuests.objective(&1, type, data, progress))}

  # NexusForever ClientEntityInteractionHandler: objectives for a visible unit.
  def handle_cast({:entity_interact, guid, unit_id}, state) do
    {:noreply,
     update_quests(state, guid, fn info, entity ->
       case visible_creature_id(state, entity, unit_id) do
         nil -> {info, []}
         creature_id -> PlayerQuests.interacted(info, creature_id)
       end
     end)}
  end

  # A creature died (BezgelorWorld.Quest.KillCredit): credit the killers here.
  def handle_cast({:quest_creature_killed, killers, creature_id}, state) do
    state =
      Enum.reduce(killers, state, fn guid, state ->
        update_quests(state, guid, &PlayerQuests.creature_killed(&1, creature_id))
      end)

    {:noreply, state}
  end

  @impl true
  def handle_call({:enter, entity, character, connection}, _from, state) do
    # Re-entering (e.g. back to character select and in again on the same
    # connection) replaces the previous registration.
    state = drop_player(state, entity.guid, :reenter)

    others = Map.to_list(state.player_info)
    equipped = PlayerProperties.equipped_items(character)

    info = %{
      connection: connection,
      monitor: Process.monitor(connection),
      character: character,
      # Base + equipment properties for spell damage, and the default attack
      # (which depends on the equipped weapon); refreshed on re-entry.
      properties: PlayerProperties.for_character(character, equipped),
      default_attack: DefaultAttack.spell4_id(character, equipped),
      # Known abilities and the Limited Action Set (Spell4Base ids), for spell
      # prerequisites. Action sets aren't persisted: the client has the default.
      spells: %{
        abilities: AbilityPackets.abilities(character),
        action_set: character |> AbilityPackets.default_action_set() |> Map.values()
      },
      target: nil,
      # Class resources (Kinetic Energy, ...), from 0 on each entry; the client
      # starts at 0 too.
      vitals: %{},
      caster: Caster.new(),
      guid: entity.guid,
      # The quest log (NexusForever QuestManager), from the quest store.
      quests: PlayerQuests.load(character)
    }

    state = %{
      state
      | entities: Map.put(state.entities, entity.guid, entity),
        spatial_grid: SpatialGrid.insert(state.spatial_grid, entity.guid, entity.position),
        players: MapSet.put(state.players, entity.guid),
        player_info: Map.put(state.player_info, entity.guid, info)
    }

    state = publish_player_count(state)

    # Players see each other zone-wide: describe the newcomer to the others and
    # the others to the newcomer, from their current (authoritative) entities.
    if others != [] do
      case player_create_packet(entity, character) do
        {:ok, data} ->
          Enum.each(others, fn {_guid, other} ->
            Connection.send_packet(other.connection, :server_entity_create, data)
          end)

        :error ->
          :ok
      end

      Enum.each(others, fn {guid, other} ->
        with %Entity{} = other_entity <- Map.get(state.entities, guid),
             {:ok, data} <- player_create_packet(other_entity, other.character) do
          Connection.send_packet(connection, :server_entity_create, data)
        end
      end)
    end

    Logger.debug(
      "Player #{entity.guid} entered zone #{state.zone_id} (#{MapSet.size(state.players)} players)"
    )

    {:reply, :ok, state}
  end

  @impl true
  def handle_call({:leave, guid}, _from, state) do
    case Map.get(state.entities, guid) do
      %Entity{type: :player} = entity ->
        {:reply, {:ok, entity}, drop_player(state, guid, :disconnect)}

      _ ->
        {:reply, :error, state}
    end
  end

  @impl true
  def handle_call(:get_state, _from, state) do
    {:reply, state, state}
  end

  @impl true
  def handle_call({:get_entity, guid}, _from, state) do
    result =
      case Map.get(state.entities, guid) do
        nil -> :error
        entity -> {:ok, entity}
      end

    {:reply, result, state}
  end

  @impl true
  def handle_call({:get_entity_creature_id, guid}, _from, state) do
    result =
      case Map.get(state.entities, guid) do
        nil ->
          :error

        %{type: :creature, creature_id: creature_id} when not is_nil(creature_id) ->
          {:ok, creature_id}

        _ ->
          :error
      end

    {:reply, result, state}
  end

  @impl true
  def handle_call({:update_entity, guid, update_fn}, _from, state) do
    case Map.get(state.entities, guid) do
      nil ->
        {:reply, :error, state}

      entity ->
        updated_entity = update_fn.(entity)
        entities = Map.put(state.entities, guid, updated_entity)

        # Update spatial grid if position changed
        spatial_grid =
          if entity.position != updated_entity.position do
            SpatialGrid.update(state.spatial_grid, guid, updated_entity.position)
          else
            state.spatial_grid
          end

        {:reply, :ok, %{state | entities: entities, spatial_grid: spatial_grid}}
    end
  end

  @impl true
  def handle_call({:update_entity_position, guid, new_position}, _from, state) do
    case Map.get(state.entities, guid) do
      nil ->
        {:reply, :error, state}

      entity ->
        updated_entity = %{entity | position: new_position}
        entities = Map.put(state.entities, guid, updated_entity)
        spatial_grid = SpatialGrid.update(state.spatial_grid, guid, new_position)
        {:reply, :ok, %{state | entities: entities, spatial_grid: spatial_grid}}
    end
  end

  @impl true
  def handle_call({:entities_in_range, position, radius}, _from, state) do
    # Use spatial grid for O(k) lookup instead of O(n) iteration
    guids = SpatialGrid.entities_in_range(state.spatial_grid, position, radius)

    entities =
      guids
      |> Enum.map(&Map.get(state.entities, &1))
      |> Enum.reject(&is_nil/1)

    {:reply, entities, state}
  end

  @impl true
  def handle_call(:list_players, _from, state) do
    players =
      state.players
      |> MapSet.to_list()
      |> Enum.map(&Map.get(state.entities, &1))
      |> Enum.reject(&is_nil/1)

    {:reply, players, state}
  end

  @impl true
  def handle_call(:player_count, _from, state) do
    {:reply, MapSet.size(state.players), state}
  end

  @impl true
  def handle_call(:info, _from, state) do
    info = %{
      zone_id: state.zone_id,
      instance_id: state.instance_id,
      zone_name: Map.get(state.zone_data, :name, "Unknown"),
      player_count: MapSet.size(state.players),
      creature_count: MapSet.size(state.creatures),
      total_entities: map_size(state.entities)
    }

    {:reply, info, state}
  end

  # The global cooldown a queued cast was waiting for ended.
  @impl true
  def handle_info({:spell_queued, guid, channel}, state) do
    now = System.monotonic_time(:millisecond)

    {:noreply,
     update_caster(state, guid, fn caster, unit ->
       Caster.cast_queued(caster, channel, unit, now)
     end)}
  end

  # A threshold spell's window may have expired.
  @impl true
  def handle_info({:spell_threshold, guid, spell4_id}, state) do
    now = System.monotonic_time(:millisecond)

    {:noreply,
     update_caster(state, guid, fn caster -> Caster.threshold_expired(caster, spell4_id, now) end)}
  end

  # A cast's cast time elapsed.
  @impl true
  def handle_info({:spell_execute, guid, cast_id}, state) do
    now = System.monotonic_time(:millisecond)

    {:noreply,
     update_caster(state, guid, fn caster, unit ->
       Caster.execute(caster, cast_id, unit, now, spell_world(state))
     end)}
  end

  # A player's connection died without calling leave/2.
  def handle_info({:DOWN, ref, :process, _pid, _reason}, state) do
    case Enum.find(state.player_info, fn {_guid, info} -> info.monitor == ref end) do
      {guid, _info} ->
        Logger.debug("Player #{guid} connection went down; removing from zone #{state.zone_id}")
        {:noreply, drop_player(state, guid, :disconnect)}

      nil ->
        {:noreply, state}
    end
  end

  def handle_info(_msg, state), do: {:noreply, state}

  # Remove a player and tell the remaining players it's gone.
  defp drop_player(state, guid, reason) do
    case Map.pop(state.player_info, guid) do
      {nil, _} ->
        state

      {info, player_info} ->
        Process.demonitor(info.monitor, [:flush])

        state = %{
          state
          | entities: Map.delete(state.entities, guid),
            spatial_grid: SpatialGrid.remove(state.spatial_grid, guid),
            players: MapSet.delete(state.players, guid),
            player_info: player_info
        }

        if reason != :reenter do
          {:ok, writer} =
            ServerEntityDestroy.write(
              %ServerEntityDestroy{guid: guid, reason: reason},
              PacketWriter.new()
            )

          send_to_players(state, :server_entity_destroy, PacketWriter.to_binary(writer), guid)
        end

        publish_player_count(state)
    end
  end

  # The zone's player count, kept in its ZoneRegistry value so that other
  # processes (the creature AI tick, via InstanceSupervisor.list_zones_with_players)
  # can read it without calling the zone. A call would deadlock while the zone
  # is itself waiting on a call into CreatureManager.
  defp publish_player_count(state) do
    Registry.update_value(
      BezgelorWorld.ZoneRegistry,
      {state.zone_id, state.instance_id},
      fn _ -> MapSet.size(state.players) end
    )

    state
  end

  defp send_to_players(state, opcode, data, exclude_guid) do
    Enum.each(state.player_info, fn {guid, info} ->
      if guid != exclude_guid, do: Connection.send_packet(info.connection, opcode, data)
    end)
  end

  # ServerEntityCreate for a player as other players see it, at its current position.
  defp player_create_packet(entity, character) do
    packet =
      ServerEntityCreate.from_character(character, %{
        position: entity.position,
        rotation: entity.rotation
      })

    {:ok, writer} = ServerEntityCreate.write(packet, PacketWriter.new())
    {:ok, PacketWriter.to_binary(writer)}
  rescue
    error ->
      Logger.warning(
        "Could not build player create packet for #{entity.guid}: #{Exception.message(error)}"
      )

      :error
  end

  # Run a Caster function for a player (given its caster, and optionally its
  # spell unit and player info) and perform the resulting actions.
  defp update_caster(state, guid, fun) do
    with %{caster: caster} = info <- Map.get(state.player_info, guid),
         %Entity{} = entity <- Map.get(state.entities, guid) do
      {caster, actions} =
        case Function.info(fun, :arity) do
          {:arity, 1} -> fun.(caster)
          {:arity, 2} -> fun.(caster, player_unit(entity, info))
          {:arity, 3} -> fun.(caster, player_unit(entity, info), info)
        end

      {vital_actions, actions} = Enum.split_with(actions, &match?({:modify_vital, _, _, _}, &1))
      Enum.each(actions, &perform_spell_action(state, guid, info, &1))
      state = %{state | player_info: Map.put(state.player_info, guid, %{info | caster: caster})}

      Enum.reduce(vital_actions, state, fn {:modify_vital, target, vital, delta}, state ->
        modify_vital(state, target, vital, delta)
      end)
    else
      _ -> state
    end
  end

  defp player_unit(entity, info),
    do: Unit.from_player(entity, info.character, info.properties, info.spells, info.vitals)

  # A VitalModifier on a player: store the new value and tell everyone (the
  # client shows a Warrior's Kinetic Energy from Stat Resource1). Creatures have
  # no class resources.
  defp modify_vital(state, guid, vital, delta) do
    with %{vitals: vitals, properties: properties} = info <- Map.get(state.player_info, guid),
         {:changed, vitals, stat, value} <- Vital.modify(vitals, properties, vital, delta) do
      {:ok, writer} =
        ServerEntityStatUpdateFloat.write(
          %ServerEntityStatUpdateFloat{unit_id: guid, stat: stat, value: value},
          PacketWriter.new()
        )

      send_to_players(
        state,
        :server_entity_stat_update_float,
        PacketWriter.to_binary(writer),
        nil
      )

      put_in(state.player_info[guid], %{info | vitals: vitals})
    else
      _ -> state
    end
  end

  # A player's cast, logged (debug) with whether it started and the cooldown
  # state it met, for diagnosing casts the client thinks should have worked.
  defp traced_cast(caster, request, entity, now) do
    {new_caster, actions} = Caster.cast(caster, request, entity, now)

    spell =
      case request do
        %{spell4_id: id} -> "spell4 #{id}"
        %{spell4_base_id: id} -> "base #{id}"
      end

    gcd_left = max((Caster.global_cooldown_until(caster) || now) - now, 0)

    queued? = request in Map.values(new_caster.queued)

    outcome =
      case for({:to_caster, :server_spell_cast_result, bin} <- actions, do: bin) do
        [] when queued? -> "queued"
        [] -> "started"
        [bin | _] -> "rejected (ServerSpellCastResult #{Base.encode16(bin)})"
      end

    Logger.debug(
      "[Cast] #{entity.guid} #{spell} #{outcome}; global cooldown left #{gcd_left}ms, " <>
        "target #{Map.get(request, :target_id, 0)}"
    )

    {new_caster, actions}
  end

  defp perform_spell_action(_state, _guid, info, {:to_caster, opcode, data}),
    do: Connection.send_packet(info.connection, opcode, data)

  defp perform_spell_action(state, _guid, _info, {:to_all, opcode, data}),
    do: send_to_players(state, opcode, data, nil)

  defp perform_spell_action(_state, guid, _info, {:schedule, delay_ms, cast_id}),
    do: Process.send_after(self(), {:spell_execute, guid, cast_id}, max(delay_ms, 0))

  defp perform_spell_action(_state, guid, _info, {:schedule_queued, delay_ms, channel}),
    do: Process.send_after(self(), {:spell_queued, guid, channel}, max(delay_ms, 0))

  defp perform_spell_action(_state, guid, _info, {:schedule_threshold, delay_ms, spell4_id}),
    do: Process.send_after(self(), {:spell_threshold, guid, spell4_id}, max(delay_ms, 0))

  # CreatureManager owns creature health and tells the creature's viewers.
  defp perform_spell_action(_state, guid, _info, {:damage, target_guid, amount}),
    do: CreatureManager.apply_spell_damage_async(target_guid, guid, amount)

  # What a cast executing in this zone can hit: creatures (from CreatureManager,
  # keyed by this zone's world id) and the zone's players.
  defp spell_world(state) do
    %{
      units_near: fn position, radius ->
        creature_query([], fn ->
          state.zone_id
          |> CreatureManager.get_creatures_in_range(position, radius)
          |> Enum.map(&Unit.from_creature/1)
        end)
      end,
      unit: fn guid ->
        case Map.get(state.player_info, guid) do
          %{character: _} = info ->
            player_unit(Map.fetch!(state.entities, guid), info)

          nil ->
            creature_query(nil, fn ->
              case CreatureManager.get_creature(guid) do
                %{entity: _} = creature -> Unit.from_creature(creature)
                _ -> nil
              end
            end)
        end
      end
    }
  end

  # A CreatureManager read for a cast. If CreatureManager is too busy to answer
  # (loading a large world's spawns, say), the cast hits nothing rather than
  # the timeout taking down the zone and every player in it.
  defp creature_query(default, fun) do
    fun.()
  catch
    :exit, {:timeout, _} = reason ->
      Logger.warning("CreatureManager query for a cast failed: #{inspect(reason)}")
      default
  end

  # Run a PlayerQuests function for a player and send what it produced. Its
  # level (which experience can raise) is kept on the entity too.
  defp update_quests(state, guid, fun) do
    with %{} = info <- Map.get(state.player_info, guid),
         %Entity{} = entity <- Map.get(state.entities, guid) do
      {info, outbound} =
        case Function.info(fun, :arity) do
          {:arity, 1} -> fun.(info)
          {:arity, 2} -> fun.(info, entity)
        end

      level = Map.get(info.character, :level) || entity.level

      state = %{
        state
        | player_info: Map.put(state.player_info, guid, info),
          entities: Map.put(state.entities, guid, %{entity | level: level})
      }

      Enum.each(outbound, fn
        {:player, opcode, data} -> Connection.send_packet(info.connection, opcode, data)
        {:all, opcode, data} -> send_to_players(state, opcode, data, nil)
      end)

      state
    else
      _ -> state
    end
  end

  # Visibility range for quest givers/receivers and interactions (CreatureView).
  @quest_view_range 200.0

  # What quest checks need about a player: the creatures it can see (NexusForever
  # GetVisibleCreature) and the player as a spell unit (Prerequisite.tbl).
  defp quest_ctx(state, entity, info) do
    visible =
      creature_query([], fn ->
        state.zone_id
        |> CreatureManager.get_creatures_in_range(entity.position, @quest_view_range,
          include_dead: true
        )
        |> Enum.map(&creature_id_of/1)
        |> Enum.reject(&is_nil/1)
      end)

    %{visible_creatures: visible, unit: player_unit(entity, info)}
  end

  # The Creature2 id of a creature unit the player can see, or nil.
  defp visible_creature_id(state, entity, unit_id) do
    creature_query(nil, fn ->
      case CreatureManager.get_creature(unit_id) do
        %{entity: %{position: position}} = creature ->
          same_world? = Map.get(creature, :world_id, state.zone_id) == state.zone_id

          if same_world? and distance(position, entity.position) <= @quest_view_range,
            do: creature_id_of(creature)

        _ ->
          nil
      end
    end)
  end

  defp creature_id_of(%{entity: %{creature_id: id}}) when is_integer(id) and id > 0, do: id
  defp creature_id_of(_), do: nil

  defp distance({x1, y1, z1}, {x2, y2, z2}),
    do: :math.sqrt((x1 - x2) * (x1 - x2) + (y1 - y2) * (y1 - y2) + (z1 - z2) * (z1 - z2))

end
