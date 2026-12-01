defmodule BezgelorWorld.ArboretumZoneTest do
  @moduledoc """
  "The Serum is the Life" (quest 6438, production reports 113, 148, 169): the quest can be taken only
  inside WorldZone 1477 (Exo-Lab 71: The Arboretum, prerequisite 14313 = InSubZone 1477). The Arboretum is a
  cavern below the terrain, a zone of Everstar Grove (1414) beside Elderoot Refuge (1416), the zone the
  terrain map gives at its quest giver. The client reports 1477 there; the server ignored the report
  (no marker of the cavern within 10 m of the giver, the nearest is 12.6 m away), and the player was
  refused with "a condition we don't fully understand yet". It also would have put the map's zone back
  at the next step.

  The map-dependent tests need the generated Eastern zone map (`BEZGELOR_TERRAIN_DIR`) and skip without it.
  """
  use ExUnit.Case, async: false

  alias BezgelorData.ZoneMap
  alias BezgelorProtocol.WorldZone
  alias BezgelorWorld.Spell.Prerequisite
  alias BezgelorWorld.Why.Prereq

  @world 990
  @arboretum 1477
  @elderoot 1416
  # Where players stood in reports 113, 148 and 169 (the giver stands at -173.3, -1119.0, -3176.2).
  @giver {-173.3, -1119.0, -3175.7}
  @report_113 {-174.1, -1118.9, -3174.0}
  # The forest above the cavern: Elderoot Refuge on the map, no interior marker anywhere near.
  @forest {650.4, -957.7, -3288.8}

  defp state(position, zone_id \\ @elderoot) do
    %{
      session_data: %{
        world_id: @world,
        entity: %{position: position},
        zone_id: zone_id,
        character_name: "Tester"
      }
    }
  end

  defp map? do
    # the data store loads in the application; wait for it
    ZoneMap.available?(@world)
  end

  @tag :terrain
  test "the map puts the giver in Elderoot Refuge, not in the Arboretum" do
    if map?() do
      assert {:ok, @elderoot} = ZoneMap.zone_at(@world, @giver)
    end
  end

  @tag :terrain
  test "the client's report of the Arboretum at the giver is taken, from any of the report positions" do
    if map?() do
      for position <- [@giver, @report_113, {-172.9, -1119.0, -3177.2}] do
        assert WorldZone.marker_here?(@world, @arboretum, position),
               "no marker evidence at #{inspect(position)}"

        after_report = WorldZone.reported(state(position), @elderoot, @arboretum)
        assert after_report.session_data.zone_id == @arboretum
      end
    end
  end

  @tag :terrain
  test "walking about in the cavern keeps the Arboretum, walking out of it gives the map's zone back" do
    if map?() do
      in_cavern = WorldZone.reported(state(@giver), @elderoot, @arboretum)
      assert in_cavern.session_data.zone_id == @arboretum

      stepped = WorldZone.moved(in_cavern, {-170.0, -1119.0, -3170.0})
      assert stepped.session_data.zone_id == @arboretum

      outside = WorldZone.moved(stepped, @forest)
      assert outside.session_data.zone_id == 1420
    end
  end

  @tag :terrain
  test "a claim of the Arboretum from the forest is still ignored" do
    if map?() do
      refute WorldZone.marker_here?(@world, @arboretum, @forest)
      after_report = WorldZone.reported(state(@forest, 1420), 1420, @arboretum)
      assert after_report.session_data.zone_id == 1420
    end
  end

  test "the quest's accept prerequisite holds in zone 1477 and not in 1416" do
    assert Prerequisite.met?(14_313, %{world_zone_id: @arboretum})
    refute Prerequisite.met?(14_313, %{world_zone_id: @elderoot})
  end

  test "/c why words an InSubZone failure instead of saying it does not understand" do
    assert [%{kind: :known, text: text}] = Prereq.explain(14_313, %{world_zone_id: @elderoot})
    assert text == "only in Exo-Lab 71: The Arboretum"
  end
end
