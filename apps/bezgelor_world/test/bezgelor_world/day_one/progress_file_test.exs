defmodule BezgelorWorld.DayOne.ProgressFileTest do
  @moduledoc """
  The live progress file of a bot: when a write is due (the heartbeat) and that it is written whole.
  """
  use ExUnit.Case, async: true

  @moduletag :no_client_data

  alias BezgelorWorld.DayOne.ProgressFile

  test "the first write is always due, even at a negative monotonic time" do
    assert ProgressFile.due?(nil, -5_000_000)
    assert ProgressFile.due?(nil, 0)
  end

  test "a write is due once the interval has passed since the last one, not before" do
    interval = ProgressFile.interval_ms()
    refute ProgressFile.due?(-1_000, -1_000 + interval - 1)
    assert ProgressFile.due?(-1_000, -1_000 + interval)
    assert ProgressFile.due?(5_000, 5_000 + 3 * interval)
  end

  test "write creates the directory, leaves no temporary file and replaces an older file" do
    dir = Path.join(System.tmp_dir!(), "progress_file_test_#{System.unique_integer([:positive])}")
    path = Path.join([dir, "nested", "lane.progress.json"])
    on_exit(fn -> File.rm_rf!(dir) end)

    assert :ok = ProgressFile.write(path, %{level: 6, deaths: 0})
    assert :ok = ProgressFile.write(path, %{level: 7, deaths: 1})

    assert path |> File.read!() |> Jason.decode!() == %{"level" => 7, "deaths" => 1}
    assert File.ls!(Path.dirname(path)) == ["lane.progress.json"]
  end

  test "write reports :error instead of raising when the path cannot be written" do
    assert :error = ProgressFile.write("/proc/no/such/dir/lane.progress.json", %{level: 1})
  end

  describe "active_quests/3" do
    @lookup %{
      1 => {"Cleanup", [{10, "Kill 5 pests", 5}, {11, "Report back", 1}]},
      2 => {"Other", [{20, "Collect", 3}]}
    }
    defp lookup(id), do: @lookup[id]

    test "keeps accepted quests only, lowest id first, with open objectives and their progress" do
      quests = %{
        3 => %{id: 3, state: 9, objectives: []},
        2 => %{id: 2, state: 1, objectives: [1]},
        1 => %{id: 1, state: 1, objectives: [5, 0]}
      }

      assert [
               %{id: 1, name: "Cleanup", objectives: [%{id: 11, text: "Report back", progress: 0, needed: 1}]},
               %{id: 2, name: "Other", objectives: [%{id: 20, progress: 1, needed: 3}]}
             ] = ProgressFile.active_quests(quests, 1, &lookup/1)
    end

    test "caps at 12 and survives an unknown quest" do
      quests = Map.new(1..20, &{&1, %{id: &1, state: 1, objectives: []}})
      list = ProgressFile.active_quests(quests, 1, &lookup/1)
      assert length(list) == 12
      assert Enum.at(list, 5) == %{id: 6, name: nil, objectives: []}
    end

    test "the encoded file stays small with 12 quests" do
      quests = Map.new(1..12, &{&1, %{id: &1, state: 1, objectives: [0]}})
      lookup = fn _ -> {String.duplicate("n", 60), [{1, String.duplicate("t", 120), 5}]} end
      assert byte_size(Jason.encode!(ProgressFile.active_quests(quests, 1, lookup))) < 4096
    end
  end

  test "target and position are rounded and omitted when unknown" do
    assert ProgressFile.target(nil, nil) == nil
    assert ProgressFile.target(7, nil) == %{quest: 7}

    assert ProgressFile.target(7, {426, {1.4, 2.6, 3.5}, []}) ==
             %{quest: 7, to: %{world: 426, x: 1, y: 3, z: 4}}

    assert ProgressFile.position(426, {1.4, 2.6, -3.5}) == %{world: 426, x: 1, y: 3, z: -4}
  end
end
