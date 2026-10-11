defmodule BezgelorWorld.EventDispatcher do
  @moduledoc """
  Unified event dispatcher for routing game events to quest and path mission systems.

  Currently a no-op kept for its callers (trigger volumes): quests and path
  missions moved into the player's zone instance (`BezgelorWorld.Zone.PlayerQuests`,
  `BezgelorWorld.Zone.PlayerPaths`). The rest of this description is historical.

  ## Overview

  This module centralizes game event processing, ensuring both quest objectives
  and path missions receive relevant events without duplicate code in handlers.

  ## Event Types

  | Category | Events | Quest Types | Path Types |
  |----------|--------|-------------|------------|
  | Combat | :kill, :kill_type | 2 (Kill), 39 (KillType) | Assassination, SWAT, Biology |
  | Loot | :loot, :loot_type | 3 (Collect), 22 (CollectType) | Cache, Specimen, Scavenger |
  | Interaction | :interact, :activate | 0 (Talk), 5 (Interact) | Infrastructure, Civil Service, Operations |
  | Location | :reach_location, :enter_area, :discover_area | 4 (Location), 18 (Zone) | Vista, Tracking, Cartography |
  | Scanning | :scan, :analyze | 40 (Scan) | Scan, Biology, Archaeology |
  | Communication | :talk_to, :communicate | 0 (Talk), 6 (TalkToType) | - |
  | Exploration | :discover, :datacube | 17 (Explore) | Datacube, Cache |
  | Construction | :build, :repair, :depot_placed | - | Infrastructure, Project, Depot |
  | Special | :holdout_wave, :escort_complete, :npc_saved | - | Holdout, Rescue |

  ## Usage

      # In Connection process
      def handle_info({:game_event, event_type, event_data}, state) do
        {updated_session, packets} = EventDispatcher.dispatch(
          state.session_data,
          event_type,
          event_data
        )
        # Send packets and update state
        send_packets(packets, state)
        {:noreply, %{state | session_data: updated_session}}
      end

      # In combat handler after kill
      EventDispatcher.dispatch(session_data, :kill, %{
        creature_id: creature_id,
        creature_type: creature_type,
        zone_id: zone_id
      })
  """

  @type event_type :: atom()
  @type event_data :: map()
  @type session_data :: map()
  @type packet :: {atom(), struct()}

  # ============================================================================
  # Public API
  # ============================================================================

  @doc """
  Dispatch a game event to all relevant subsystems.

  Returns `{updated_session_data, all_packets}`.
  """
  @spec dispatch(session_data(), event_type(), event_data()) :: {session_data(), [packet()]}
  def dispatch(session_data, _event_type, _event_data) do
    # Quests and path missions are no longer driven from here: both live in the
    # player's zone instance (BezgelorWorld.Zone.PlayerQuests, a NexusForever
    # QuestManager port, and BezgelorWorld.Zone.PlayerPaths) and are updated by
    # kills and interactions there.
    {session_data, []}
  end

  @doc """
  Dispatch a kill event with creature metadata.

  This is the most common event type and has a dedicated helper.
  """
  @spec dispatch_kill(session_data(), integer(), integer(), integer()) :: {session_data(), [packet()]}
  def dispatch_kill(session_data, creature_id, creature_type, zone_id) do
    dispatch(session_data, :kill, %{
      creature_id: creature_id,
      creature_type: creature_type,
      zone_id: zone_id
    })
  end

  @doc """
  Dispatch a loot event when a player receives an item.
  """
  @spec dispatch_loot(session_data(), integer(), integer()) :: {session_data(), [packet()]}
  def dispatch_loot(session_data, item_id, quantity \\ 1) do
    dispatch(session_data, :loot, %{
      item_id: item_id,
      quantity: quantity
    })
  end

  @doc """
  Dispatch an interaction event when a player interacts with an object or NPC.
  """
  @spec dispatch_interact(session_data(), integer(), integer()) :: {session_data(), [packet()]}
  def dispatch_interact(session_data, target_id, target_type) do
    dispatch(session_data, :interact, %{
      object_id: target_id,
      target_type: target_type
    })
  end

  @doc """
  Dispatch a location reached event (for exploration objectives).
  """
  @spec dispatch_reach_location(session_data(), integer(), integer(), integer()) :: {session_data(), [packet()]}
  def dispatch_reach_location(session_data, location_id, zone_id, world_id) do
    dispatch(session_data, :reach_location, %{
      location_id: location_id,
      zone_id: zone_id,
      world_id: world_id
    })
  end

  @doc """
  Dispatch a scan event when scientist scans a target.
  """
  @spec dispatch_scan(session_data(), integer(), integer()) :: {session_data(), [packet()]}
  def dispatch_scan(session_data, target_id, target_type) do
    dispatch(session_data, :scan, %{
      target_id: target_id,
      target_type: target_type
    })
  end

  @doc """
  Dispatch a datacube discovery event.
  """
  @spec dispatch_datacube(session_data(), integer()) :: {session_data(), [packet()]}
  def dispatch_datacube(session_data, datacube_id) do
    dispatch(session_data, :datacube, %{datacube_id: datacube_id})
  end

  @doc """
  Dispatch an area entry event (for zone-based triggers).
  """
  @spec dispatch_enter_area(session_data(), integer(), integer()) :: {session_data(), [packet()]}
  def dispatch_enter_area(session_data, area_id, zone_id) do
    dispatch(session_data, :enter_area, %{
      area_id: area_id,
      zone_id: zone_id
    })
  end

  @doc """
  Dispatch an area discovery event (for Explorer cartography).
  """
  @spec dispatch_discover_area(session_data(), integer()) :: {session_data(), [packet()]}
  def dispatch_discover_area(session_data, area_id) do
    dispatch(session_data, :discover_area, %{area_id: area_id})
  end

  @doc """
  Dispatch a talk/communicate event with an NPC.
  """
  @spec dispatch_talk(session_data(), integer(), integer()) :: {session_data(), [packet()]}
  def dispatch_talk(session_data, npc_id, creature_type) do
    dispatch(session_data, :talk_to, %{
      npc_id: npc_id,
      creature_type: creature_type
    })
  end

  # ============================================================================
  # Settler-Specific Events
  # ============================================================================

  @doc """
  Dispatch a build event when settler constructs something.
  """
  @spec dispatch_build(session_data(), integer(), integer()) :: {session_data(), [packet()]}
  def dispatch_build(session_data, structure_id, progress \\ 1) do
    dispatch(session_data, :build, %{
      structure_id: structure_id,
      progress: progress
    })
  end

  @doc """
  Dispatch a depot placed event.
  """
  @spec dispatch_depot_placed(session_data(), integer()) :: {session_data(), [packet()]}
  def dispatch_depot_placed(session_data, depot_type) do
    dispatch(session_data, :depot_placed, %{depot_type: depot_type})
  end

  # ============================================================================
  # Soldier-Specific Events
  # ============================================================================

  @doc """
  Dispatch a holdout wave event.
  """
  @spec dispatch_holdout_wave(session_data(), integer(), integer()) :: {session_data(), [packet()]}
  def dispatch_holdout_wave(session_data, holdout_id, wave_number) do
    dispatch(session_data, :holdout_wave, %{
      holdout_id: holdout_id,
      wave: wave_number
    })
  end

  @doc """
  Dispatch a holdout complete event.
  """
  @spec dispatch_holdout_complete(session_data(), integer()) :: {session_data(), [packet()]}
  def dispatch_holdout_complete(session_data, holdout_id) do
    dispatch(session_data, :holdout_complete, %{holdout_id: holdout_id})
  end

  @doc """
  Dispatch an NPC saved event (Soldier rescue missions).
  """
  @spec dispatch_npc_saved(session_data(), integer()) :: {session_data(), [packet()]}
  def dispatch_npc_saved(session_data, npc_id) do
    dispatch(session_data, :npc_saved, %{npc_id: npc_id})
  end

  @doc """
  Dispatch an escort complete event.
  """
  @spec dispatch_escort_complete(session_data(), integer()) :: {session_data(), [packet()]}
  def dispatch_escort_complete(session_data, npc_id) do
    dispatch(session_data, :escort_complete, %{npc_id: npc_id})
  end

  @doc """
  Dispatch an object destroyed event.
  """
  @spec dispatch_destroy_object(session_data(), integer()) :: {session_data(), [packet()]}
  def dispatch_destroy_object(session_data, object_id) do
    dispatch(session_data, :destroy_object, %{object_id: object_id})
  end

  # ============================================================================
  # Explorer-Specific Events
  # ============================================================================

  @doc """
  Dispatch a claim territory event.
  """
  @spec dispatch_claim_territory(session_data(), integer()) :: {session_data(), [packet()]}
  def dispatch_claim_territory(session_data, territory_id) do
    dispatch(session_data, :claim_territory, %{territory_id: territory_id})
  end

  @doc """
  Dispatch a photograph event.
  """
  @spec dispatch_photograph(session_data(), integer()) :: {session_data(), [packet()]}
  def dispatch_photograph(session_data, target_id) do
    dispatch(session_data, :photograph, %{target_id: target_id})
  end

  @doc """
  Dispatch a follow trail event.
  """
  @spec dispatch_follow_trail(session_data(), integer()) :: {session_data(), [packet()]}
  def dispatch_follow_trail(session_data, trail_id) do
    dispatch(session_data, :follow_trail, %{trail_id: trail_id})
  end

  # ============================================================================
  # Scientist-Specific Events
  # ============================================================================

  @doc """
  Dispatch a collect specimen event.
  """
  @spec dispatch_collect_specimen(session_data(), integer()) :: {session_data(), [packet()]}
  def dispatch_collect_specimen(session_data, specimen_id) do
    dispatch(session_data, :collect_specimen, %{specimen_id: specimen_id})
  end

  @doc """
  Dispatch an analyze event.
  """
  @spec dispatch_analyze(session_data(), integer()) :: {session_data(), [packet()]}
  def dispatch_analyze(session_data, creature_id) do
    dispatch(session_data, :analyze, %{creature_id: creature_id})
  end

  @doc """
  Dispatch an excavate event (archaeology).
  """
  @spec dispatch_excavate(session_data(), integer()) :: {session_data(), [packet()]}
  def dispatch_excavate(session_data, site_id) do
    dispatch(session_data, :excavate, %{site_id: site_id})
  end

  @doc """
  Dispatch an observe event (field study).
  """
  @spec dispatch_observe(session_data(), integer()) :: {session_data(), [packet()]}
  def dispatch_observe(session_data, creature_id) do
    dispatch(session_data, :observe, %{creature_id: creature_id})
  end

end
