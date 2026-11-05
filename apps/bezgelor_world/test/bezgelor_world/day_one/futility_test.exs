defmodule BezgelorWorld.DayOne.FutilityTest do
  @moduledoc """
  The day-one bot's fight futility, judged against the target's maximum health, and its choice of
  attackers to clear. Drill 20261105T120747-03194d17 (d06, quest 8817): the bot fought Victor Lazarin
  (24937, level 50, 99,962,687 health) for 60 s at a time, 18 times, dealing about 0.01% a fight. The
  old rule ("no health change for 10 s") never fired, since his health moved every second.
  """
  use ExUnit.Case, async: true

  alias BezgelorWorld.DayOne.Bot

  @window 10_000

  describe "futile_step/5" do
    test "a 100 M-health giver that loses 12,609 in a minute is futile after the window" do
      max = 99_962_687
      # Each second he loses a few hundred; the window starts at 99,962,687 and ends after 10 s.
      {verdict, anchor, since} =
        Enum.reduce(1..10, {:continue, max, 0}, fn sec, {_, anchor, since} ->
          Bot.futile_step(anchor, since, max - sec * 210, max, sec * 1_000)
        end)

      assert {:continue, _, _} = {verdict, anchor, since}

      assert {:futile, _, _} = Bot.futile_step(anchor, since, max - 12_609, max, 10_001 + 1_000)
    end

    test "a normal creature hit for more than 1% of its health restarts the window" do
      # 15,304 health; 400 damage is 2.6%, a window that is not futile.
      assert {:continue, 14_904, 5_000} = Bot.futile_step(15_304, 0, 14_904, 15_304, 5_000)
      refute match?({:futile, _, _}, Bot.futile_step(15_304, 0, 14_904, 15_304, 10_500))
    end

    test "no change for longer than the window is futile, as before" do
      assert {:futile, 15_304, 0} = Bot.futile_step(15_304, 0, 15_304, 15_304, 10_001)
      assert {:continue, 15_304, 0} = Bot.futile_step(15_304, 0, 15_304, 15_304, 9_000)
    end

    test "a small change below 1% keeps the window; a heal above it restarts it" do
      # 1% of 15,304 is 153 (rounded): 100 damage keeps the window, 200 healing restarts it.
      assert {:continue, 15_304, 0} = Bot.futile_step(15_304, 0, 15_204, 15_304, 5_000)
      assert {:continue, 15_504, 6_000} = Bot.futile_step(15_304, 0, 15_504, 15_304, 6_000)
    end

    test "an unknown maximum falls back to any change restarting the window" do
      assert {:continue, 900, 4_000} = Bot.futile_step(1_000, 0, 900, 0, 4_000)
      assert {:futile, _, _} = Bot.futile_step(1_000, 0, 1_000, 0, 10_001)
    end
  end

  describe "outclassed?/2" do
    test "a creature ten or more levels above the bot is outclassed" do
      # Victor Lazarin, level 50, against a level 25 bot.
      assert Bot.outclassed?(50, 25)
      assert Bot.outclassed?(35, 25)
    end

    test "a creature under ten levels above is fought as before" do
      refute Bot.outclassed?(34, 25)
      refute Bot.outclassed?(20, 25)
    end

    test "an unknown level is not outclassed" do
      refute Bot.outclassed?(nil, 25)
      refute Bot.outclassed?(50, nil)
    end
  end
end
