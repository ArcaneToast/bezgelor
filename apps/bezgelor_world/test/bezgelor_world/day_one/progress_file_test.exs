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
end
