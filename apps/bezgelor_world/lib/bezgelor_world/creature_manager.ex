defmodule BezgelorWorld.CreatureManager do
  @moduledoc """
  Manages creature spawns, AI, and state in the world.

  ## Overview

  The CreatureManager is responsible for:
  - Spawning creatures from templates at defined locations
  - Tracking creature health and AI state
  - Processing AI ticks and combat
  - Handling death and respawning

  ## Creature State

  Each spawned creature has:
  - Entity data (GUID, position, health)
  - AI state (combat, targeting, threat)
  - Template reference (for stats and behavior)
  - Spawn point (for respawning/leashing)

  ## AI Processing

  AI is processed on a tick timer. Each tick:
  - Check for aggro (aggressive creatures)
  - Process combat (attack if in range)
  - Handle evade (return to spawn if leashed)
  """

  use GenServer

  require Logger

  alias BezgelorCore.{AI, CreatureTemplate, Entity, Spline}
  alias BezgelorProtocol.CreatureMovement
  alias BezgelorWorld.{CombatBroadcaster, CreatureDeath, TickScheduler, WorldManager}
  alias BezgelorWorld.Quest.KillCredit
  alias BezgelorData.Store
  alias BezgelorWorld.Zone.Instance, as: ZoneInstance
  alias BezgelorWorld.Zone.InstanceSupervisor

  @type creature_state :: %{
          entity: Entity.t(),
          template: CreatureTemplate.t(),
          ai: AI.t(),
          spawn_position: {float(), float(), float()},
          respawn_timer: reference() | nil
        }

  @type state :: %{
          creatures: %{non_neg_integer() => creature_state()},
          spawn_definitions: [map()]
        }

  # NOTE: Removed @max_creatures_per_tick - the needs_ai_processing? filter
  # already limits to creatures that actually need updates. Batching with
  # Enum.take() was causing most creatures to never get processed.

  # Combat timeout - creatures exit combat after this many ms without activity
  @combat_timeout_ms 30_000

  ## Client API

  @doc "Start the CreatureManager."
  def start_link(opts \\ []) do
    GenServer.start_link(__MODULE__, opts, name: __MODULE__)
  end

  @doc "Spawn a creature from a template at a position in a world."
  @spec spawn_creature(non_neg_integer(), {float(), float(), float()}, non_neg_integer() | nil) ::
          {:ok, non_neg_integer()} | {:error, term()}
  def spawn_creature(template_id, position, world_id \\ nil) do
    GenServer.call(__MODULE__, {:spawn_creature, template_id, position, world_id})
  end

  @doc "Get a creature by GUID."
  @spec get_creature(non_neg_integer()) :: creature_state() | nil
  def get_creature(guid) do
    GenServer.call(__MODULE__, {:get_creature, guid})
  end

  @doc "Get all creatures."
  @spec list_creatures() :: [creature_state()]
  def list_creatures do
    GenServer.call(__MODULE__, :list_creatures)
  end

  @doc """
  Get live creatures in a world within range of a position. With
  `include_dead: true`, corpses too: a dead creature stays visible until it
  respawns (NexusForever keeps dead units on the map), so player views want
  them while spells don't.
  """
  @spec get_creatures_in_range(non_neg_integer(), {float(), float(), float()}, float(), keyword()) ::
          [creature_state()]
  def get_creatures_in_range(world_id, position, range, opts \\ []) do
    GenServer.call(
      __MODULE__,
      {:get_creatures_in_range, world_id, position, range, Keyword.get(opts, :include_dead, false)}
    )
  end

  @doc "Apply damage to a creature from a player."
  @spec damage_creature(non_neg_integer(), non_neg_integer(), non_neg_integer()) ::
          {:ok, :damaged | :killed, map()} | {:error, term()}
  def damage_creature(creature_guid, attacker_guid, damage) do
    GenServer.call(__MODULE__, {:damage_creature, creature_guid, attacker_guid, damage})
  end

  @doc """
  Spell damage (the M4 spell pipeline): take `amount` health from a creature and
  tell its viewers (ServerEntityHealthUpdate, and ServerEntityDeathState when it
  dies). A dead creature stops moving and respawns after its respawn time.
  Doesn't start combat AI (creatures fighting back is M6).
  """
  @spec apply_spell_damage(non_neg_integer(), non_neg_integer(), non_neg_integer()) ::
          {:ok, %{health: non_neg_integer(), killed: boolean()}} | {:error, term()}
  def apply_spell_damage(creature_guid, attacker_guid, amount) do
    GenServer.call(__MODULE__, {:apply_spell_damage, creature_guid, attacker_guid, amount})
  end

  @doc """
  `apply_spell_damage/3` without waiting for the result. Zone instances use this
  so that a busy CreatureManager (loading a large world, say) can't time out
  and take the zone down with it.
  """
  @spec apply_spell_damage_async(non_neg_integer(), non_neg_integer(), non_neg_integer()) :: :ok
  def apply_spell_damage_async(creature_guid, attacker_guid, amount) do
    GenServer.cast(__MODULE__, {:apply_spell_damage, creature_guid, attacker_guid, amount})
  end

  @doc "Set creature's target (for player targeting creature)."
  @spec creature_enter_combat(non_neg_integer(), non_neg_integer()) :: :ok
  def creature_enter_combat(creature_guid, target_guid) do
    GenServer.cast(__MODULE__, {:creature_enter_combat, creature_guid, target_guid})
  end

  @doc "Check if a creature is alive and targetable."
  @spec creature_targetable?(non_neg_integer()) :: boolean()
  def creature_targetable?(guid) do
    GenServer.call(__MODULE__, {:creature_targetable, guid})
  end

  @doc "Get creature count."
  @spec creature_count() :: non_neg_integer()
  def creature_count do
    GenServer.call(__MODULE__, :creature_count)
  end

  @doc """
  Load all creature spawns for a zone from static data.
  Returns the number of creatures spawned.
  """
  @spec load_zone_spawns(non_neg_integer()) :: {:ok, non_neg_integer()} | {:error, term()}
  def load_zone_spawns(world_id) do
    GenServer.call(__MODULE__, {:load_zone_spawns, world_id}, 30_000)
  end

  @doc """
  Load all creature spawns for a zone asynchronously.
  Use this when the caller doesn't need to wait for completion.
  Results are logged by CreatureManager.
  """
  @spec load_zone_spawns_async(non_neg_integer()) :: :ok
  def load_zone_spawns_async(world_id) do
    GenServer.cast(__MODULE__, {:load_zone_spawns_async, world_id})
  end

  @doc """
  Load spawns for a specific area within a zone.
  """
  @spec load_area_spawns(non_neg_integer(), non_neg_integer()) ::
          {:ok, non_neg_integer()} | {:error, term()}
  def load_area_spawns(world_id, area_id) do
    GenServer.call(__MODULE__, {:load_area_spawns, world_id, area_id}, 30_000)
  end

  @doc """
  Clear all spawned creatures. Used for zone reset/shutdown.
  """
  @spec clear_all_creatures() :: :ok
  def clear_all_creatures do
    GenServer.call(__MODULE__, :clear_all_creatures)
  end

  @doc """
  Get spawn definitions loaded for the current zone.
  """
  @spec get_spawn_definitions() :: [map()]
  def get_spawn_definitions do
    GenServer.call(__MODULE__, :get_spawn_definitions)
  end

  ## Server Callbacks

  @impl true
  def init(_opts) do
    # Build spatial index for efficient spline lookups during spawn
    # This is done once at startup rather than per-creature for performance
    spline_index = Store.build_spline_spatial_index()
    Logger.info("Built spline spatial index for #{map_size(spline_index)} worlds")

    state = %{
      creatures: %{},
      spawn_definitions: [],
      # Worlds whose static spawns are loaded. A zone instance asks again
      # when it restarts; loading twice would duplicate every creature.
      loaded_worlds: MapSet.new(),
      spline_index: spline_index
    }

    # Register with TickScheduler to receive tick notifications
    # This ensures all systems (buffs, AI, etc.) tick in sync
    # In tests, TickScheduler may not be running, so we handle that gracefully
    try do
      TickScheduler.register_listener(self())
      Logger.info("CreatureManager started, registered with TickScheduler")
    catch
      :exit, _ ->
        Logger.info("CreatureManager started (TickScheduler not available)")
    end

    {:ok, state}
  end

  @impl true
  def handle_call({:spawn_creature, template_id, position, world_id}, _from, state) do
    case CreatureTemplate.get(template_id) do
      nil ->
        {:reply, {:error, :template_not_found}, state}

      template ->
        guid = WorldManager.generate_guid(:creature)

        entity = %Entity{
          guid: guid,
          type: :creature,
          name: template.name,
          display_info: template.display_info,
          faction: faction_to_int(template.faction),
          level: template.level,
          position: position,
          creature_id: template_id,
          health: template.max_health,
          max_health: template.max_health
        }

        ai = AI.new(position)

        creature_state = %{
          entity: entity,
          template: template,
          ai: ai,
          spawn_position: position,
          respawn_timer: nil,
          world_id: world_id
        }

        creatures = Map.put(state.creatures, guid, creature_state)
        Logger.debug("Spawned creature #{template.name} (#{guid}) at #{inspect(position)}")

        {:reply, {:ok, guid}, %{state | creatures: creatures}}
    end
  end

  @impl true
  def handle_call({:get_creature, guid}, _from, state) do
    now = System.monotonic_time(:millisecond)

    case Map.get(state.creatures, guid) do
      nil -> {:reply, nil, state}
      creature_state -> {:reply, at_current_position(creature_state, now), state}
    end
  end

  @impl true
  def handle_call(:list_creatures, _from, state) do
    {:reply, Map.values(state.creatures), state}
  end

  @impl true
  def handle_call({:get_creatures_in_range, world_id, position, range, include_dead}, _from, state) do
    now = System.monotonic_time(:millisecond)

    creatures =
      for {_guid, creature_state} <- state.creatures,
          Map.get(creature_state, :world_id) == world_id,
          include_dead or not AI.dead?(creature_state.ai),
          creature_state = at_current_position(creature_state, now),
          AI.distance(creature_state.entity.position, position) <= range,
          do: creature_state

    {:reply, creatures, state}
  end

  @impl true
  def handle_call({:damage_creature, creature_guid, attacker_guid, damage}, _from, state) do
    case Map.get(state.creatures, creature_guid) do
      nil ->
        {:reply, {:error, :creature_not_found}, state}

      %{ai: ai} when ai.state == :dead ->
        {:reply, {:error, :creature_dead}, state}

      creature_state ->
        {result, new_creature_state, state} =
          apply_damage_to_creature(creature_state, attacker_guid, damage, state)

        creatures = Map.put(state.creatures, creature_guid, new_creature_state)
        {:reply, result, %{state | creatures: creatures}}
    end
  end

  @impl true
  def handle_call({:apply_spell_damage, guid, attacker_guid, amount}, _from, state) do
    {result, state} = do_apply_spell_damage(state, guid, attacker_guid, amount)
    {:reply, result, state}
  end

  @impl true
  def handle_call({:creature_targetable, guid}, _from, state) do
    result =
      case Map.get(state.creatures, guid) do
        nil -> false
        %{ai: ai} -> AI.targetable?(ai)
      end

    {:reply, result, state}
  end

  @impl true
  def handle_call(:creature_count, _from, state) do
    {:reply, map_size(state.creatures), state}
  end

  @impl true
  def handle_call({:load_zone_spawns, world_id}, _from, state) do
    case world_spawns(state, world_id) do
      :loaded ->
        {:reply, {:ok, 0}, state}

      {:ok, zone_data} ->
        {spawned_count, new_state} =
          spawn_from_definitions(zone_data.creature_spawns, world_id, state)

        Logger.info("Loaded #{spawned_count} creature spawns for world #{world_id}")
        {:reply, {:ok, spawned_count}, mark_loaded(new_state, world_id)}

      :error ->
        Logger.warning("No spawn data found for world #{world_id}")
        {:reply, {:error, :no_spawn_data}, state}
    end
  end

  @impl true
  def handle_call({:load_area_spawns, world_id, area_id}, _from, state) do
    spawns = Store.get_spawns_in_area(world_id, area_id)

    if Enum.empty?(spawns) do
      {:reply, {:error, :no_spawn_data}, state}
    else
      {spawned_count, new_state} = spawn_from_definitions(spawns, world_id, state)
      Logger.info("Loaded #{spawned_count} creature spawns for world #{world_id} area #{area_id}")
      {:reply, {:ok, spawned_count}, new_state}
    end
  end

  @impl true
  def handle_call(:clear_all_creatures, _from, state) do
    # Cancel any pending respawn timers
    for {_guid, %{respawn_timer: timer}} <- state.creatures, timer != nil do
      Process.cancel_timer(timer)
    end

    Logger.info("Cleared #{map_size(state.creatures)} creatures")
    {:reply, :ok, %{state | creatures: %{}, spawn_definitions: [], loaded_worlds: MapSet.new()}}
  end

  @impl true
  def handle_call(:get_spawn_definitions, _from, state) do
    {:reply, state.spawn_definitions, state}
  end

  @impl true
  def handle_cast({:apply_spell_damage, guid, attacker_guid, amount}, state) do
    case do_apply_spell_damage(state, guid, attacker_guid, amount) do
      {{:ok, _}, state} ->
        {:noreply, state}

      {{:error, reason}, state} ->
        Logger.debug("Spell damage to #{guid} not applied: #{inspect(reason)}")
        {:noreply, state}
    end
  end

  @impl true
  def handle_cast({:load_zone_spawns_async, world_id}, state) do
    case world_spawns(state, world_id) do
      :loaded ->
        {:noreply, state}

      {:ok, zone_data} ->
        {spawned_count, new_state} =
          spawn_from_definitions(zone_data.creature_spawns, world_id, state)

        Logger.info("Loaded #{spawned_count} creature spawns for world #{world_id}")
        {:noreply, mark_loaded(new_state, world_id)}

      :error ->
        # Tutorial zones may not have spawn data - don't warn for known empty zones
        Logger.debug("No spawn data found for world #{world_id}")
        {:noreply, state}
    end
  end

  @impl true
  def handle_cast({:creature_enter_combat, creature_guid, target_guid}, state) do
    state =
      case Map.get(state.creatures, creature_guid) do
        nil ->
          state

        %{ai: ai} when ai.state == :dead ->
          state

        creature_state ->
          new_creature_state = enter_combat(creature_state, target_guid)
          %{state | creatures: Map.put(state.creatures, creature_guid, new_creature_state)}
      end

    {:noreply, state}
  end

  @impl true
  def handle_info({:tick, _tick_number}, state) do
    # Process AI for all creatures on the shared tick
    # This keeps creature AI in sync with buffs and other periodic effects
    state = process_ai_tick(state)
    {:noreply, state}
  end

  @impl true
  def handle_info({:respawn_creature, guid}, state) do
    state =
      case Map.get(state.creatures, guid) do
        nil ->
          state

        creature_state ->
          # Respawn the creature
          new_entity = %{
            creature_state.entity
            | health: creature_state.entity.max_health || creature_state.template.max_health,
              position: creature_state.spawn_position
          }

          new_ai = AI.respawn(creature_state.ai)

          new_creature_state = %{
            creature_state
            | entity: new_entity,
              ai: new_ai,
              respawn_timer: nil
          }

          # Back to life at its spawn point for anyone who saw it die
          # (NexusForever DeathState = null). Corpses and despawning are M5.
          broadcast_entity_commands(guid, CreatureMovement.stop_commands(new_entity.position))
          broadcast_to_viewers(guid, death_state(guid, false, new_entity.health))
          broadcast_to_viewers(guid, health_update(guid, new_entity.health))

          Logger.debug("Respawned creature #{new_entity.name} (#{guid})")
          %{state | creatures: Map.put(state.creatures, guid, new_creature_state)}
      end

    {:noreply, state}
  end

  ## Private Functions

  defp do_apply_spell_damage(state, guid, attacker_guid, amount) do
    case Map.get(state.creatures, guid) do
      nil ->
        {{:error, :creature_not_found}, state}

      %{ai: %{state: :dead}} ->
        {{:error, :creature_dead}, state}

      creature_state ->
        entity = creature_state.entity
        health = max((entity.health || 0) - amount, 0)
        creature_state = %{creature_state | entity: %{entity | health: health}}
        broadcast_to_viewers(guid, health_update(guid, health))

        creature_state = if health == 0, do: kill(creature_state), else: creature_state

        # Quest kill credit (the single hook; see BezgelorWorld.Quest.KillCredit).
        if health == 0,
          do: KillCredit.creature_killed(attacker_guid, entity.creature_id, creature_state[:world_id])

        {{:ok, %{health: health, killed: health == 0}},
         %{state | creatures: Map.put(state.creatures, guid, creature_state)}}
    end
  end

  # A moving creature's entity.position is where its current leg ends (the client
  # animates the leg from one command); spells and other readers want where it
  # is now.
  defp at_current_position(creature_state, now) do
    case AI.current_position(creature_state.ai, now) do
      nil -> creature_state
      position -> put_in(creature_state.entity.position, position)
    end
  end

  defp world_spawns(state, world_id) do
    if MapSet.member?(state.loaded_worlds, world_id),
      do: :loaded,
      else: Store.get_creature_spawns(world_id)
  end

  defp mark_loaded(state, world_id),
    do: %{state | loaded_worlds: MapSet.put(state.loaded_worlds, world_id)}

  defp apply_damage_to_creature(creature_state, attacker_guid, damage, state) do
    ai = AI.add_threat(creature_state.ai, attacker_guid, damage)

    # Enter combat if not already
    creature_state =
      if AI.in_combat?(ai),
        do: %{creature_state | ai: ai},
        else: enter_combat(%{creature_state | ai: ai}, attacker_guid)

    ai = creature_state.ai
    entity = Entity.apply_damage(creature_state.entity, damage)

    if Entity.dead?(entity) do
      # Creature died
      handle_creature_death(creature_state, entity, attacker_guid, state)
    else
      # Still alive
      new_creature_state = %{creature_state | entity: entity, ai: ai}

      result_info = %{
        remaining_health: entity.health,
        max_health: entity.max_health
      }

      {{:ok, :damaged, result_info}, new_creature_state, state}
    end
  end

  defp handle_creature_death(creature_state, entity, killer_guid, state) do
    # Get killer level for loot scaling
    killer_level = get_killer_level(killer_guid, creature_state.template.level)

    # Delegate to shared death handling logic
    {result, new_creature_state} =
      CreatureDeath.handle_death(creature_state, entity, killer_guid, killer_level)

    {result, new_creature_state, state}
  end

  # Get the level of the killer for loot scaling
  # If the killer is a player, try to get their level from ZoneInstance
  # Falls back to default_level if not found
  defp get_killer_level(killer_guid, default_level) do
    # Check if killer is a player (type bits = 1 in bits 60-63)
    if CreatureDeath.is_player_guid?(killer_guid) do
      # Try to get player entity from zone instance
      case ZoneInstance.get_entity({1, 1}, killer_guid) do
        {:ok, player_entity} ->
          player_entity.level

        _ ->
          default_level
      end
    else
      default_level
    end
  end

  defp process_ai_tick(state) do
    now = System.monotonic_time(:millisecond)

    # Get zones with active players - only process creatures in these zones
    # This is a major optimization: we skip all AI for zones without players
    active_zones = InstanceSupervisor.list_zones_with_players()

    # Filter to only creatures in active zones (or in combat regardless of zone)
    # Then apply the existing needs_ai_processing? filter
    creatures_needing_update =
      state.creatures
      |> Enum.filter(fn {_guid, creature_state} ->
        in_active_zone_or_combat?(creature_state, active_zones)
      end)
      |> Enum.filter(fn {_guid, creature_state} ->
        needs_ai_processing?(creature_state, now)
      end)

    # Process the filtered creatures
    creatures =
      Enum.reduce(creatures_needing_update, state.creatures, fn {guid, creature_state},
                                                                creatures ->
        case process_creature_ai(creature_state, now) do
          {:no_change, _} ->
            creatures

          {:updated, new_creature_state} ->
            Map.put(creatures, guid, new_creature_state)
        end
      end)

    %{state | creatures: creatures}
  end

  # Check if creature is in an active zone (has players) or is in combat
  # Creatures in combat continue processing even if players leave the zone
  defp in_active_zone_or_combat?(creature_state, active_zones) do
    world_id = Map.get(creature_state, :world_id)
    ai = creature_state.ai

    # Always process creatures in combat or evading
    # Process creatures in zones with players
    ai.state == :combat or ai.state == :evade or
      MapSet.member?(active_zones, world_id)
  end

  # Determine if a creature needs AI processing this tick
  defp needs_ai_processing?(%{ai: ai}, now) do
    # Process if:
    # - In combat (needs to attack/check threat)
    # - Evading (needs to return to spawn)
    # - Has targets in threat table (should be in combat)
    # - Idle with patrol enabled (always needs processing to start patrol)
    # - Idle and can wander (for ambient movement)
    # - Currently wandering (need to check completion)
    # - Currently patrolling (need to check segment completion)
    ai.state == :combat or
      ai.state == :evade or
      ai.state == :wandering or
      ai.state == :patrol or
      map_size(ai.threat_table) > 0 or
      (ai.state == :idle and ai.patrol_enabled) or
      (ai.state == :idle and AI.can_wander?(ai, now))
  end

  defp process_creature_ai(%{ai: ai, template: template, entity: entity} = creature_state, now) do
    # Check for combat timeout - exit combat if no activity for too long
    ai =
      if ai.state == :combat and ai.combat_start_time do
        combat_duration = now - ai.combat_start_time

        if combat_duration > @combat_timeout_ms and map_size(ai.threat_table) == 0 do
          AI.exit_combat(ai)
        else
          ai
        end
      else
        ai
      end

    context = %{
      attack_speed: template.attack_speed,
      position: entity.position
    }

    case AI.tick(ai, context) do
      :none ->
        # Check for evade completion
        if ai.state == :evade do
          distance = AI.distance(entity.position, ai.spawn_position)

          if distance < 1.0 do
            # Reached spawn, complete evade and restore health
            new_ai = AI.complete_evade(ai)

            new_entity = %{
              entity
              | health: template.max_health,
                position: ai.spawn_position
            }

            {:updated, %{creature_state | ai: new_ai, entity: new_entity}}
          else
            {:no_change, creature_state}
          end
        else
          {:no_change, creature_state}
        end

      {:attack, target_guid} ->
        # Record attack time
        new_ai = AI.record_attack(ai)

        # Apply damage to target (if player)
        apply_creature_attack(entity, template, target_guid)

        {:updated, %{creature_state | ai: new_ai}}

      {:move_to, _position} ->
        # Movement would be handled here
        {:no_change, creature_state}

      {:start_wander, new_ai} ->
        # Creature is starting to wander - broadcast movement to players in zone
        world_id = Map.get(creature_state, :world_id)

        broadcast_creature_movement(
          entity.guid,
          new_ai.movement_path,
          new_ai.wander_speed,
          world_id
        )

        # Update entity position to path end (client will animate the movement)
        end_position = List.last(new_ai.movement_path) || entity.position

        new_entity = %{entity | position: end_position}
        {:updated, %{creature_state | ai: new_ai, entity: new_entity}}

      {:wander_complete, new_ai} ->
        # Wandering finished, creature is now idle
        {:updated, %{creature_state | ai: new_ai}}

      {:start_patrol, new_ai} ->
        # Creature is starting a patrol segment - broadcast movement to players in zone
        world_id = Map.get(creature_state, :world_id)

        broadcast_creature_movement(
          entity.guid,
          new_ai.movement_path,
          new_ai.patrol_speed,
          world_id
        )

        # Update entity position to path end (client will animate the movement)
        end_position = List.last(new_ai.movement_path) || entity.position

        new_entity = %{entity | position: end_position}
        {:updated, %{creature_state | ai: new_ai, entity: new_entity}}

      {:patrol_segment_complete, new_ai} ->
        # Patrol segment finished, creature may be pausing or continuing
        {:updated, %{creature_state | ai: new_ai}}

      {:start_spline_patrol, new_ai, position} ->
        # One command; the client follows the whole spline from here on.
        {_elapsed, t} = AI.spline_progress(new_ai, System.monotonic_time(:millisecond))

        broadcast_entity_commands(
          entity.guid,
          CreatureMovement.spline_commands(new_ai.patrol_spline, t)
        )

        {:updated, %{creature_state | ai: new_ai, entity: %{entity | position: position}}}

      {:spline_patrol_moved, new_ai, position} ->
        {:updated, %{creature_state | ai: new_ai, entity: %{entity | position: position}}}

      {:spline_patrol_complete, new_ai, position} ->
        {:updated, %{creature_state | ai: new_ai, entity: %{entity | position: position}}}
    end
  end

  # Entering combat while following a client spline: the client would keep the
  # creature walking its patrol, so stop it where the server thinks it is. The AI
  # remembers the spot and resumes the spline from there once it is idle again.
  defp enter_combat(creature_state, target_guid) do
    now = System.monotonic_time(:millisecond)
    stop_at = AI.spline_position(creature_state.ai, now)
    ai = AI.enter_combat(creature_state.ai, target_guid)

    case stop_at do
      nil ->
        %{creature_state | ai: ai}

      position ->
        broadcast_entity_commands(
          creature_state.entity.guid,
          CreatureMovement.stop_commands(position)
        )

        %{creature_state | ai: ai, entity: %{creature_state.entity | position: position}}
    end
  end

  defp faction_to_int(:hostile), do: 0
  defp faction_to_int(:neutral), do: 1
  defp faction_to_int(:friendly), do: 2
  defp faction_to_int(_), do: 0

  # Spawn creatures from static data definitions
  defp spawn_from_definitions(spawn_defs, world_id, state) do
    # Store definitions for reference
    state = %{state | spawn_definitions: state.spawn_definitions ++ spawn_defs}

    # Extract spline index for efficient lookups
    spline_index = state.spline_index

    # Spawn each creature
    {spawned_count, creatures} =
      Enum.reduce(spawn_defs, {0, state.creatures}, fn spawn_def, {count, creatures} ->
        case spawn_creature_from_def(spawn_def, world_id, spline_index) do
          {:ok, guid, creature_state} ->
            {count + 1, Map.put(creatures, guid, creature_state)}

          {:error, reason} ->
            Logger.warning(
              "Failed to spawn creature #{spawn_def.creature_id} at #{inspect(spawn_def.position)}: #{inspect(reason)}"
            )

            {count, creatures}
        end
      end)

    {spawned_count, %{state | creatures: creatures}}
  end

  # Spawn a single creature from a spawn definition
  defp spawn_creature_from_def(spawn_def, world_id, spline_index) do
    creature_id = spawn_def.creature_id
    [x, y, z] = spawn_def.position
    position = {x, y, z}

    case get_creature_template(creature_id, spawn_def) do
      {:error, reason} ->
        {:error, reason}

      {:ok, template, display_info, outfit_info} ->
        guid = WorldManager.generate_guid(:creature)

        # The level the client is told (the spawn's captured Level stat, else
        # the template's) and the max health it derives from it.
        level = spawn_level(spawn_def, template.level)
        max_health = BezgelorWorld.CreatureProperties.max_health(creature_id, level)
        max_health = if max_health > 0, do: max_health, else: template.max_health

        entity = %Entity{
          guid: guid,
          type: :creature,
          name: template.name,
          display_info: display_info,
          outfit_info: outfit_info,
          faction: spawn_def[:faction1] || faction_to_int(template.faction),
          level: level,
          position: position,
          creature_id: creature_id,
          health: max_health,
          max_health: max_health
        }

        # Build AI options, including patrol path if specified
        # Pass world_id, position, and spline_index for efficient automatic spline matching
        ai_opts =
          if static_entity?(spawn_def),
            do: [wander_enabled: false],
            else: build_ai_options(spawn_def, world_id, position, spline_index)

        ai = AI.new(position, ai_opts)

        # Don't start movement on spawn - wait for players to enter zone
        # Movement will be triggered by AI tick once zone has players
        # This keeps server/client timing in sync

        creature_state = %{
          entity: entity,
          template: template,
          ai: ai,
          spawn_position: position,
          respawn_timer: nil,
          spawn_def: Map.put(spawn_def, :vendor, vendor?(creature_id)),
          world_id: world_id
        }

        {:ok, guid, creature_state}
    end
  end

  # NexusForever entity_stats Level (stat 10), as sent in ServerEntityCreate.
  defp spawn_level(spawn_def, default) do
    Enum.find_value(spawn_def[:stat_overrides] || [], default, fn
      %{stat_id: 10, value: level} when level > 0 -> trunc(level)
      _ -> nil
    end)
  end

  # World objects spawned through the creature pipeline (NexusForever entity types
  # Simple 10, AiTurret 13, SimpleCollidable 32: arrows, pads, barriers, holograms)
  # never wander or auto-patrol; only NonPlayer (0) units move.
  defp static_entity?(spawn_def), do: (spawn_def[:entity_type] || 0) != 0

  # Vendors are created with HasInteractionPrereq, which is what makes the client
  # show them as vendors (and give them a nameplate).
  defp vendor?(creature_id) do
    match?({:ok, _}, Store.get_vendor_by_creature(creature_id))
  rescue
    ArgumentError -> false
  end

  # Build AI options from spawn definition
  # Supports:
  #   - patrol_waypoints: [...] - pre-enriched patrol waypoints from entity_spline matching
  #   - patrol_path: "path_name" - named patrol path from patrol_paths.json
  #   - patrol_path_id: 123 - NexusForever entity_spline (Spline2 id + mode + speed)
  #   - spline_id: 123 - numeric spline ID from client Spline2.tbl data
  #   - auto_spline: true - opt-in: guess the nearest spline within 15 units
  #   - wander: true - opt-in random wandering
  # With none of these the creature stands still, like NexusForever spawns
  # without an entity_spline.
  defp build_ai_options(spawn_def, world_id, position, spline_index) do
    patrol_opts(spawn_def, world_id, position, spline_index) ++
      [wander_enabled: Map.get(spawn_def, :wander, false)]
  end

  defp patrol_opts(spawn_def, world_id, position, spline_index) do
    # Check for pre-enriched patrol data first (from entity_spline matching during load)
    waypoints = Map.get(spawn_def, :patrol_waypoints)

    cond do
      # Pre-enriched patrol waypoints from entity_spline matching
      is_list(waypoints) and length(waypoints) > 1 ->
        [
          patrol_waypoints: waypoints,
          patrol_speed: Map.get(spawn_def, :patrol_speed, 3.0),
          patrol_mode: Map.get(spawn_def, :patrol_mode, :cyclic)
        ]

      # NexusForever entity_spline: the client follows the Spline2 table spline
      # itself (SetPositionSpline with the spline id, mode and speed).
      spline_id = Map.get(spawn_def, :patrol_path_id) ->
        table_spline_opts(spawn_def, spline_id, position)

      # Check for explicit spline_id (numeric client spline)
      spline_id = Map.get(spawn_def, :spline_id) ->
        case BezgelorData.Store.get_spline_as_patrol(spline_id) do
          {:ok, patrol_data} ->
            [
              patrol_waypoints: patrol_data.waypoints,
              patrol_speed: Map.get(spawn_def, :spline_speed, patrol_data.speed),
              patrol_mode: Map.get(spawn_def, :spline_mode, patrol_data.mode)
            ]

          :error ->
            Logger.warning("Spline #{spline_id} not found for creature spawn")
            []
        end

      # Check for named patrol_path
      path_name = Map.get(spawn_def, :patrol_path) ->
        case BezgelorData.Store.get_patrol_path(path_name) do
          {:ok, patrol_data} ->
            [
              patrol_waypoints: patrol_data.waypoints,
              patrol_speed: patrol_data.speed,
              patrol_mode: patrol_data.mode
            ]

          :error ->
            Logger.warning("Patrol path '#{path_name}' not found for creature spawn")
            []
        end

      # Opt-in guess: nearest spline within threshold
      Map.get(spawn_def, :auto_spline, false) ->
        find_auto_spline(spline_index, world_id, position)

      true ->
        []
    end
  end

  # entity_spline Mode is the client's spline mode (0-10, all implemented by the
  # client; 8, the most common, is an out-and-back patrol pausing once at each
  # end). Speed -1 means the client times the spline from the nodes' frameTime.
  # The creature starts at the point of its first pass nearest its spawn
  # position (NexusForever captured spawns part-way along their patrols).
  defp table_spline_opts(spawn_def, spline_id, position) do
    mode = Map.get(spawn_def, :patrol_mode) || 0
    speed = Map.get(spawn_def, :patrol_speed) || -1.0

    with {:ok, spline} <- Store.get_spline(spline_id),
         nodes =
           Enum.map(spline.nodes, fn node ->
             %{
               position: {node.position0, node.position1, node.position2},
               delay: node.delay || 0.0,
               frame_time: node.frame_time || 0.0
             }
           end),
         {:ok, patrol_spline} <-
           Spline.new(spline_id, nodes, spline.spline_type || 1, mode, speed) do
      [
        patrol_spline: patrol_spline,
        patrol_spline_elapsed: Spline.elapsed_nearest(patrol_spline, position)
      ]
    else
      :error ->
        Logger.warning("Spline #{spline_id} not found for creature spawn")
        []

      {:error, reason} ->
        Logger.warning("Spline #{spline_id} unusable for creature spawn: #{inspect(reason)}")
        []
    end
  end

  # Find the nearest spline to the spawn position for automatic patrol assignment
  # Uses pre-built spatial index for efficient O(n) lookup instead of O(n*m)
  defp find_auto_spline(spline_index, world_id, position) do
    # 15-unit threshold balances coverage (~11.6% of spawns) with accuracy
    # Tighter than 50 units (which catches incidental proximity)
    case Store.find_nearest_spline_indexed(spline_index, world_id, position, max_distance: 15.0) do
      {:ok, spline_id, distance} ->
        case Store.get_spline_as_patrol(spline_id) do
          {:ok, patrol_data} ->
            Logger.debug(
              "Auto-assigned spline #{spline_id} (#{length(patrol_data.waypoints)} waypoints) to creature at #{inspect(position)} (distance: #{Float.round(distance, 1)})"
            )

            [
              patrol_waypoints: patrol_data.waypoints,
              patrol_speed: patrol_data.speed,
              patrol_mode: patrol_data.mode
            ]

          :error ->
            Logger.warning("Spline #{spline_id} found but get_spline_as_patrol failed")
            []
        end

      :none ->
        []
    end
  end

  # Get creature template - first try hardcoded test templates, then BezgelorData
  # Returns {:ok, template, display_info, outfit_info} or {:error, reason}
  defp get_creature_template(creature_id, spawn_def) do
    case CreatureTemplate.get(creature_id) do
      nil ->
        # Fall back to BezgelorData
        case BezgelorData.get_creature(creature_id) do
          {:ok, creature_data} ->
            build_template_from_data(creature_id, creature_data, spawn_def)

          :error ->
            {:error, :template_not_found}
        end

      template ->
        # Use display_info from spawn if provided, otherwise from template
        display_info =
          if spawn_def[:display_info] && spawn_def.display_info > 0 do
            spawn_def.display_info
          else
            template.display_info
          end

        # Get outfit_info from spawn if provided (hardcoded templates don't have outfit_info)
        outfit_info = spawn_def[:outfit_info] || 0

        {:ok, template, display_info, outfit_info}
    end
  end

  # Build a CreatureTemplate-compatible struct from BezgelorData creature
  defp build_template_from_data(creature_id, creature_data, spawn_def) do
    # Get creature name from text data
    name = get_creature_name(creature_data)

    # Calculate stats based on tier/difficulty (simplified)
    tier_id = Map.get(creature_data, :tier_id, 1)
    difficulty_id = Map.get(creature_data, :difficulty_id, 1)

    # Base level from zone or default (levels scale with tier)
    level = tier_to_level(tier_id)

    # Health scales with tier and difficulty
    max_health = calculate_max_health(tier_id, difficulty_id, level)

    # Damage scales with level
    {damage_min, damage_max} = calculate_damage(level, difficulty_id)

    # Determine AI type from archetype
    ai_type = archetype_to_ai_type(Map.get(creature_data, :archetype_id, 0))

    # Build the template struct
    template = %CreatureTemplate{
      id: creature_id,
      name: name,
      level: level,
      max_health: max_health,
      faction: :hostile,
      display_info: Map.get(creature_data, :display_group_id, 0),
      ai_type: ai_type,
      aggro_range: if(ai_type == :aggressive, do: 15.0, else: 0.0),
      leash_range: 40.0,
      respawn_time: 60_000,
      xp_reward: level * 10,
      loot_table_id: nil,
      damage_min: damage_min,
      damage_max: damage_max,
      attack_speed: 2000
    }

    # Use display_info from spawn if provided, otherwise from creature data
    display_info =
      if spawn_def[:display_info] && spawn_def.display_info > 0 do
        spawn_def.display_info
      else
        template.display_info
      end

    # Get outfit_info from spawn if provided, otherwise from creature data
    # outfit_group_id controls the creature's clothing/appearance
    outfit_info =
      if spawn_def[:outfit_info] && spawn_def.outfit_info > 0 do
        spawn_def.outfit_info
      else
        Map.get(creature_data, :outfit_group_id, 0)
      end

    {:ok, template, display_info, outfit_info}
  end

  defp get_creature_name(creature_data) do
    name_text_id = Map.get(creature_data, :name_text_id, 0)

    case BezgelorData.get_text(name_text_id) do
      {:ok, text} -> text
      :error -> "Creature #{Map.get(creature_data, :id, 0)}"
    end
  end

  # Convert tier to approximate level (simplified)
  defp tier_to_level(tier_id) do
    case tier_id do
      1 -> Enum.random(1..10)
      2 -> Enum.random(10..20)
      3 -> Enum.random(20..35)
      4 -> Enum.random(35..50)
      _ -> Enum.random(1..50)
    end
  end

  # Calculate max health based on tier, difficulty, and level
  defp calculate_max_health(tier_id, difficulty_id, level) do
    base_health = 50 + level * 20

    tier_mult =
      case tier_id do
        1 -> 1.0
        2 -> 1.5
        3 -> 2.0
        4 -> 3.0
        _ -> 1.0
      end

    difficulty_mult =
      case difficulty_id do
        1 -> 1.0
        2 -> 2.0
        3 -> 5.0
        4 -> 10.0
        _ -> 1.0
      end

    round(base_health * tier_mult * difficulty_mult)
  end

  # Calculate damage range based on level and difficulty
  defp calculate_damage(level, difficulty_id) do
    base_min = 5 + level
    base_max = 10 + level * 2

    mult =
      case difficulty_id do
        1 -> 1.0
        2 -> 1.5
        3 -> 2.0
        4 -> 3.0
        _ -> 1.0
      end

    {round(base_min * mult), round(base_max * mult)}
  end

  # Convert archetype to AI type (simplified)
  defp archetype_to_ai_type(archetype_id) do
    # Archetype IDs vary - assume most are aggressive
    # 29 = hostile, 30 = neutral/passive, etc.
    case archetype_id do
      30 -> :passive
      31 -> :defensive
      _ -> :aggressive
    end
  end

  # Apply creature attack damage to a target
  defp apply_creature_attack(creature_entity, template, target_guid) do
    # Only attack players for now
    if CreatureDeath.is_player_guid?(target_guid) do
      # Roll base damage from template
      base_damage = CreatureTemplate.roll_damage(template)

      # Get target's defensive stats and apply mitigation
      final_damage = apply_damage_mitigation(target_guid, base_damage)

      # Try to apply damage to player in zone instance
      # For simplicity, assume zone 1 instance 1 (would need player tracking in real impl)
      # Use try/catch to handle zone instance not existing (e.g., during tests)
      try do
        case ZoneInstance.update_entity({1, 1}, target_guid, fn player_entity ->
               Entity.apply_damage(player_entity, final_damage)
             end) do
          :ok ->
            # Send damage effect to player
            send_creature_attack_effect(creature_entity.guid, target_guid, final_damage)

            # Check if player died
            case ZoneInstance.get_entity({1, 1}, target_guid) do
              {:ok, player_entity} when player_entity.health == 0 ->
                handle_player_death(player_entity, creature_entity.guid)

              _ ->
                :ok
            end

            Logger.debug(
              "Creature #{creature_entity.name} dealt #{final_damage} damage (base: #{base_damage}) to player #{target_guid}"
            )

          :error ->
            Logger.debug("Failed to apply damage to player #{target_guid} (not in zone)")
        end
      catch
        :exit, _ ->
          Logger.debug("Zone instance not available for creature attack")
      end
    end

    :ok
  end

  # Apply damage mitigation based on player's defensive stats
  defp apply_damage_mitigation(player_guid, base_damage) do
    alias BezgelorCore.CharacterStats

    target_stats = get_target_defensive_stats(player_guid)
    armor = Map.get(target_stats, :armor, 0.0)

    # Armor reduces damage (capped at 75% mitigation)
    mitigation = min(armor, 0.75)
    final_damage = round(base_damage * (1 - mitigation))
    # Always deal at least 1 damage
    max(final_damage, 1)
  end

  # Get defensive stats for a player target
  defp get_target_defensive_stats(player_guid) do
    alias BezgelorCore.CharacterStats

    # Try to get session data for the player
    case WorldManager.get_session_by_entity_guid(player_guid) do
      nil ->
        %{armor: 0.0}

      session ->
        character = session[:character]

        if character do
          CharacterStats.compute_combat_stats(%{
            level: character.level || 1,
            class: character.class || 1,
            race: character.race || 0
          })
        else
          %{armor: 0.0}
        end
    end
  end

  defp send_creature_attack_effect(creature_guid, player_guid, damage) do
    # Send damage effect packet to player
    effect = %{type: :damage, amount: damage, is_crit: false}

    # Use CombatBroadcaster to send spell effect
    # Creature attacks use spell_id 0 (auto-attack)
    CombatBroadcaster.send_spell_effect(creature_guid, player_guid, 0, effect, [player_guid])
  end

  defp handle_player_death(player_entity, killer_guid) do
    Logger.info(
      "Player #{player_entity.name} (#{player_entity.guid}) killed by creature #{killer_guid}"
    )

    # Broadcast death to the player
    CombatBroadcaster.broadcast_entity_death(player_entity.guid, killer_guid, [player_entity.guid])

    :ok
  end

  # Broadcast creature movement to players in the same zone
  defp broadcast_creature_movement(creature_guid, path, speed, world_id) when length(path) > 1 do
    viewers =
      broadcast_entity_commands(creature_guid, CreatureMovement.path_commands(path, speed))

    Logger.debug(
      "Movement for creature #{creature_guid} (world #{world_id}) to #{viewers} viewers, path length: #{length(path)}"
    )
  end

  defp broadcast_creature_movement(_creature_guid, _path, _speed, _world_id), do: :ok

  # Send entity commands for a creature to the players who can see it. Only
  # players who were sent this creature know its unit id; anyone else would
  # report "Unhandled network message" (see BezgelorWorld.CreatureViewers).
  # A creature killed by spell damage: dead AI (no more patrol or wandering),
  # stopped where it is, ServerEntityDeathState to its viewers, respawn timer.
  defp kill(creature_state) do
    guid = creature_state.entity.guid
    now = System.monotonic_time(:millisecond)

    creature_state =
      case AI.current_position(creature_state.ai, now) do
        nil ->
          creature_state

        position ->
          broadcast_entity_commands(guid, CreatureMovement.stop_commands(position))
          %{creature_state | entity: %{creature_state.entity | position: position}}
      end

    broadcast_to_viewers(guid, death_state(guid, true, 0))

    spawn_def = Map.get(creature_state, :spawn_def) || %{}
    respawn_ms = spawn_def[:respawn_time_ms] || creature_state.template.respawn_time

    timer =
      if is_integer(respawn_ms) and respawn_ms > 0,
        do: Process.send_after(self(), {:respawn_creature, guid}, respawn_ms)

    %{creature_state | ai: AI.set_dead(creature_state.ai), respawn_timer: timer}
  end

  defp health_update(guid, health) do
    {:server_entity_health_update,
     encode_packet(%BezgelorProtocol.Packets.World.ServerEntityHealthUpdate{
       unit_id: guid,
       health: health
     })}
  end

  defp death_state(guid, dead, rez_health) do
    {:server_entity_death_state,
     encode_packet(%BezgelorProtocol.Packets.World.ServerEntityDeathState{
       unit_id: guid,
       dead: dead,
       rez_health: rez_health
     })}
  end

  defp encode_packet(%module{} = packet) do
    {:ok, writer} = module.write(packet, BezgelorProtocol.PacketWriter.new())
    BezgelorProtocol.PacketWriter.to_binary(writer)
  end

  defp broadcast_to_viewers(creature_guid, {opcode, data}) do
    creature_guid
    |> BezgelorWorld.CreatureViewers.viewers()
    |> Enum.each(&BezgelorProtocol.Connection.send_packet(&1, opcode, data))
  end

  defp broadcast_entity_commands(creature_guid, commands) do
    viewers = BezgelorWorld.CreatureViewers.viewers(creature_guid)

    if viewers != [] do
      packet_data = CreatureMovement.encode(creature_guid, commands)

      Enum.each(viewers, fn pid ->
        BezgelorProtocol.Connection.send_packet(pid, :server_entity_command, packet_data)
      end)
    end

    length(viewers)
  end
end
