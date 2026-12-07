defmodule BezgelorData.InstancesTest do
  @moduledoc "The one instance data format (bezgelor.instance.v2, master plan F4b)."
  use ExUnit.Case, async: true
  @moduletag :no_client_data

  alias BezgelorData.Instances

  test "every instance file is v2 and every spawn, ability and entrance is labelled" do
    all = Instances.all()
    assert length(all) >= 30
    assert Enum.flat_map(all, &Instances.validate/1) == []
  end

  test "the three research shapes are one: dungeons, raids, world bosses" do
    stl = Instances.get("stormtalons-lair")
    assert %{"kind" => "dungeon", "world_id" => 382} = stl
    assert Instances.for_world(382) == stl
    assert Instances.kind(stl) == :dungeon
    assert Instances.max_players(stl) == 5
    assert Instances.lockout_period(stl) == :none
    assert %{position: {x, _, _}, world_location_id: 17697} = Instances.start(stl)
    assert_in_delta x, 15.76, 0.01

    ga = Instances.get("genetic-archives")
    assert Instances.kind(ga) == :raid
    assert Instances.lockout_period(ga) == :weekly
    assert Instances.max_players(ga) == 20
    # The raid's boss locations became spawns, labelled like the dungeons'.
    assert [%{role: "boss", creature_id: 49_198} | _] = Instances.spawns(ga, :veteran)

    kraggar = Instances.get("kraggar")
    assert Instances.kind(kraggar) == :world_boss
    assert [%{"script" => %{"encounter" => %{"creature_id" => 26_732}}}] = kraggar["encounters"]
    assert length(Instances.world_bosses()) == 13
  end

  test "difficulty picks the veteran creature where the data has one" do
    stl = Instances.get("stormtalons-lair")
    invoker = fn d -> Enum.find(Instances.spawns(stl, d), &(&1.id == "stl-invoker")) end
    assert invoker.(:normal).creature_id == 17_160
    assert invoker.(:veteran).creature_id == 33_405
    assert Instances.encounter_creatures(stl)[17_160] == "blade_wind"
    assert Instances.encounter_creatures(stl)[33_405] == "blade_wind"
  end

  # The owner on vm1: "in STL the first two NPCs are floating 4 m off the ground". The lair has no
  # terrain under any spawn (its map is a structure, so the client cannot lower a unit onto ground and
  # draws it at the sent height). Both intro units stood at their WorldLocation2 markers' heights
  # (38051 y 15.17, 38056 y 17.02). The floor: the median height of the ground-cover props (bushes,
  # mushrooms, debris) of the lair's layout round each one: 8.89 (5 within 25 m, 8.88-9.36; the start
  # marker 17697 is 8.94) and 10.08 (4 within 15 m, 10.04-10.28; marker 38055 10 m away is 9.06).
  test "Stormtalon's Lair: the two intro units stand on the floor, not at their markers' height" do
    stl = Instances.get("stormtalons-lair")
    spawn = fn id -> Enum.find(Instances.spawns(stl, :normal), &(&1.id == id)) end
    raw = fn id -> Enum.find(stl["spawns"], &(&1["id"] == id)) end

    floors = [{"stl-intro-candidate", 47_441, 8.89}, {"stl-intro-high-priest", 24_315, 10.08}]

    for {id, creature, floor} <- floors do
      assert %{creature_id: ^creature, position: {_, y, _}} = spawn.(id)
      assert_in_delta y, floor, 0.5, "#{id} stands at y #{y}, the floor is #{floor}"
      assert %{"provenance" => "derived", "basis" => _} = raw.(id)["height"]
    end
  end

  test "Evil from the Ether: phased spawns, entrance, portals" do
    efte = Instances.get("evil-from-the-ether")
    refute Instances.world_spawns?(efte)
    assert length(Instances.spawns(efte, :normal)) == 236
    assert length(Instances.phase_spawns(efte, :normal, 0)) == 5
    assert 24 in Instances.phases(efte)
    assert [%{creature_id: 71_287, phase: 7, entity_type: 0}] = Enum.filter(Instances.spawns(efte, :normal), &(&1.creature_id == 71_287))
    assert Instances.validate(efte) == []
    assert Instances.for_world(3404) == efte
    assert %{world_location_id: 50_210} = Instances.start(efte)
    assert %{world_id: 51} = Instances.open_world_entrance(efte)
    assert %{slug: "evil-from-the-ether", world_id: 3404, direction: :enter} = Instances.portals()[70_993]
    assert %{direction: :exit} = Instances.portals()[70_992]
    assert Instances.encounter_creatures(efte) == %{
             71_287 => "kondovich",
             71_288 => "kondovich",
             71_467 => "crew_chief",
             71_472 => "crew_chief",
             71_037 => "katja",
             71_039 => "katja"
           }
  end

  test "Outpost M-13: designed spawns by phase, entrance, boss encounters" do
    m13 = Instances.get("outpost-m-13")
    assert Instances.for_world(1319) == m13
    assert Instances.validate(m13) == []
    assert %{world_location_id: 16_970} = Instances.start(m13)
    assert Instances.phases(m13) == [0, 1, 2, 3, 4, 5, 6]
    assert Instances.encounter_creatures(m13) == %{23_455 => "rorgh", 23_513 => "hive_queen", 69_078 => "hive_queen"}

    # Four open-world doors (Creature2 "Transport to Steady Traveler", InstancePortal 15 and 29).
    assert Enum.sort(for(%{"kind" => "open_world_portal", "creature_id" => id} <- m13["entrances"], do: id)) == [23_765, 36_642, 51_752, 51_805]
    assert %{slug: "outpost-m-13", world_id: 1319, direction: :enter, instance_portal_id: 29} = Instances.portals()[36_642]
    assert %{instance_portal_id: 15} = Instances.portals()[23_765]

    # Every spawn has the faction of its Creature2 row (without one a creature stands neutral, faction 219).
    for s <- Instances.spawns(m13, :normal), s.creature_id != 11_470, do: assert(s.faction1 in [395, 448, 383, 513, 514, 245, 466], "#{s.id} #{s.creature_id}")
  end

  test "validation names what is missing" do
    assert ["x: spawn s has no derived/reference/guess source"] =
             Instances.validate(%{
               "schema" => "bezgelor.instance.v2",
               "slug" => "x",
               "name" => "X",
               "kind" => "dungeon",
               "world_id" => 1,
               "entrances" => [],
               "spawns" => [%{"id" => "s"}],
               "encounters" => []
             })
  end
end
