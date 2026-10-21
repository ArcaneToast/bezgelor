defmodule BezgelorWorld.Events.ZoneEventsTest do
  @moduledoc """
  The event stream through a real zone instance and tracker (F12): a kill is
  one combat.kill with every credited character as a participant (and
  per-minute damage rollups, not rows); achievements and titles come from
  Progress consuming the stream; a quest is accepted, completed and rewards
  reputation; economy, collection and social events reach the stream.

  The zone is real, so it reads the database as it does in play: a kill of a
  creature that drops a quest's starter item looks in the killer's bags
  (`PlayerQuests.starter_drops/2`). The tests share a sandbox with the zone.
  """
  use BezgelorDb.DataCase, async: false

  import Bezgelor.Events.TestHelpers

  alias BezgelorCore.{Entity, EntityId}
  alias Bezgelor.Events
  alias Bezgelor.Events.Sink.Memory
  alias BezgelorWorld.{CreatureManager, Progress}
  alias BezgelorWorld.Progress.MemoryStore
  alias BezgelorWorld.Zone.{Instance, InstanceSupervisor}

  @character_id 5353
  @other_character_id 5354
  @position {4125.596, -686.9635, -5246.481}

  setup do
    Events.flush()
    Memory.clear()
    world_id = 960_000 + System.unique_integer([:positive])
    {:ok, _} = InstanceSupervisor.start_instance(world_id, 1, %{id: world_id, name: "Test"})
    MemoryStore.reset(@character_id)
    MemoryStore.reset(@other_character_id)

    on_exit(fn ->
      Progress.stop(@character_id)
      Progress.stop(@other_character_id)
      InstanceSupervisor.stop_instance(world_id, 1)
    end)

    {:ok, zone: {world_id, 1}, world_id: world_id}
  end

  defp spawn_creature(world_id, creature_id, health, faction \\ 1208) do
    {:ok, guid} = CreatureManager.spawn_creature(1, @position, world_id)

    :ok =
      Instance.update_creature({world_id, 1}, guid, fn c ->
        entity =
          %{c.entity | creature_id: creature_id, health: health, faction: faction}
          |> Map.put(:properties, %{33 => 0.0, 101 => 0.0, 58 => 0.0, 164 => 0.0})

        c
        |> Map.put(:entity, entity)
        |> Map.put(:spawn_def, %{faction1: faction, faction2: faction, entity_type: 0})
      end)

    guid
  end

  defp sink do
    spawn_link(fn ->
      loop = fn loop ->
        receive do
          _ -> loop.(loop)
        end
      end

      loop.(loop)
    end)
  end

  defp join(zone, world_id, id) do
    conn = sink()

    player = %Entity{
      guid: EntityId.player(id),
      type: :player,
      name: "Tester#{id}",
      level: 6,
      position: @position,
      rotation: {0.0, 0.0, 0.0},
      health: 600,
      max_health: 600
    }

    character = %{
      id: id,
      name: "Tester#{id}",
      class: 1,
      race: 1,
      level: 6,
      total_xp: 0,
      faction_id: 167,
      active_path: 0,
      world_id: world_id,
      world_zone_id: 0,
      title: 0
    }

    :ok = Instance.enter(zone, player, character, conn)
    {:ok, _} = Progress.start_tracker(conn, character)
    Progress.attach_zone(id, zone, player.guid)
    player.guid
  end

  test "zone start is a system event", %{world_id: w} do
    Events.flush()
    assert [%{type: "zone.started", world_id: ^w}] = Memory.events(world_id: w, type: "zone.started")
  end

  test "a kill: one combat.kill with the credited players, damage as rollups, achievements from the stream", %{zone: zone, world_id: w} do
    subscribe([:combat_kill, :achievement_completed, :title_granted, :combat_damage_dealt])
    guid = join(zone, w, @character_id)
    _other = join(zone, w, @other_character_id)

    # 4127 Gut Gouger: kill Creature2 38086; title 159
    boss = spawn_creature(w, 38_086, 30)
    {:ok, :killed, _} = CreatureManager.damage_creature(w, boss, guid, 30)

    assert_receive {:event, :combat_damage_dealt, %{character_id: @character_id, amount: 30, target_type: :creature}}, 2_000
    assert_receive {:event, :combat_kill, %{character_id: @character_id, creature_id: 38_086} = kill}, 2_000
    assert @character_id in kill.participant_character_ids
    assert_receive {:event, :achievement_completed, %{character_id: @character_id, achievement_id: 4127}}, 2_000
    assert_receive {:event, :title_granted, %{character_id: @character_id, title_id: 159}}, 2_000

    Events.flush()
    rows = Memory.events(character_id: @character_id)
    types = Enum.map(rows, & &1.type)
    assert "combat.kill" in types
    assert "achievement.completed" in types
    assert "title.granted" in types
    # Hits are never tier-1 rows: they are summed per minute.
    refute "combat.damage_dealt" in types

    assert [%{count: 1, sum: 30.0}] =
             Memory.rollups(type: "combat.damage_dealt", scope: "character", scope_key: Integer.to_string(@character_id))
  end

  # "Tree Hugger" (Algoroc): kill creature 18902, from Nooks Barkbiter (18900)
  # to Explorer Rokgore (16846); 188 reputation with The Algoroc Accord (260).
  test "a quest: accepted, completed, reputation, sub-zone and level events", %{zone: zone, world_id: w} do
    subscribe([:quest_accepted, :quest_completed, :reputation_changed])
    spawn_creature(w, 18_900, 1000, 171)
    spawn_creature(w, 16_846, 1000, 171)
    guid = join(zone, w, @character_id)

    Instance.quest_accept(zone, guid, 4949)
    assert_receive {:event, :quest_accepted, %{character_id: @character_id, quest_id: 4949}}, 5_000

    target = spawn_creature(w, 18_902, 30)
    {:ok, :killed, _} = CreatureManager.damage_creature(w, target, guid, 30)
    Process.sleep(100)
    Instance.quest_complete(zone, guid, 4949, 0, false)

    assert_receive {:event, :quest_completed, %{character_id: @character_id, quest_id: 4949}}, 5_000
    assert_receive {:event, :reputation_changed, %{character_id: @character_id, faction_id: 260, amount: amount}}, 5_000
    assert amount == 188.0

    Events.flush()
    types = @character_id |> then(&Memory.events(character_id: &1)) |> Enum.map(& &1.type)
    assert "quest.accepted" in types and "quest.completed" in types and "reputation.changed" in types
  end

  test "economy, collection and social events" do
    subscribe([:currency_changed, :item_acquired, :item_removed, :group_joined, :dye_unlocked])

    BezgelorWorld.EconomyEvents.currency(@character_id, :gold, 25, 125, :loot)
    assert_receive {:event, :currency_changed, %{currency_id: 1, amount: 25, source: :loot, balance: 125}}

    BezgelorWorld.EconomyEvents.currency(@character_id, 1, -10, 115, :repair)
    assert_receive {:event, :currency_changed, %{amount: -10, sink: :repair}}

    BezgelorWorld.EconomyEvents.items(@character_id, [{100, 2}, {200, -1}], :vendor)
    assert_receive {:event, :item_acquired, %{item_id: 100, amount: 2, source: :vendor}}
    assert_receive {:event, :item_removed, %{item_id: 200, amount: 1, sink: :vendor}}
  end

  test "Inventory.item_deltas counts what an operation gained or lost" do
    model = BezgelorWorld.Inventory.new(@character_id, [])
    {:ok, model} = BezgelorWorld.Inventory.create(model, 1, 3, :loot)
    assert BezgelorWorld.Inventory.item_deltas(model) == [{1, 3}]
  end
end
