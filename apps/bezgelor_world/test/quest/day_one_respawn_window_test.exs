defmodule BezgelorWorld.Quest.DayOneRespawnWindowTest do
  @moduledoc """
  The day-one bot's respawn window (`BezgelorWorld.DayOne.Knowledge.window_of/1`, read by
  `respawn_window/2`) and a used unit's reuse window follow the test-only time scale: a scaled
  run waits the scaled respawn, not the unscaled one. Off, the windows are the unscaled ones.
  """
  # Changes the application environment: not async.
  use ExUnit.Case, async: false

  alias BezgelorWorld.DayOne.Knowledge

  setup do
    on_exit(fn -> BezgelorCore.TimeScale.put_factor!(1) end)
    :ok
  end

  # A spawn record as `Knowledge.spawns/1` gives it: the placeholder respawn (300 s) of a
  # creature of the given difficulty, or a spawn's own respawn time.
  defp spawn(difficulty_id, respawn_ms), do: {1, %{difficulty_id: difficulty_id, respawn_ms: respawn_ms}}

  describe "window_of/1 (the bot's wait for a respawn)" do
    test "off: a difficulty-6 elite's placeholder waits out the top of its range, 360 s" do
      assert Knowledge.window_of([spawn(6, 300_000)]) == 360_000
    end

    test "off: a solo trash placeholder waits out 75 s, a spawn's own timer is capped at 90 s, a shorter one kept" do
      assert Knowledge.window_of([spawn(1, 300_000), spawn(1, 60_000)]) == 75_000
      assert Knowledge.window_of([spawn(1, 60_000)]) == 60_000
      assert Knowledge.window_of([spawn(nil, 120_000)]) == 90_000
    end

    test "off: no timer, no window" do
      assert Knowledge.window_of([]) == 0
      assert Knowledge.window_of([spawn(nil, 0)]) == 0
    end

    test "on (factor 10): the same windows, a tenth long" do
      BezgelorCore.TimeScale.put_factor!(10)
      assert Knowledge.window_of([spawn(6, 300_000)]) == 36_000
      assert Knowledge.window_of([spawn(1, 300_000), spawn(1, 60_000)]) == 7_500
      assert Knowledge.window_of([spawn(1, 60_000)]) == 6_000
      assert Knowledge.window_of([spawn(nil, 0)]) == 0
    end
  end

  describe "reuse_window_of/1 (a used unit's record)" do
    test "off: a placeholder spawn's record is its 300 s, a spawn's own time its own" do
      assert Knowledge.reuse_window_of([spawn(6, 300_000)]) == 300_000
      assert Knowledge.reuse_window_of([spawn(1, 60_000)]) == 60_000
      assert Knowledge.reuse_window_of([]) == 0
    end

    test "on (factor 10): the same records, a tenth long" do
      BezgelorCore.TimeScale.put_factor!(10)
      assert Knowledge.reuse_window_of([spawn(6, 300_000)]) == 30_000
      assert Knowledge.reuse_window_of([spawn(1, 60_000)]) == 6_000
    end
  end
end
