defmodule BezgelorWorld.DayOne.LanesTest do
  @moduledoc """
  The lanes of a parallel day-one run: the list, the creation rows, and the isolation of the bots
  (one lane that cannot be created or whose bot crashes records its own failure and the others play on).
  """
  use ExUnit.Case, async: false

  @moduletag :no_client_data

  import ExUnit.CaptureLog
  alias BezgelorWorld.DayOne.Lanes

  defp lane(faction, class, race, mode \\ "strict"),
    do: %{faction_name: faction, class_name: class, race_name: race, mode: mode}

  describe "parse/2" do
    test "faction/class/race with an optional mode" do
      assert {:ok, [a, b]} = Lanes.parse("exile/warrior/human, dominion/engineer/chua/fast", "strict")
      assert a == lane("exile", "warrior", "human", "strict")
      assert b == lane("dominion", "engineer", "chua", "fast")
    end

    test "errors for a missing, empty or malformed list" do
      assert {:error, _} = Lanes.parse(nil, "strict")
      assert {:error, _} = Lanes.parse(" , ", "strict")
      assert {:error, msg} = Lanes.parse("exile/warrior", "strict")
      assert msg =~ "bad DAY_ONE_LANES entry"
    end

    test "a segment entry carries its own start and end level, separated by |" do
      text = "exile/spellslinger/human/strict/6-9/51:4107.234,-1057.083,-4062.268:6|exile/spellslinger/human/strict/9-12/51:4587.5,-1109.6,-4053.0:9"
      assert {:ok, [a, b]} = Lanes.parse(text, "strict")
      assert a.target == 9 and b.target == 12
      assert a.start_at == {51, {4107.234, -1057.083, -4062.268}, 6}
      assert b.start_at == {51, {4587.5, -1109.6, -4053.0}, 9}
      assert Lanes.name(a) == "exile-human-spellslinger-strict-6-9"
      assert Lanes.name(a) != Lanes.name(b)
    end

    test "a malformed segment entry is an error" do
      assert {:error, msg} = Lanes.parse("exile/spellslinger/human/strict/6-x/51:1,2,3:6", "strict")
      assert msg =~ "bad DAY_ONE_LANES entry"
      assert {:error, _} = Lanes.parse("exile/spellslinger/human/strict/6-9/51:1,2:6", "strict")
    end

    test "an entry may end with path=NAME (or a number); without it there is no :path" do
      text =
        "exile/medic/human/strict/path=settler, dominion/medic/chua/path=2, exile/medic/human/fast/path=explorer, exile/medic/aurin/path=soldier"

      assert {:ok, [a, b, c, d]} = Lanes.parse(text, "strict")
      assert a == Map.put(lane("exile", "medic", "human"), :path, 1)
      assert b == Map.put(lane("dominion", "medic", "chua"), :path, 2)
      assert c.path == 3 and c.mode == "fast"
      assert d.path == 0
      assert {:ok, [plain]} = Lanes.parse("exile/medic/human", "strict")
      refute Map.has_key?(plain, :path)
    end

    test "a segment entry takes a path too" do
      text = "exile/medic/human/strict/15-22/51:1.5,2.5,3.5:15/path=scientist"
      assert {:ok, [l]} = Lanes.parse(text, "strict")
      assert l.path == 2 and l.target == 22 and l.start_at == {51, {1.5, 2.5, 3.5}, 15}
      assert Lanes.name(l) == "exile-human-medic-strict-scientist-15-22"
    end

    test "a bad path is an error" do
      assert {:error, msg} = Lanes.parse("exile/medic/human/strict/path=druid", "strict")
      assert msg =~ "bad DAY_ONE_LANES entry"
      assert {:error, _} = Lanes.parse("exile/medic/human/path=4", "strict")
      assert {:error, _} = Lanes.parse("exile/medic/path=settler", "strict")
    end

    test "name/1 adds the path unless it is Soldier" do
      assert Lanes.name(Map.put(lane("exile", "medic", "human"), :path, 1)) == "exile-human-medic-strict-settler"
      assert Lanes.name(Map.put(lane("exile", "medic", "human"), :path, 0)) == "exile-human-medic-strict"
    end

    test "name/1 is faction-race-class-mode" do
      assert Lanes.name(lane("exile", "warrior", "human")) == "exile-human-warrior-strict"
    end
  end

  describe "kill drill" do
    test "kill_after/2 reads name@seconds entries" do
      spec = "exile-aurin-esper-strict@600, dominion-human-medic-strict@12.5"
      assert Lanes.kill_after(spec, "exile-aurin-esper-strict") == 600.0
      assert Lanes.kill_after(spec, "dominion-human-medic-strict") == 12.5
      assert Lanes.kill_after(spec, "exile-human-warrior-strict") == nil
      assert Lanes.kill_after(nil, "x") == nil
      assert Lanes.kill_after("x@soon", "x") == nil
    end
  end

  describe "pick_creation/5" do
    # class 5 stalker, faction 167 Exile, start 3 Veteran: Human (1), Aurin (4) and Mordesh (16) have a row; Granok (3) does not.
    @rows [
      %{id: 30, classId: 5, factionId: 167, characterCreationStartEnum: 3, sex: 0, raceId: 4},
      %{id: 10, classId: 5, factionId: 167, characterCreationStartEnum: 3, sex: 0, raceId: 1},
      %{id: 11, classId: 5, factionId: 167, characterCreationStartEnum: 3, sex: 1, raceId: 3},
      %{id: 12, classId: 5, factionId: 167, characterCreationStartEnum: 4, sex: 0, raceId: 3},
      %{id: 13, classId: 5, factionId: 167, characterCreationStartEnum: 3, sex: 0, raceId: 3, enabled: false},
      %{id: 20, classId: 1, factionId: 167, characterCreationStartEnum: 3, sex: 0, raceId: 3}
    ]

    test "the row of the wanted race" do
      assert {:ok, {10, 1}} = Lanes.pick_creation(@rows, 5, 167, 3, 1)
      assert {:ok, {30, 4}} = Lanes.pick_creation(@rows, 5, 167, 3, 4)
    end

    test "no row of the wanted race is an error naming the race, not another race's row" do
      assert {:error, msg} = Lanes.pick_creation(@rows, 5, 167, 3, 3)
      assert msg =~ "no CharacterCreation row of race 3 for class 5, faction 167, start 3"
    end

    test "no row for the class at all" do
      assert {:error, msg} = Lanes.pick_creation(@rows, 2, 167, 3, 1)
      assert msg =~ "no CharacterCreation row for class 2"
    end
  end

  describe "run_all/4" do
    @describetag :tmp_dir

    defp prepare_ok(lane), do: %{name: Lanes.name(lane)}

    test "one lane that cannot be created and one whose bot crashes do not stop the others", %{tmp_dir: dir} do
      test_pid = self()
      good1 = lane("exile", "warrior", "human")
      no_row = lane("exile", "stalker", "granok")
      crashing = lane("dominion", "medic", "mechari")
      good2 = lane("dominion", "engineer", "chua")

      prepare = fn l ->
        if l == no_row,
          do: raise("no CharacterCreation row of race 3 for class 5, faction 167, start 3"),
          else: prepare_ok(l)
      end

      play = fn l, config ->
        send(test_pid, {:started, l.class_name, System.monotonic_time(:millisecond)})

        cond do
          l == crashing ->
            # The bot had written progress before it died.
            File.write!(Path.join(dir, "#{config.name}.progress.json"), ~s({"level": 6, "deaths": 2, "blockers": []}))
            raise "bot exploded"

          true ->
            Process.sleep(200)
            %{character: %{id: 1, level: 15}, blockers: [], lane: l.class_name}
        end
      end

      log =
        capture_log(fn -> send(test_pid, {:results, Lanes.run_all([good1, no_row, crashing, good2], prepare, play, dir: dir, stagger_s: 0.1)}) end)

      assert log =~ "bot exploded"
      assert_received {:results, [r1, r2, r3, r4]}

      # The good lanes finished with their reports.
      assert %{status: :ok, report: %{lane: "warrior"}, error: nil} = r1
      assert %{status: :ok, report: %{lane: "engineer"}} = r4

      # The lane without a creation row failed at once, with a clear error of its own.
      assert %{status: :error, error: error2, name: "exile-granok-stalker-strict"} = r2
      assert error2 =~ "no CharacterCreation row of race 3"
      refute_received {:started, "stalker", _}

      json = dir |> Path.join("exile-granok-stalker-strict.json") |> File.read!() |> Jason.decode!()
      assert json["result"] == "error"
      assert [%{"kind" => "lane_failed", "detail" => detail}] = json["blockers"]
      assert detail =~ "no CharacterCreation row"
      assert File.exists?(Path.join(dir, "exile-granok-stalker-strict.md"))
      progress = dir |> Path.join("exile-granok-stalker-strict.progress.json") |> File.read!() |> Jason.decode!()
      assert progress["state"] == "error"
      assert progress["error"] =~ "no CharacterCreation row"

      # The crashing bot recorded its error in its own files and kept the progress it had written.
      assert %{status: :error, error: error3} = r3
      assert error3 =~ "bot exploded"
      crashed = dir |> Path.join("dominion-mechari-medic-strict.progress.json") |> File.read!() |> Jason.decode!()
      assert crashed["state"] == "error"
      assert crashed["level"] == 6
      assert crashed["deaths"] == 2
      assert [%{"kind" => "lane_failed"}] = crashed["blockers"]

      # The others have no failure files.
      refute File.exists?(Path.join(dir, "exile-human-warrior-strict.json"))
      refute File.exists?(Path.join(dir, "dominion-chua-engineer-strict.json"))
    end

    test "the bots start stagger_s apart, in order, and a lane that failed to prepare takes no slot", %{tmp_dir: dir} do
      test_pid = self()
      lanes = [lane("exile", "warrior", "human"), lane("exile", "stalker", "granok"), lane("exile", "esper", "aurin"), lane("exile", "medic", "mordesh")]
      prepare = fn l -> if l.class_name == "stalker", do: {:error, "no row"}, else: prepare_ok(l) end

      play = fn l, _config ->
        send(test_pid, {:started, l.class_name, System.monotonic_time(:millisecond)})
        %{character: %{id: 1}, blockers: []}
      end

      results = Lanes.run_all(lanes, prepare, play, dir: dir, stagger_s: 0.15)
      assert Enum.map(results, & &1.status) == [:ok, :error, :ok, :ok]

      assert_received {:started, "warrior", t0}
      assert_received {:started, "esper", t1}
      assert_received {:started, "medic", t2}
      assert t1 - t0 >= 140
      assert t2 - t1 >= 140
      # Not 300 ms after the first: the failed lane did not push the esper back.
      assert t1 - t0 < 290
    end

    test "a bot killed from outside (DAY_ONE_KILL) fails alone", %{tmp_dir: dir} do
      test_pid = self()
      a = lane("exile", "warrior", "human")
      b = lane("exile", "esper", "aurin")

      play = fn l, _config ->
        if l == a do
          Lanes.kill_me_after(0.05)
          Process.sleep(5_000)
        end

        Process.sleep(300)
        %{character: %{id: 2}, blockers: []}
      end

      _log = capture_log(fn -> send(test_pid, {:r, Lanes.run_all([a, b], &prepare_ok/1, play, dir: dir, stagger_s: 0.0)}) end)
      assert_received {:r, [%{status: :error, error: error}, %{status: :ok}]}
      assert error =~ "killed"
      assert File.exists?(Path.join(dir, "exile-human-warrior-strict.json"))
    end

    test "a bot that exits is isolated like one that raises", %{tmp_dir: dir} do
      test_pid = self()
      a = lane("exile", "warrior", "human")
      b = lane("exile", "esper", "aurin")

      play = fn l, _config ->
        if l == a, do: exit(:killed_by_test)
        send(test_pid, :b_played)
        %{character: %{id: 2}, blockers: []}
      end

      _log = capture_log(fn -> send(test_pid, {:r, Lanes.run_all([a, b], &prepare_ok/1, play, dir: dir, stagger_s: 0.0)}) end)
      assert_received {:r, [%{status: :error, error: error}, %{status: :ok}]}
      assert error =~ "killed_by_test"
      assert_received :b_played
    end
  end
end
