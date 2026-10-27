defmodule BezgelorWorld.DayOne.RespawnWaitTest do
  @moduledoc """
  The day-one bot waits for a unit of an objective to come back when no live one is in reach
  (`BezgelorWorld.DayOne.Bot.respawn_wait/3`, `pending_respawns/2`). The overkill-gear bot killed
  the three Cartel holdouts of "The Justice Assembly" (4784, objective 6634) with its area spells
  at 66 to 69 s of the drill of cace644e, found none alive within 150 m, and gave the objective up:
  their respawn is 60 s. In the drill of f1da7fda the bot had killed two of them at 72 and 74 s;
  at 76 s, after the talk that starts the quest, the zone listed none of the three (a killed unit's
  corpse is taken out of the list, and it is back at its respawn), so the bot found no dead one in
  reach and gave up at once. A live spawn in reach that the zone does not list is waited for too.
  """
  use ExUnit.Case, async: true

  alias BezgelorWorld.DayOne.Bot

  @budget 1_200_000

  test "no wait when no unit of the objective lies dead in reach" do
    assert Bot.respawn_wait(0, 0, @budget) == :none
  end

  test "a dead unit in reach is waited for, longer than its 60 s respawn" do
    assert {:wait, ms} = Bot.respawn_wait(3, 70_000, @budget)
    assert ms > 60_000
  end

  test "no wait when the budget cannot hold the wait" do
    assert Bot.respawn_wait(3, @budget - 60_000, @budget) == :none
  end

  describe "pending_respawns/2" do
    test "the dead units in reach count while the zone lists the objective's units there" do
      assert Bot.pending_respawns(2, 0) == 2
    end

    test "no unit of the objective listed in reach, and a live spawn there that is not listed: waited for" do
      # Dead or unseen, the same wait: the unseen spawns are the ones the zone has despawned or not made yet.
      assert Bot.pending_respawns(0, 3) == 3
      assert {:wait, ms} = Bot.respawn_wait(Bot.pending_respawns(0, 3), 0, @budget)
      assert ms == 90_000
    end

    test "nothing dead, nothing unseen: no wait" do
      assert Bot.pending_respawns(0, 0) == 0
      assert Bot.respawn_wait(Bot.pending_respawns(0, 0), 0, @budget) == :none
    end

    test "the unseen-spawn wait is also held to the budget" do
      assert Bot.respawn_wait(Bot.pending_respawns(0, 3), @budget - 60_000, @budget) == :none
    end
  end
end
