defmodule BezgelorCore.TimeScaleTest do
  # Changes the application environment: not async.
  use ExUnit.Case, async: false

  alias BezgelorCore.TimeScale

  setup do
    on_exit(fn -> TimeScale.put_factor!(1) end)
    :ok
  end

  describe "off by default" do
    test "the factor is 1 in the test config, and a scale of 1 changes nothing" do
      assert TimeScale.factor() == 1
      assert TimeScale.scale_ms(:respawn, 300_000) == 300_000
    end

    test "the release config never sets or reads the scale" do
      for file <- ["config/runtime.exs", "config/prod.exs", "config/dev.exs", "config/config.exs"] do
        text = File.read!(Path.expand("../../../" <> file, __DIR__))

        for needle <- ["time_scale", "TimeScale", "DAY_ONE_TIME_SCALE"] do
          refute text =~ needle, "#{file} mentions #{needle}"
        end
      end
    end
  end

  describe "scale_ms/2 when on" do
    test "divides a positive delay by the factor, never below 1 ms" do
      TimeScale.put_factor!(10)
      assert TimeScale.factor() == 10
      assert TimeScale.scale_ms(:respawn, 300_000) == 30_000
      assert TimeScale.scale_ms(:respawn, 15) == 2
      assert TimeScale.scale_ms(:respawn, 1) == 1
    end

    test "rounds to the nearest millisecond" do
      TimeScale.put_factor!(3)
      assert TimeScale.scale_ms(:respawn, 10) == 3
      assert TimeScale.scale_ms(:respawn, 11) == 4
    end

    test "passes nil, zero, negative and non-integer values through unchanged" do
      TimeScale.put_factor!(10)
      assert TimeScale.scale_ms(:respawn, nil) == nil
      assert TimeScale.scale_ms(:respawn, 0) == 0
      assert TimeScale.scale_ms(:respawn, -5) == -5
      assert TimeScale.scale_ms(:respawn, 1.5) == 1.5
    end

    test "rejects a name that is not whitelisted" do
      TimeScale.put_factor!(10)
      assert_raise ArgumentError, ~r/unknown time scale :cast/, fn -> TimeScale.scale_ms(:cast, 1_000) end
    end
  end

  describe "put_factor!/1" do
    test "rejects a factor below 1 and anything that is not a number" do
      for bad <- [0, 0.5, -2, "10", nil, :ten] do
        assert_raise ArgumentError, fn -> TimeScale.put_factor!(bad) end
      end

      assert TimeScale.factor() == 1
    end

    test "accepts 1 and any larger number" do
      assert :ok = TimeScale.put_factor!(1)
      assert :ok = TimeScale.put_factor!(2.5)
      assert TimeScale.factor() == 2.5
    end
  end

  describe "parse/1 (DAY_ONE_TIME_SCALE)" do
    test "reads a whole or fractional number of at least 1" do
      assert TimeScale.parse("10") == {:ok, 10}
      assert TimeScale.parse(" 4 ") == {:ok, 4}
      assert TimeScale.parse("2.5") == {:ok, 2.5}
      assert TimeScale.parse("1") == {:ok, 1}
    end

    test "refuses anything else" do
      for bad <- ["0", "0.5", "-3", "ten", "", "10x"] do
        assert TimeScale.parse(bad) == :error, "accepted #{inspect(bad)}"
      end
    end
  end
end
