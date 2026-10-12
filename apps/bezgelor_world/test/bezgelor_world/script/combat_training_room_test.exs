defmodule BezgelorWorld.CombatTrainingRoomTest.Spawner do
  @moduledoc false
  use BezgelorWorld.Script

  @impl true
  def on_signal(:spawn, {creature_id, {x, y, z}}, _ctx),
    do: [{:spawn, creature_id, {x / 1, y / 1, z / 1}, tag: :spawned}]

  def on_signal(:heal_to_full, creature_id, _ctx), do: [{:set_health, {:creature_id, creature_id}, {:pct, 100}}]
  def on_signal(_name, _data, _ctx), do: :ok
end

defmodule BezgelorWorld.CombatTrainingRoomTest do
  @moduledoc """
  The Combat Training Room (#103): the instance data, its portals and starts,
  and the designed script that credits the Support Training quests' objectives.
  """
  use BezgelorWorld.ScriptCase, async: false

  alias BezgelorData.Instances, as: Data
  alias BezgelorProtocol.PacketReader
  alias BezgelorWorld.Instances
  alias BezgelorWorld.Instances.Rules
  alias BezgelorWorld.Quest.MemoryStore
  alias BezgelorWorld.CombatTrainingRoomTest.Spawner
  alias BezgelorWorld.Scripts.CombatTrainingRoom
  alias BezgelorWorld.Scripts.CombatTrainingRoom.{Healing, Tanking}

  describe "the instance" do
    test "world 3406 is a valid micro instance with a start per teleporter" do
      doc = Data.for_world(3406)
      assert doc["slug"] == "combat-training-room"
      assert Data.validate(doc) == []
      assert Rules.kind(3406) == :micro
      assert Rules.instanced?(3406)

      # Healing teleporter 71123 arrives at WorldLocation2 50337, Tanking 71124 at 50336.
      assert %{position: {199.89, _, _}, world_location_id: 50337} = Data.start(doc, 71_123)
      assert %{position: {-282.047, _, _}, world_location_id: 50336} = Data.start(doc, 71_124)
    end

    test "the teleporters of Algoroc lead in without a dialog, the room's teleporter out" do
      assert {:ok, %{direction: :enter, world_id: 3406, dialog: false, creature_id: 71_123}} = Instances.portal(71_123)
      assert {:ok, %{direction: :enter, world_id: 3406, dialog: false}} = Instances.portal(71_124)
      assert {:ok, %{direction: :exit}} = Instances.portal(70_970)
    end

    test "the Algoroc teleporters are spawned as portals (entity type 14) next to the M.A.C. quest givers" do
      {:ok, %{object_spawns: objects, creature_spawns: creatures}} = BezgelorData.Store.get_creature_spawns(51)
      assert Enum.count(objects, &(&1.creature_id in [71_123, 71_124] and &1.entity_type == 14)) == 4
      assert Enum.any?(creatures, &(&1.creature_id == 70_962))
    end

    test "the instance's spawns carry the creatures' display and faction" do
      defs = BezgelorWorld.Zone.InstanceHooks.spawn_defs(Data.for_world(3406), :normal)
      mac = Enum.find(defs, &(&1.creature_id == 70_967))
      assert mac.display_info == 37_571 and mac.faction1 == 171
      assert Enum.find(defs, &(&1.creature_id == 71_386)).faction1 == 170
    end
  end

  describe "objectives the script credits" do
    test "the quests' objectives about each training target" do
      assert CombatTrainingRoom.objective_ids(70_967) |> Enum.sort() == [19_143, 19_174]
      assert CombatTrainingRoom.objective_ids(70_975) |> Enum.sort() == [19_170, 19_172]
      assert CombatTrainingRoom.objective_ids(71_386) |> Enum.sort() == [19_307, 19_308]
    end
  end

  describe "in a zone" do
    setup do
      MemoryStore.reset(7701)
      on_exit(fn -> MemoryStore.reset(7701) end)

      zone =
        start_zone(
          scripts: [
            {:map, :all, CombatTrainingRoom, nil},
            {:map, :all, Spawner, nil},
            {:creature, [70_967], Healing, nil},
            {:creature, [70_975, 71_386], Tanking, nil}
          ]
        )

      {:ok, zone: zone}
    end

    defp quest(id, objectives), do: %{id: id, state: 1, flags: 0, objectives: objectives, reset: nil}

    defp objective_update do
      assert_receive {:sent, :server_quest_objective_update, data, _}, 3_000
      {:ok, quest_id, r} = PacketReader.read_bits(PacketReader.new(data), 15)
      {:ok, index, r} = PacketReader.read_uint32(r)
      {:ok, completed, _} = PacketReader.read_uint32(r)
      %{quest_id: quest_id, index: index, completed: completed}
    end

    test "arriving in the Tanking room (x < 0) enters WorldZone 4819", %{zone: zone} do
      # "Support Training: Tanking" (10070): 19169 is EnterZone 4819.
      MemoryStore.save_quest(7701, quest(10_070, [0, 0, 0]))
      enter(zone, connection(), position: {-282.0, -118.0, -242.8}, character: %{level: 6})
      assert %{quest_id: 10_070, index: 0, completed: 1} = objective_update()
    end

    test "arriving in the Healing room (x > 0) enters WorldZone 4821", %{zone: zone} do
      MemoryStore.save_quest(7701, quest(10_043, [0, 0]))
      enter(zone, connection(), position: {199.9, -118.0, -242.8}, character: %{level: 6})
      assert %{quest_id: 10_043, index: 0, completed: 1} = objective_update()
    end

    test "a Holo-Assailant hit credits the taunt objective once, then again after it forgot", %{zone: zone} do
      MemoryStore.save_quest(7701, quest(10_070, [1, 0, 0]))
      player = enter(zone, connection(), position: {-270.0, -118.0, -243.0}, character: %{level: 6})
      :ok = trigger(zone, "Spawner", :on_signal, [:spawn, {70_975, {-256.0, -118.0, -243.0}}])
      [assailant] = creatures_of(zone, 70_975, {-256.0, -118.0, -243.0}, 20.0) |> Enum.map(& &1.entity.guid)

      damage(zone, assailant, player, 5)
      assert %{quest_id: 10_070, index: 1, completed: 1} = objective_update()

      # Hits while it is engaged don't count.
      damage(zone, assailant, player, 5)
      refute_receive {:sent, :server_quest_objective_update, _, _}, 1_200

      # 2.5 s after the first, it has forgotten: the next hit counts.
      Process.sleep(1_800)
      damage(zone, assailant, player, 5)
      assert %{quest_id: 10_070, index: 1, completed: 2} = objective_update()
    end

    test "M.A.C. is hurt, and healed to full he credits the healing objective and is hurt again", %{zone: zone} do
      MemoryStore.save_quest(7701, quest(10_043, [1, 0]))
      enter(zone, connection(), position: {195.0, -118.0, -243.0}, character: %{level: 6})
      :ok = trigger(zone, "Spawner", :on_signal, [:spawn, {70_967, {205.0, -118.0, -243.0}}])

      assert eventually(
               fn ->
                 case creatures_of(zone, 70_967, {205.0, -118.0, -243.0}, 20.0) do
                   [mac] -> mac.entity.health < mac.entity.max_health * 0.3
                   _ -> false
                 end
               end,
               3_000
             )

      :ok = trigger(zone, "Spawner", :on_signal, [:heal_to_full, 70_967])
      assert %{quest_id: 10_043, index: 1, completed: 1} = objective_update()

      assert eventually(
               fn ->
                 [mac] = creatures_of(zone, 70_967, {205.0, -118.0, -243.0}, 20.0)
                 mac.entity.health < mac.entity.max_health * 0.3
               end,
               3_000
             )
    end
  end

  test "Creatures.heal restores a living creature up to its maximum and refuses the dead" do
    alias BezgelorWorld.Zone.Creatures
    {:ok, guid, cs} = spawn_template_creature()
    cs = Creatures.update(cs, guid, &put_in(&1.entity.health, 10))
    {health, cs} = Creatures.heal(cs, guid, 5)
    assert health == 15
    {health, _cs} = Creatures.heal(cs, guid, 1_000_000)
    assert health == cs.creatures[guid].entity.max_health
    assert {nil, _} = Creatures.heal(cs, 123, 5)
  end

  defp spawn_template_creature do
    alias BezgelorWorld.Zone.Creatures
    cs = Creatures.new(950_000 + System.unique_integer([:positive]))
    {{:ok, guid}, cs} = Creatures.spawn_dynamic(cs, %{creature_id: 70_967, position: [0.0, 0.0, 0.0], faction1: 171, faction2: 171})
    {:ok, guid, cs}
  end
end
