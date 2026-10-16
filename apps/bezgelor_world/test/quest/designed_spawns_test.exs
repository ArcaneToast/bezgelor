defmodule BezgelorWorld.DesignedSpawnsTest do
  @moduledoc """
  Designed spawns for quest creatures the world data lacks (#102), from
  `apps/bezgelor_data/priv/data/designed_spawns.json`
  (`tools/designed_spawns/generate.py`).
  """
  use ExUnit.Case, async: true

  alias BezgelorWorld.DesignedSpawns
  alias BezgelorWorld.Quest.{Info, Relations}
  alias BezgelorWorld.Zone.Creatures

  test "Northern Wilds gets Scientist Lusk (12484), Bartol Sunward (12737) and the Signal Flares" do
    ids = DesignedSpawns.creature_ids(426)
    for id <- [12_484, 12_737, 12_521, 13_150, 13_151], do: assert(id in ids, "creature #{id}")
  end

  test "every designed spawn says where its position comes from and names a real creature" do
    for {world, spawns} <- DesignedSpawns.all(), s <- spawns do
      assert world in [426, 51, 990, 1387, 870, 22, 1061, 1537, 1634, 3460]
      assert is_binary(s.label) and s.label != ""
      assert {:ok, _} = BezgelorData.Store.get_creature_full(s.creature_id)
      assert [_, _, _] = s.position
      assert s.display_info > 0, "creature #{s.creature_id} has no display info"
      assert s.designed
    end
  end

  test "a designed spawn is never one the capture already has" do
    for {world, spawns} <- DesignedSpawns.all(), s <- spawns do
      {:ok, data} = BezgelorData.Store.get_creature_spawns(world)
      captured = MapSet.new(data.creature_spawns, & &1.creature_id)
      refute s.creature_id in captured, "creature #{s.creature_id} is captured in world #{world}"
    end
  end

  test "the zone spawns them with the captured creatures" do
    {_count, cs} = Creatures.load_spawns(Creatures.new(426), [])

    lusk = for {_g, c} <- cs.creatures, c.entity.creature_id == 12_484, do: c
    assert [%{spawn_def: %{designed: true, quest_id: 3668}} = lusk] = lusk
    assert lusk.entity.level == 6 or lusk.entity.level > 0
    assert lusk.entity.display_info > 0
  end

  test "Indigenous Intelligence (3668): its receiver and its talk target are placed" do
    {:ok, info} = Info.get(3668)
    receivers = Relations.receivers(3668)
    placed = DesignedSpawns.creature_ids(426)
    assert Enum.any?(receivers, &(&1 in placed))
    assert Enum.any?(info.objectives, &(&1.data in placed))
  end

  test "the Dominion start and levelling worlds get their quest creatures too (day one as a Mechari, #308)" do
    # Huntress Kezzia (Blood for Blood), the Captured Shadeleaf Weaver (Enhanced Interrogation),
    # Watti Mozz (No Refunds) and the Eldan Artifact (Mysteries from the Lake) had no spawn in world 22.
    ids = DesignedSpawns.creature_ids(22)
    for id <- [10_334, 10_137, 31_269, 30_843], do: assert(id in ids, "creature #{id}")
    {_count, cs} = Creatures.load_spawns(Creatures.new(22), [])

    assert Enum.any?(cs.creatures, fn {_g, c} ->
             c.entity.creature_id == 10_334 and c.spawn_def.designed
           end)
  end

  test "a Soldier holdout's missing beacon stands at the mission's location (Levian Bay 1356: HOLDOUT: Unruly Sentries 26695)" do
    assert 26_695 in DesignedSpawns.creature_ids(1387)

    assert [%{position: [x, _y, z], label: label}] =
             Enum.filter(DesignedSpawns.for_world(1387), &(&1.creature_id == 26_695))

    assert_in_delta x, -1710.8, 0.01
    assert_in_delta z, -6054.7, 0.01
    assert label =~ "holdout path mission 1356"
  end

  test "a chain quest's giver the captures lack stands at the receiver location (Save the Keepers 6304: Queen Myala Everstar 28789, who then gives Mender Bender 6306)" do
    assert 28_789 in DesignedSpawns.creature_ids(990)

    assert [%{label: label, quest_id: 6304}] =
             Enum.filter(DesignedSpawns.for_world(990), &(&1.creature_id == 28_789))

    assert label =~ "giver is its receiver"
    assert 28_789 in Relations.givers(6306)
  end

  test "the Combat Training Room's creatures are not in the open world (#103)" do
    placed = DesignedSpawns.creature_ids(51)
    for id <- [70_967, 70_975, 71_386], do: refute(id in placed)
  end

  test "level 1-15 givers, receivers and targets the captures lack get the client's own location (#308)" do
    # Receiver locations (Quest2 WorldLocation2IdReceiver)
    assert [%{world_id: 426, position: [x, _y, z]}] =
             Enum.filter(DesignedSpawns.for_world(426), &(&1.creature_id == 71_088))

    assert_in_delta x, 4111.07, 0.01
    assert_in_delta z, -5253.89, 0.01

    assert [%{world_id: 426, position: [x2, _y2, z2]}] =
             Enum.filter(DesignedSpawns.for_world(426), &(&1.creature_id == 54_658))

    assert_in_delta x2, 4334.99, 0.01
    assert_in_delta z2, -5719.22, 0.01

    # Objective marker (QuestObjective worldLocationsIdIndicator); 46004 gets one per marker
    assert [%{world_id: 990, position: [x3, _y3, z3]} | _] =
             Enum.filter(DesignedSpawns.for_world(990), &(&1.creature_id == 46_004))

    assert_in_delta x3, -533.88, 0.01
    assert_in_delta z3, -3572.42, 0.01

    # Path mission locations (PathMission worldLocation2Id)
    assert [%{world_id: 51, position: [x4, _y4, z4]}] =
             Enum.filter(DesignedSpawns.for_world(51), &(&1.creature_id == 23_850))

    assert_in_delta x4, 4837.36, 0.01
    assert_in_delta z4, -4207.44, 0.01

    assert [%{world_id: 51, position: [x5, _y5, z5]}] =
             Enum.filter(DesignedSpawns.for_world(51), &(&1.creature_id == 53_484))

    assert_in_delta x5, 3535.93, 0.01
    assert_in_delta z5, -3143.07, 0.01

    assert 52_611 in DesignedSpawns.creature_ids(51)
    assert 33_803 in DesignedSpawns.creature_ids(1634)
    assert 32_560 in DesignedSpawns.creature_ids(22)
  end
end
