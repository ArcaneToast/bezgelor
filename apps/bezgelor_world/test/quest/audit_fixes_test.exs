defmodule BezgelorWorld.Quest.AuditFixesTest do
  @moduledoc """
  Fixes from the quest-loop audit (docs/research/2026-10-12-quest-audit.md),
  run in a zone instance with real client data:

    * #127 "Stitched Together" (6623): Murdered Aurin (Simple entities with no
      activate spell) are used with ClientActivateUnit and credit the
      VirtualCollect objective;
    * #128 "Touring Woodhaven" (9087): the Taxi Kiosk objective follows an
      optional objective (the tour) that nobody can skip otherwise.
  """
  use BezgelorDb.DataCase

  alias BezgelorCore.{Entity, EntityId}
  alias BezgelorProtocol.{ClientOracle, PacketReader}
  alias BezgelorWorld.DayOne.Knowledge
  alias BezgelorWorld.Quest.MemoryStore
  alias BezgelorWorld.Zone.{Instance, InstanceSupervisor}

  @character_id 4747
  # Algoroc (world 51): Bonerazer Village and Woodhaven.
  @aurin_pos {1147.98, -885.7275, -1553.98}
  @woodhaven {1112.52, -943.7701, -2493.77}
  @beacon_pos {1915.291, -1083.27, -3433.262}

  setup do
    world_id = 51
    instance_id = 700 + rem(System.unique_integer([:positive]), 90_000)
    {:ok, _} = InstanceSupervisor.start_instance(world_id, instance_id, %{id: world_id, name: "Test"})
    MemoryStore.reset(@character_id)

    on_exit(fn ->
      InstanceSupervisor.stop_instance(world_id, instance_id)
      MemoryStore.reset(@character_id)
    end)

    {:ok, zone: {world_id, instance_id}}
  end

  defp spawn_creature(zone, creature_id, position, overrides \\ %{}) do
    {:ok, guid} = Instance.spawn_creature(zone, 1, position)

    :ok =
      Instance.update_creature(zone, guid, fn c ->
        entity =
          %{c.entity | creature_id: creature_id, health: 100, position: position}
          |> Map.put(:properties, %{33 => 0.0, 101 => 0.0, 58 => 0.0, 164 => 0.0})

        c
        |> Map.put(:entity, entity)
        |> Map.put(:spawn_def, Map.merge(%{faction1: 171, faction2: 171, entity_type: 0}, overrides))
      end)

    guid
  end

  defp fake_connection do
    test = self()

    spawn_link(fn ->
      loop = fn loop ->
        receive do
          {:"$gen_cast", {:send_packet, opcode, data}} -> send(test, {:sent, opcode, data})
        end

        loop.(loop)
      end

      loop.(loop)
    end)
  end

  defp enter(zone, position) do
    player = %Entity{
      guid: EntityId.player(@character_id),
      type: :player,
      name: "Tester",
      level: 7,
      position: position,
      rotation: {0.0, 0.0, 0.0},
      health: 600,
      max_health: 600
    }

    character = %{id: @character_id, class: 1, race: 1, level: 7, total_xp: 8920, faction_id: 167}
    :ok = Instance.enter(zone, player, character, fake_connection())
    EntityId.player(@character_id)
  end

  defp seed(quest_id, state, objectives),
    do:
      MemoryStore.save_quest(@character_id, %{
        id: quest_id,
        state: state,
        flags: 2,
        objectives: objectives,
        reset: nil
      })

  defp objective_update(timeout \\ 1_000) do
    assert_receive {:sent, :server_quest_objective_update, data}, timeout
    if ClientOracle.available?(), do: assert(:ok = ClientOracle.accepts?(:server_quest_objective_update, data))
    {:ok, quest_id, r} = PacketReader.read_bits(PacketReader.new(data), 15)
    {:ok, index, r} = PacketReader.read_uint32(r)
    {:ok, completed, _} = PacketReader.read_uint32(r)
    {quest_id, index, completed}
  end

  test "Stitched Together (6623): pressing F on Murdered Aurin collects, four times", %{zone: zone} do
    seed(6623, 1, [0, 0, 0])
    guid = enter(zone, @aurin_pos)

    for {creature_id, n} <- [{31009, 1}, {31010, 2}, {31009, 3}, {31010, 4}] do
      # (Units are told apart by creature and spawn position: each at its own spot.)
      {x, y, z} = @aurin_pos
      aurin = spawn_creature(zone, creature_id, {x + n * 1.0, y, z}, %{entity_type: 10})
      Instance.activate_unit(zone, guid, aurin, :plain)
      assert {6623, 0, ^n} = objective_update()
    end
  end

  test "a plain activation of a unit that has an activate spell isn't credited twice", %{zone: zone} do
    # Exile Supply Crate 12919 has an activate spell: ClientActivateUnitCast credits it.
    seed(3741, 1, [0])
    guid = enter(zone, @aurin_pos)
    crate = spawn_creature(zone, 12919, @aurin_pos, %{entity_type: 8})

    Instance.activate_unit(zone, guid, crate, :plain)
    refute_receive {:sent, :server_quest_objective_update, _}, 300

    # (The cast takes the crate's Creature2 activateSpellCastTime.)
    Instance.activate_unit(zone, guid, crate, :cast)
    assert {3741, 0, 1} = objective_update(Knowledge.activate_cast_time(12919) + 1_000)
  end

  test "pressing F on a unit with no activation prompt (a training dummy) credits nothing", %{zone: zone} do
    # M.A.C. (70967) has neither an activate spell nor an activation prompt.
    seed(10043, 1, [1, 0])
    guid = enter(zone, @aurin_pos)
    mac = spawn_creature(zone, 70967, @aurin_pos, %{faction1: 171, faction2: 171})

    Instance.activate_unit(zone, guid, mac, :plain)
    refute_receive {:sent, :server_quest_objective_update, _}, 300
  end

  test "Touring Woodhaven (9087): the Taxi Kiosk counts without the optional tour", %{zone: zone} do
    # The mailbox (index 1) is done; the tour (index 0, optional) is not.
    seed(9087, 1, [0, 1, 0, 0, 0, 0])
    guid = enter(zone, @woodhaven)
    kiosk = spawn_creature(zone, 34676, @woodhaven)

    Instance.entity_interact(zone, guid, kiosk)
    assert {9087, 2, 1} = objective_update()
  end

  test "Primal Extraction (6995): each defence (CompleteEvent, no event, no marker) follows its signal", %{zone: zone} do
    seed(6995, 1, [0, 0, 0, 0, 0, 0])
    guid = enter(zone, @beacon_pos)

    for {creature_id, signal, defence} <- [{36175, 0, 1}, {36181, 2, 3}, {36182, 4, 5}] do
      beacon = spawn_creature(zone, creature_id, @beacon_pos, %{entity_type: 10})
      # (The cast takes the beacon's Creature2 activateSpellCastTime.)
      Instance.activate_unit(zone, guid, beacon, :cast)
      assert {6995, ^signal, 1} = objective_update(Knowledge.activate_cast_time(creature_id) + 1_000)
      assert {6995, ^defence, 1} = objective_update()
    end

    assert_receive {:sent, :server_quest_state_change, _}, 1_000
  end

  describe "creatures a script spawns without a faction" do
    alias BezgelorWorld.Faction
    alias BezgelorWorld.Spell.Unit
    alias BezgelorWorld.Zone.Creatures

    # The Soldier holdouts' waves and the public events' units are spawned by scripts
    # with no faction: they took faction 219 (friendly to everyone) and could not be
    # hurt. They have their Creature2 row's faction now.
    test "a wave creature has its Creature2 faction and can be attacked by an Exile" do
      cs = Creatures.new(950_000 + System.unique_integer([:positive]))

      # 14054 Fierce Skeech Scratcher (Creature2 factionId 1084), 14118 Fierce Dominion Seer (170).
      for {creature_id, faction} <- [{14_054, 1084}, {14_118, 170}] do
        {{:ok, guid}, cs} = Creatures.spawn_dynamic(cs, %{creature_id: creature_id, position: [0.0, 0.0, 0.0]})
        creature = cs.creatures[guid]
        assert creature.entity.faction == faction
        unit = Unit.from_creature(creature)
        assert unit.faction == faction
        assert Faction.can_attack?(unit.faction, 167), "an Exile can't attack #{creature_id}"
      end
    end

    test "a spawn that names its faction keeps it" do
      cs = Creatures.new(950_000 + System.unique_integer([:positive]))

      {{:ok, guid}, cs} =
        Creatures.spawn_dynamic(cs, %{creature_id: 70_967, position: [0.0, 0.0, 0.0], faction1: 171, faction2: 171})

      assert cs.creatures[guid].entity.faction == 171
    end
  end
end
