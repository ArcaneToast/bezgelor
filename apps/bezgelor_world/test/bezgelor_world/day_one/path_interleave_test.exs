defmodule BezgelorWorld.DayOne.PathInterleaveTest do
  @moduledoc """
  The path interleave mode of the day-one bot: parsing the setting, when a path mission is due, the time slice,
  and that an unset mode changes nothing.
  """
  use ExUnit.Case, async: true

  @moduletag :no_client_data

  alias BezgelorWorld.DayOne.{PathInterleave, Report}

  describe "parse/1" do
    test "unset or empty is off" do
      assert PathInterleave.parse(nil) == {:ok, nil}
      assert PathInterleave.parse("") == {:ok, nil}
      assert PathInterleave.parse("  ") == {:ok, nil}
    end

    test "turnin is every turn-in" do
      assert PathInterleave.parse("turnin") == {:ok, 1}
      assert PathInterleave.parse(" TurnIn ") == {:ok, 1}
    end

    test "a whole number is every N turn-ins" do
      assert PathInterleave.parse("1") == {:ok, 1}
      assert PathInterleave.parse("3") == {:ok, 3}
    end

    test "anything else is refused" do
      for bad <- ["0", "-2", "often", "1.5", "2x"], do: assert(PathInterleave.parse(bad) == :error)
    end
  end

  describe "due?/2" do
    test "turnin (N = 1) is due after one turn-in, not before" do
      refute PathInterleave.due?(1, 0)
      assert PathInterleave.due?(1, 1)
    end

    test "N = 3 is due at the third turn-in" do
      refute PathInterleave.due?(3, 0)
      refute PathInterleave.due?(3, 2)
      assert PathInterleave.due?(3, 3)
      assert PathInterleave.due?(3, 4)
    end

    test "unset is never due, however many quests were handed in" do
      refute PathInterleave.due?(nil, 0)
      refute PathInterleave.due?(nil, 1_000)
    end
  end

  describe "the time slice" do
    test "ends after the slice, never past the run's deadline" do
      assert PathInterleave.slice_until(1_000, 300, 10_000_000) == 301_000
      assert PathInterleave.slice_until(1_000, 300, 50_000) == 50_000
    end

    test "caps a time, and leaves it alone when there is no slice" do
      assert PathInterleave.cap(500, 400) == 400
      assert PathInterleave.cap(300, 400) == 300
      assert PathInterleave.cap(500, nil) == 500
    end

    test "the default is five minutes" do
      assert PathInterleave.default_slice_s() == 300
    end
  end

  describe "unset leaves the plan unchanged" do
    test "a new report has no interleave counters" do
      counters = Report.new(%{}).counters
      refute Map.has_key?(counters, :path_interleave_fired)
      refute Map.has_key?(counters, :path_interleave_none)
      assert counters.path_missions_tried == 0
    end
  end
end
