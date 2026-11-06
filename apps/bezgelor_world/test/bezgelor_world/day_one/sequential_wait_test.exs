defmodule BezgelorWorld.DayOne.SequentialWaitTest do
  @moduledoc """
  The day-one bot waits for a sequential objective's CompleteQuest predecessors (drill
  20261105T221050-ae7695dc, quest 4759 "Last-Second Support"): the talk 6575 sits behind 7017 and 7018, the
  quests 4954 and 4955. The bot burned its three attempts on the talk before those were done, and at the
  target level the run ended before 4761 (which needs 4759's talk) was taken. Drill 20261105T234005-7a61a724
  then showed the talk was tried before 4954 and 4955 were even accepted, so the wait covers a predecessor
  that is not yet accepted too, when the drill plays it. Two rules follow: the talk waits while its
  predecessors are not complete, and the target level ends a run only when the drilled quests are done.
  """
  use ExUnit.Case, async: true

  alias BezgelorWorld.DayOne.Bot

  defp drill(only), do: %{config: %{only_quests: only}}

  describe "waiting_on_predecessor?/3" do
    test "a CompleteQuest that is accepted is waited on" do
      assert Bot.waiting_on_predecessor?(drill([4954]), %{type: 24, data: 4954}, 1)
    end

    test "a CompleteQuest not taken yet, that the drill plays, is waited on" do
      assert Bot.waiting_on_predecessor?(drill([4954, 4759]), %{type: 24, data: 4954}, nil)
    end

    test "a CompleteQuest not taken, and not in the drill's list, is not waited on" do
      refute Bot.waiting_on_predecessor?(drill([4759]), %{type: 24, data: 4954}, nil)
      refute Bot.waiting_on_predecessor?(%{config: %{}}, %{type: 24, data: 4954}, nil)
    end

    test "a CompleteQuest that is done is not waited on" do
      refute Bot.waiting_on_predecessor?(drill([4954]), %{type: 24, data: 4954}, 3)
    end

    test "any other objective is not waited on as a predecessor" do
      refute Bot.waiting_on_predecessor?(drill([19654]), %{type: 3, data: 19654}, 1)
      refute Bot.waiting_on_predecessor?(drill([0]), %{type: 24, data: 0}, 1)
    end
  end

  describe "reached_target_done?/1" do
    test "a run with no drilled quests ends at the target level, as before" do
      assert Bot.reached_target_done?(%{config: %{stop_after: nil}})
      assert Bot.reached_target_done?(%{config: %{stop_after: []}})
      assert Bot.reached_target_done?(%{config: %{}})
    end
  end
end
