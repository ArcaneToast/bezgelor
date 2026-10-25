defmodule BezgelorWorld.DayOne.WalkMetresTest do
  @moduledoc """
  The day-one bot's walking counters (`BezgelorWorld.DayOne.Report.walk/5`): metres walked and the
  straight-line distance of each waypoint, in total, per quest (nil when none) and per level, written
  to the report's JSON and markdown.
  """
  use ExUnit.Case, async: true

  alias BezgelorWorld.DayOne.Report

  defp report do
    Report.new(%{})
    |> Report.quest(101, :accepted, %{title: "A", level: 3})
    |> Report.walk(101, 3, 1.2, 0.0)
    |> Report.walk(101, 3, 1.2, 0.0)
    |> Report.walk(101, 3, 0.0, 2.4)
    |> Report.walk(nil, 4, 5.0, 0.0)
    |> Report.walk(nil, 4, 0.0, 5.0)
    |> Report.walk(nil, 4, 0.0, 0.0)
  end

  test "walk/5 adds the totals to the counters and the figures to the quest and the level" do
    r = report()

    assert_in_delta r.counters[:metres_walked], 7.4, 1.0e-9
    assert_in_delta r.counters[:metres_straight], 7.4, 1.0e-9
    assert {m, st} = r.walk.quests[101]
    assert_in_delta m, 2.4, 1.0e-9
    assert_in_delta st, 2.4, 1.0e-9
    assert {5.0, 5.0} = r.walk.quests[nil]
    assert {m3, _} = r.walk.levels[3]
    assert_in_delta m3, 2.4, 1.0e-9
  end

  test "the JSON map lists the walk by quest and by level with the route ratio, busiest first" do
    map = report() |> Report.to_map()

    assert %{"metres_walked" => walked, "metres_straight" => straight} = map["counters"]
    assert_in_delta walked, 7.4, 1.0e-9
    assert_in_delta straight, 7.4, 1.0e-9

    assert [first | _] = map["walk"]["quests"]
    assert first["quest"] == nil
    assert first["metres"] == 5.0
    assert first["ratio"] == 1.0

    quest_101 = Enum.find(map["walk"]["quests"], &(&1["quest"] == 101))
    assert quest_101["metres"] == 2.4
    assert quest_101["straight_m"] == 2.4

    assert [%{"level" => 4} | _] = map["walk"]["levels"]
  end

  test "a waypoint with no straight-line distance has no ratio" do
    r = Report.new(%{}) |> Report.walk(7, 2, 3.0, 0.0)
    assert [%{"ratio" => nil, "straight_m" => straight}] = Report.to_map(r)["walk"]["quests"]
    assert straight == 0.0
  end

  test "the markdown reports the walk and the ratio" do
    md = report() |> Report.markdown()

    assert md =~ "## Walking"
    assert md =~ "Metres walked 7.4"
    assert md =~ "| 4 | 5.0 | 5.0 | 1.0 |"
    assert md =~ "| none | 5.0 | 5.0 | 1.0 |"
  end
end
