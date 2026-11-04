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

  describe "path missions and instances" do
    @m1 %{id: 11, pathMissionTypeEnum: 0, objectId: 5}
    @m2 %{id: 12, pathMissionTypeEnum: 4, objectId: 6}
    @m3 %{id: 13, pathMissionTypeEnum: 20, objectId: 7}

    test "a new report carries every path counter at 0, so none tried is told from not recorded" do
      c = Report.new(%{}).counters

      for k <- ~w(path_missions_offered path_missions_tried path_missions_completed path_missions_stuck
                  path_missions_unsupported side_content_checks side_content_foreign_world path_no_episode)a do
        assert c[k] == 0, "#{k}"
      end
    end

    test "path_offered/4 counts each mission id once and keeps the episodes seen" do
      r =
        Report.new(%{})
        |> Report.path_offered(40, 322, [@m1, @m2])
        |> Report.path_offered(40, 322, [@m1, @m2])
        |> Report.path_offered(51, 973, [@m3])

      assert r.counters[:path_missions_offered] == 3
      assert r.paths.episodes == [40, 51]
    end

    test "path_result/3 counts each outcome and the JSON lists the missions by id with their result" do
      r =
        Report.new(%{})
        |> Report.path_offered(40, 322, [@m1, @m2, @m3])
        |> Report.path_result(@m1, :tried)
        |> Report.path_result(@m1, :completed)
        |> Report.path_result(@m2, :tried)
        |> Report.path_result(@m2, :stuck)
        |> Report.path_result(@m3, :tried)
        |> Report.path_result(@m3, :unsupported)

      assert %{
               path_missions_offered: 3,
               path_missions_tried: 3,
               path_missions_completed: 1,
               path_missions_stuck: 1,
               path_missions_unsupported: 1
             } = r.counters

      json = r |> Report.to_map() |> Jason.encode!() |> Jason.decode!()
      assert json["paths"]["episodes"] == [40]

      assert [
               %{"id" => 11, "episode" => 40, "zone" => 322, "type" => 0, "result" => "completed"},
               %{"id" => 12, "result" => "stuck"},
               %{"id" => 13, "type" => 20, "result" => "unsupported"}
             ] = json["paths"]["missions"]

      assert json["counters"]["path_missions_completed"] == 1
    end

    test "a mission tried without having been offered still gets a row" do
      r = Report.new(%{}) |> Report.path_result(@m1, :tried)
      assert [%{"id" => 11, "result" => :tried, "episode" => nil}] = Report.to_map(r)["paths"]["missions"]
    end

    test "worlds outside config.worlds are instances, in the JSON and the markdown" do
      r =
        Report.new(%{worlds: [51, 426]})
        |> Report.world(426, 1.0, 3)
        |> Report.world(51, 5.0, 15)
        |> Report.world(1138, 884.0, 16)
        |> Report.world(51, 965.0, 16)
        |> Report.world(1232, 2870.0, 18)

      assert Enum.map(r.worlds, & &1.world_id) == [426, 51, 1138, 51, 1232]

      assert [%{"world_id" => 1138, "at_s" => 884.0, "level" => 16}, %{"world_id" => 1232}] =
               Report.to_map(r)["instances"]

      assert Report.markdown(r) =~ "Instances entered: world 1138 at 884.0 s (level 16), world 1232"
    end

    test "a run with no config.worlds lists no instances" do
      r = Report.new(%{}) |> Report.world(51, 5.0, 15)
      assert Report.to_map(r)["instances"] == []
      assert Report.markdown(r) =~ "Instances entered: none"
    end
  end
end
