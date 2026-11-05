defmodule BezgelorWorld.DayOne.SequentialWaitTest do
  @moduledoc """
  The day-one bot waits for a sequential objective's CompleteQuest predecessors (drill
  20261105T221050-ae7695dc, quest 4759 "Last-Second Support"): the talk 6575 sits behind 7017 and 7018,
  which are the quests 4954 and 4955. The bot burned its three attempts on the talk before those quests
  were done, and then, at the target level, the run ended before 4761 (the corpse's quest, which needs
  4759's talk) was taken. Two rules follow: a talk behind an accepted sub-quest is not attempted, and the
  target level ends a run only when the drilled quests are done.
  """
  use ExUnit.Case, async: true

  alias BezgelorWorld.DayOne.Bot

  describe "waiting_on_active_quest?/2" do
    test "a CompleteQuest whose quest is accepted is waited on" do
      assert Bot.waiting_on_active_quest?(%{type: 24, data: 4954}, 1)
    end

    test "a CompleteQuest whose quest is done is not waited on" do
      refute Bot.waiting_on_active_quest?(%{type: 24, data: 4954}, 3)
    end

    test "a CompleteQuest whose quest was never taken is not waited on (its attempts stay as before)" do
      refute Bot.waiting_on_active_quest?(%{type: 24, data: 4954}, nil)
    end

    test "any other objective is not waited on as a sub-quest" do
      refute Bot.waiting_on_active_quest?(%{type: 3, data: 19654}, 1)
      refute Bot.waiting_on_active_quest?(%{type: 24, data: 0}, 1)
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
