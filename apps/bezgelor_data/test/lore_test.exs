defmodule BezgelorData.LoreTest do
  use ExUnit.Case, async: true

  alias BezgelorData.Lore

  describe "datacubes" do
    test "the tables load: 765 datacubes, 401 volumes" do
      assert length(Lore.datacubes()) == 765
      assert length(Lore.volumes()) == 401
    end

    test "a datacube creature names its datacube" do
      # Primal Disruptor, Northern Wilds - Settler's Reach (datacube 5, no activate spell)
      assert %{datacube_id: 5, volume_id: 0, spell4_id: 0} = Lore.creature_datacube(11_098)
    end

    test "a journal creature names its volume and has the generic activate spell" do
      # Deployment Orders, Northern Wilds (volume 39, Spell4 1817 "Activate", 2 s)
      assert %{datacube_id: 0, volume_id: 39, spell4_id: 1817, cast_time: 2000} = Lore.creature_datacube(37_235)
    end

    test "other creatures are not datacube objects" do
      assert Lore.creature_datacube(1) == nil
    end

    test "volumes list their entries in bit order" do
      assert %{datacubes: [53, 54, 55]} = Lore.volume(1)
    end

    test "every journal entry belongs to exactly the volume that lists it" do
      volume = Lore.volume_of_entry(53)
      assert volume.id == 1
      assert Lore.volume_of_entry(999_999) == nil
    end

    test "faction filter" do
      both = %{datacubeFactionEnum: 0}
      exile = %{datacubeFactionEnum: 1}
      assert Lore.for_faction?(both, 2)
      assert Lore.for_faction?(exile, 1)
      refute Lore.for_faction?(exile, 2)
      # no faction known: everything counts
      assert Lore.for_faction?(exile, 0)
    end

    test "Faction2 ids map to the table's faction enum" do
      assert Lore.faction_enum(167) == 1
      assert Lore.faction_enum(166) == 2
      assert Lore.faction_enum(nil) == 0
    end
  end

  describe "zone completion" do
    test "28 rows" do
      assert length(Lore.zone_completions()) == 28
    end

    test "the Datacube table gives the same goals as ZoneCompletion for Deradune (Exile)" do
      # ZoneCompletion row 7: mapZone 17, Exile: 15 datacubes, 3 tales, 16 journal entries
      row = Lore.zone_completion(17, 1)
      assert %{datacubeCount: 15, taleCount: 3, journalCount: 16} = row
      assert Lore.zone_totals(17, 1) == %{datacube: 15, tale: 3, journal: 17}
    end

    test "a zone and its sub-zones resolve to the map zone" do
      # WorldZone 35 is the Northern Wilds; Settler's Reach (593) is inside it
      assert Lore.map_zone_of_world_zone(35) == Lore.map_zone_of_world_zone(593)
      assert Lore.map_zone_of_world_zone(nil) == nil
      assert Lore.map_zone_of_world_zone(0) == nil
    end
  end

  describe "galactic archive" do
    test "251 articles, bit index = position in the article's entry list" do
      assert length(Lore.articles()) == 251
      assert {2, 0} = Lore.article_of_entry(3)
      assert {2, 1} = Lore.article_of_entry(4)
    end

    test "quest, path mission and achievement rules" do
      # entry 8 is unlocked by any of quests 3780, 3667, 9710 (rule 2)
      assert 8 in Lore.entries_unlocked_by(:quest, 3780)
      assert 8 in Lore.entries_unlocked_by(:quest, 9710)
      # entry 3 by achievement 1049 (rule 0), entry 53 by path mission 71 (rule 1)
      assert 3 in Lore.entries_unlocked_by(:achievement, 1049)
      assert 53 in Lore.entries_unlocked_by(:path_mission, 71)
      assert Lore.entries_unlocked_by(:quest, 0) == []
    end
  end

  describe "tutorials" do
    test "zone tutorials: Northern Wilds welcome (332) for any faction" do
      assert 332 in Lore.zone_tutorials([35], 1)
      assert 332 in Lore.zone_tutorials([593, 35], 2)
    end

    test "faction-specific welcome tutorials only for that faction" do
      # 302 Blighthaven (Dominion) / 303 Blighthaven (Exile)
      assert 302 in Lore.zone_tutorials([2227], 2)
      refute 303 in Lore.zone_tutorials([2227], 2)
      assert 303 in Lore.zone_tutorials([2227], 1)
    end

    test "a zone with no tutorial" do
      assert Lore.zone_tutorials([1], 1) == []
    end

    test "tutorial rows and titles" do
      assert %{tutorialCategoryEnum: 29} = Lore.tutorial(332)
      assert Lore.tutorial_title_text_id(332) > 0
    end
  end

  describe "zone map" do
    test "hex of a position inside the Northern Wilds map" do
      {hx, hy} = Lore.hex_of({4110.7, -660.86, -5145.48})
      map = Lore.map_zone(Lore.map_zone_of_world(426))
      assert hx in map.hexMinX..map.hexLimX
      assert hy in map.hexMinY..map.hexLimY
    end

    test "hex groups are groups of hexes" do
      groups = Lore.hex_groups(Lore.map_zone_of_world(426))
      assert map_size(groups) > 0
      assert Enum.all?(groups, fn {_id, hexes} -> hexes != [] end)
    end
  end
end
