defmodule BezgelorWorld.DayOne.UnitRetryTest do
  @moduledoc """
  The day-one bot's record of the units it used for an objective (`BezgelorWorld.DayOne.Bot.used_entry/4`
  and `used_window/2`): a credited use holds the unit for its respawn period, as the server's own record
  does; a use that moved nothing (an interrupted or refused press, a cast that hit nothing) holds it only
  briefly, so the unit is tried again, and after the second miss in a row it waits out its respawn period
  too. Also the verdict on a fight that did no damage (`futile_verdict/2`): only a fight in reach with
  casts proves that the target can't be hurt.
  """
  use ExUnit.Case, async: true

  alias BezgelorWorld.DayOne.Bot

  @respawn 300_000

  describe "used units" do
    test "a credited use holds the unit for its respawn period" do
      entry = Bot.used_entry(nil, 11_251, true, 1_000)

      assert entry == {1_000, 11_251, 0}
      assert Bot.used_window(entry, @respawn) == @respawn
    end

    test "a use that moved nothing holds the unit briefly" do
      entry = Bot.used_entry(nil, 26_417, false, 1_000)

      assert entry == {1_000, 26_417, 1}
      assert Bot.used_window(entry, @respawn) < 30_000
    end

    test "a second miss in a row holds the unit for its respawn period" do
      first = Bot.used_entry(nil, 26_417, false, 1_000)
      second = Bot.used_entry(first, 26_417, false, 20_000)

      assert second == {20_000, 26_417, 2}
      assert Bot.used_window(second, @respawn) == @respawn
    end

    test "a credited use after a miss starts the count again" do
      missed = Bot.used_entry(nil, 17_371, false, 1_000)
      credited = Bot.used_entry(missed, 17_371, true, 20_000)

      assert credited == {20_000, 17_371, 0}
      assert Bot.used_window(credited, :infinity) == :infinity
    end

    test "a unit with no respawn period stays used after a credited use, not after one miss" do
      assert Bot.used_window(Bot.used_entry(nil, 1, true, 0), :infinity) == :infinity
      assert is_integer(Bot.used_window(Bot.used_entry(nil, 1, false, 0), :infinity))
    end
  end

  describe "a fight that did no damage" do
    test "in reach for the whole window with casts: the target can't be hurt" do
      assert Bot.futile_verdict(10, 10_000) == :futile
    end

    test "out of reach for part of the window: unproven (a patrol the bot never caught up with)" do
      assert Bot.futile_verdict(10, 2_000) == :unproven
    end

    test "hardly a cast: unproven" do
      assert Bot.futile_verdict(1, 10_000) == :unproven
      assert Bot.futile_verdict(2, 10_000) == :unproven
    end
  end
end
