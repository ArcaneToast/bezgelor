defmodule BezgelorData.InstancesTest do
  @moduledoc "The one instance data format (bezgelor.instance.v2, master plan F4b)."
  use ExUnit.Case, async: true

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

  test "Evil from the Ether: world spawns, entrance, portals" do
    efte = Instances.get("evil-from-the-ether")
    assert Instances.world_spawns?(efte)
    assert Instances.for_world(3404) == efte
    assert %{world_location_id: 50_210} = Instances.start(efte)
    assert %{world_id: 51} = Instances.open_world_entrance(efte)
    assert %{slug: "evil-from-the-ether", world_id: 3404, direction: :enter} = Instances.portals()[70_993]
    assert %{direction: :exit} = Instances.portals()[70_992]
    assert Instances.encounter_creatures(efte) == %{71_287 => "kondovich", 71_037 => "katja"}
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
