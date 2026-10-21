defmodule BezgelorWorld.Quest.ZoneAbilitiesTest do
  @moduledoc """
  bez-c57: "Call a Greenbough Guardian in Point Firestorm to destroy Firestorm Flingatron
  catapults" (Greenbough Guardian 6672, QuestObjective 10392, Unknown10 on the Flingatrons 30840,
  count 3) was completed only by walking past them until bez-ie6. A Flingatron has nothing to
  press; the quest's ability "Call of the Guardian" (Spell4 34493) is on the tracker
  (`BezgelorWorld.Quest.ZoneAbilities`) and a cast near a Flingatron uses it up.
  """
  use BezgelorWorld.ScriptCase, async: false

  alias BezgelorProtocol.{ClientOracle, PacketReader}
  alias BezgelorWorld.Quest.{Abilities, MemoryStore, ObjectiveRules, QuestLog, ZoneAbilities}

  @quest 6672
  @objective 10_392
  @call 34_493
  @flingatron 30_840
  # A Flingatron in Point Firestorm, Celestion (creature_spawns.json, world 51); the nearest
  # other one is 68 m away.
  @flingatron_at {1530.1, -875.5, -3119.1}

  defp objectives(id),
    do: (id |> MemoryStore.dump() |> get_in([:quests, @quest]) || %{})[:objectives]

  test "the link, and the tracker while the objective is open" do
    assert ZoneAbilities.spell_for(@objective) == @call
    assert ZoneAbilities.objectives_of(@call) == [@objective]
    assert ObjectiveRules.inert_scenery?(@flingatron)

    log = QuestLog.new([%{id: @quest, state: 1, flags: 2, objectives: [0], reset: nil}])
    assert {@call, @objective} in Abilities.wanted(log)
    assert Abilities.allowed?(log, @call)

    # At world entry (BezgelorProtocol.Handler.WorldEntryHandler): "Use quest ability" on the
    # objective (reason 2, source the QuestObjective id), accepted by the client's parser.
    assert [{:server_quest_spell_shortcut, data}] = Abilities.entry_packets(log)
    {:ok, @call, r} = PacketReader.read_bits(PacketReader.new(data), 18)
    {:ok, 2, r} = PacketReader.read_bits(r, 3)
    {:ok, @objective, r} = PacketReader.read_uint32(r)
    {:ok, 1, _} = PacketReader.read_bits(r, 1)

    if ClientOracle.available?(),
      do: assert(:ok = ClientOracle.accepts?(:server_quest_spell_shortcut, data))

    done = QuestLog.new([%{id: @quest, state: 2, flags: 2, objectives: [3], reset: nil}])
    refute Abilities.allowed?(done, @call)
  end

  describe "in Point Firestorm" do
    setup do
      id = 73_000 + System.unique_integer([:positive])
      MemoryStore.reset(id)
      on_exit(fn -> MemoryStore.reset(id) end)
      MemoryStore.save_quest(id, %{id: @quest, state: 1, flags: 2, objectives: [0], reset: nil})
      zone = start_zone(world_id: 51, instance_id: 830_000 + System.unique_integer([:positive]))
      {:ok, id: id, zone: zone}
    end

    defp cast_call(zone, guid) do
      Instance.cast_objective_ability(zone, guid, %{
        spell4_id: @call,
        target_id: 0,
        client_cast_id: 7
      })

      # A 2 s cast.
      Process.sleep(2_600)
      _ = Instance.info(zone)
    end

    test "walking past does nothing; a cast near a Flingatron destroys it, once", %{
      id: id,
      zone: zone
    } do
      {x, y, z} = @flingatron_at
      guid = enter(zone, connection(), id: id, position: {x + 60.0, y, z}, character: [level: 6])
      collect_packets(200)

      Instance.player_moved(zone, guid, {x + 1.0, y, z}, nil)
      Instance.player_moved(zone, guid, {x - 1.0, y, z + 1.0}, nil)
      _ = Instance.info(zone)
      assert objectives(id) == [0]

      Instance.player_moved(zone, guid, {x + 8.0, y, z}, nil)
      cast_call(zone, guid)
      assert objectives(id) == [1]

      # That catapult is gone for the player: a second cast there finds no other within reach.
      cast_call(zone, guid)
      assert objectives(id) == [1]
    end

    test "cast far from any Flingatron, it does nothing", %{id: id, zone: zone} do
      {x, y, z} = @flingatron_at

      guid =
        enter(zone, connection(),
          id: id,
          position: {x + 400.0, y, z + 400.0},
          character: [level: 6]
        )

      collect_packets(200)
      cast_call(zone, guid)
      assert objectives(id) == [0]
    end
  end
end
