defmodule BezgelorWorld.DayOne.RespawnWaitTest do
  @moduledoc """
  The day-one bot waits for a killed unit of an objective to respawn when no live one is in reach
  (`BezgelorWorld.DayOne.Bot.respawn_wait/3`). The overkill-gear bot killed the three Cartel holdouts
  of "The Justice Assembly" (4784, objective 6634) with its area spells at 66 to 69 s of the drill of
  cace644e, found none alive within 150 m, and gave the objective up: their respawn is 60 s.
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
end
