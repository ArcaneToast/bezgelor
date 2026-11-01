defmodule BezgelorWorld.DayOne.UnitRetryTest do
  @moduledoc """
  The day-one bot's record of the units it used for an objective (`BezgelorWorld.DayOne.Bot.used_entry/4`
  and `used_window/2`): a credited use holds the unit for its respawn period, as the server's own record
  does; a use that moved nothing (an interrupted or refused press, a cast that hit nothing) holds it only
  briefly, so the unit is tried again; after four misses in a row it cools down for two minutes, so a
  multi-unit objective keeps the units that have not yet credited. Also the verdict on a fight that did no damage (`futile_verdict/2`): only a fight in reach with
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

    # "Overload" (4489, four cannons): two of the four presses credited and two did not, so the
    # old rule (wait out the respawn after the second miss) left the bot with nothing to press.
    test "a unit keeps its attempts after a second and a third miss" do
      second = Enum.reduce(1..2, nil, fn i, acc -> Bot.used_entry(acc, 11_251, false, i * 20_000) end)
      third = Bot.used_entry(second, 11_251, false, 60_000)

      assert elem(third, 2) == 3
      assert Bot.used_window(third, @respawn) == 15_000
    end

    test "after the fourth miss in a row a unit cools down for seconds, not its respawn period" do
      fourth =
        Enum.reduce(1..4, nil, fn i, acc -> Bot.used_entry(acc, 11_251, false, i * 20_000) end)

      assert elem(fourth, 2) == 4
      assert Bot.used_window(fourth, @respawn) == 120_000
      assert Bot.used_window(fourth, :infinity) == 120_000
    end

    test "a unit that credits after a cool-down is held for its respawn period again" do
      cooled = Enum.reduce(1..4, nil, fn i, acc -> Bot.used_entry(acc, 11_251, false, i * 20_000) end)
      credited = Bot.used_entry(cooled, 11_251, true, 200_000)

      assert credited == {200_000, 11_251, 0}
      assert Bot.used_window(credited, @respawn) == @respawn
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

  describe "a press counts against a unit only when the server answered it" do
    test "a press the server answered while the bot was alive is a press" do
      assert Bot.press_answered?(true, 10, 11)
    end

    test "a press with no answer from the server is not a miss" do
      refute Bot.press_answered?(true, 10, 10)
    end

    test "a press sent while the bot was dead is not a miss, even when answered" do
      refute Bot.press_answered?(false, 10, 11)
    end
  end

  describe "a death takes back the misses just before it" do
    test "recent misses are forgiven; credited records and old misses stay" do
      used = %{
        1 => {100_000, 11_251, 2},
        2 => {100_000, 11_251, 0},
        3 => {1_000, 11_251, 4},
        4 => {150_000, 11_251, 1}
      }

      kept = Bot.forgive_recent_misses(used, 160_000)

      refute Map.has_key?(kept, 1)
      assert kept[2] == {100_000, 11_251, 0}
      assert kept[3] == {1_000, 11_251, 4}
      refute Map.has_key?(kept, 4)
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

  # "Fiery Distraction" 3886 (objective 5052, Burn 13623, 2/3, levelling drill of 2026-10-27): the bot
  # died during an attempt, and the attempts that followed ran while it lay dead (no press goes out,
  # 0 s each); three of them gave the objective up. An attempt the death cut short is not a try.
  describe "an attempt the bot's death cut short" do
    test "is not a try while the objective has few of them" do
      assert Bot.down_attempt?(true, 0)
      assert Bot.down_attempt?(true, 2)
    end

    test "counts as a try after three of them, so an objective that keeps killing the bot is given up" do
      refute Bot.down_attempt?(true, 3)
    end

    test "is a try when the bot was alive throughout" do
      refute Bot.down_attempt?(false, 0)
    end
  end
end

defmodule BezgelorWorld.DayOne.PressTraceTest do
  use ExUnit.Case, async: true

  alias BezgelorWorld.DayOne.Bot

  # The per-press line of a fight (DAY_ONE_TRACE): the state the target was in, whether it was
  # evading, how far it stood and whether the press hit it, for the 4987 "Site 14 Augmentor" fights.
  test "a press that hit a patrolling target, 2.4 m away" do
    line = Bot.press_trace(%{n: 1, ai_state: :patrol, distance: 2.4, spell4: 7267, hit?: true})

    assert line == "fight press 1: ai :patrol, evading? false, distance 2.4, spell4 7267, hit true"
  end

  test "a press at an evading target that nothing hit" do
    line = Bot.press_trace(%{n: 3, ai_state: :evade, distance: 49.0, spell4: nil, hit?: false})

    assert line == "fight press 3: ai :evade, evading? true, distance 49.0, spell4 none, hit false"
  end

  test "a press with no target left has no distance" do
    line = Bot.press_trace(%{n: 2, ai_state: nil, distance: nil, spell4: 5960, hit?: false})

    assert line =~ "distance ?"
  end
end

defmodule BezgelorWorld.DayOne.PressReachTest do
  use ExUnit.Case, async: true

  alias BezgelorWorld.DayOne.Bot

  # A press at a fight's target is made only within reach; out of reach the bot chases (4987: the
  # Augmentor fights began 40 to 110 m off and every press of them was made out of range).
  test "a target beside the bot is pressed" do
    assert Bot.press_ready?({0.0, 0.0, 0.0}, {2.5, 0.0, 0.0})
  end

  test "the reach boundary counts as in reach" do
    assert Bot.press_ready?({0.0, 0.0, 0.0}, {5.0, 0.0, 0.0})
    refute Bot.press_ready?({0.0, 0.0, 0.0}, {5.1, 0.0, 0.0})
  end

  test "a target 107 m off is chased, not pressed" do
    refute Bot.press_ready?({0.0, 0.0, 0.0}, {0.0, 0.0, 107.0})
  end
end

defmodule BezgelorWorld.DayOne.RangedPressTest do
  use ExUnit.Case, async: true

  alias BezgelorWorld.DayOne.Bot

  # A ranged class presses from inside its spells' range (4987: a spellslinger's ranged damage
  # abilities reach about 30 m, and the bot pressed only within 5 m).
  test "the press reach is the longest damage range, and never under the melee reach" do
    assert Bot.press_reach_of([]) == 5.0
    assert Bot.press_reach_of([3.0]) == 5.0
    assert Bot.press_reach_of([8.0, 30.0]) == 30.0
  end

  test "a melee ability stands beside the target, a ranged one 5 m inside its range" do
    assert Bot.stand_of(5.0) == 2.5
    assert Bot.stand_of(30.0) == 25.0
  end

  test "a ranged target 25 m off is pressed when the press reach is 30 m" do
    assert Bot.press_ready?({0.0, 0.0, 0.0}, {0.0, 0.0, 25.0}, 30.0)
    refute Bot.press_ready?({0.0, 0.0, 0.0}, {0.0, 0.0, 31.0}, 30.0)
  end
end

defmodule BezgelorWorld.DayOne.ChaseTest do
  use ExUnit.Case, async: true

  alias BezgelorWorld.DayOne.Bot

  # A chase closes on a moving target in short steps aimed where it will be (4987: a patrolling
  # Augmentor 9 m/s, the walks of 10 s aimed where it had been, 8 chase steps and no press).
  test "a target's velocity comes from its last two positions" do
    assert Bot.chase_velocity({0, {0.0, 0.0, 0.0}}, {2_000, {0.0, 0.0, 20.0}}) == {0.0, 0.0, 10.0}
  end

  test "no velocity without an earlier position, over a 5 s gap, or at a teleport's speed" do
    assert Bot.chase_velocity(nil, {1_000, {0.0, 0.0, 0.0}}) == nil
    assert Bot.chase_velocity({0, {0.0, 0.0, 0.0}}, {6_000, {0.0, 0.0, 20.0}}) == nil
    assert Bot.chase_velocity({0, {0.0, 0.0, 0.0}}, {1_000, {0.0, 0.0, 40.0}}) == nil
  end

  test "the lead point is where the target will be" do
    assert Bot.lead_point({1.0, 2.0, 3.0}, nil, 2.0) == {1.0, 2.0, 3.0}
    assert Bot.lead_point({1.0, 2.0, 3.0}, {0.0, 0.0, 9.0}, 2.0) == {1.0, 2.0, 21.0}
  end

  test "a chase step is at most the step length, and stops short of the stand distance" do
    {_, _, z} = Bot.chase_step({0.0, 0.0, 0.0}, {0.0, 0.0, 100.0}, 2.5, 12.0)
    assert_in_delta z, 12.0, 1.0e-9

    assert Bot.chase_step({0.0, 0.0, 0.0}, {0.0, 0.0, 2.0}, 2.5, 12.0) == {0.0, 0.0, 0.0}

    {_, _, z} = Bot.chase_step({0.0, 0.0, 0.0}, {0.0, 0.0, 10.0}, 2.5, 12.0)
    assert_in_delta z, 7.5, 1.0e-9
  end

  test "a bot standing inside a creature steps back to the stand distance, on its own side" do
    assert Bot.back_off_point({0.1, 5.0, 0.0}, {0.0, 5.0, 0.0}, 2.5, 2.0) == {2.5, 5.0, 0.0}
    {x, _, z} = Bot.back_off_point({0.0, 0.0, -1.0}, {0.0, 0.0, 0.0}, 2.5, 2.0)
    assert_in_delta x, 0.0, 1.0e-9
    assert_in_delta z, -2.5, 1.0e-9
    # exactly on it: any side will do
    assert Bot.back_off_point({3.0, 1.0, 4.0}, {3.0, 1.0, 4.0}, 2.5, 2.0) == {5.5, 1.0, 4.0}
    # at the stand distance, or beside it: it stays
    assert Bot.back_off_point({0.0, 0.0, 2.5}, {0.0, 0.0, 0.0}, 2.5, 2.0) == nil
    assert Bot.back_off_point({0.0, 0.0, 2.0}, {0.0, 0.0, 0.0}, 2.5, 2.0) == nil
  end
end
