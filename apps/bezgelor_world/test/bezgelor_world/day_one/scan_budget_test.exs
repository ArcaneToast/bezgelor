defmodule BezgelorWorld.DayOne.ScanBudgetTest do
  @moduledoc """
  The scan budget of a Scientist scan mission (round 20261105T225957-ae7695dc, Dominion lane): the scans
  stopped at the objective budget, 90 s, with work left. 1033 made 4 of 5 scans and ran out; 1103 had
  12 candidates, and tried 8 before the budget ran out. A scan attempt takes about 30 s, so the budget
  is one attempt per scan still needed, plus three per candidate, when that is longer than the objective
  budget, and never more than 10 minutes.
  """
  use ExUnit.Case, async: true

  alias BezgelorWorld.DayOne.Bot

  @fast 90_000

  test "a mission whose attempts fit in the objective budget keeps it" do
    # 0 scans, 0 candidates: nothing to attempt, the objective budget stands.
    assert Bot.scan_budget_ms(@fast, 0, 0) == @fast
  end

  test "one attempt per scan still needed and three per candidate, at 40 s each" do
    # 1 scan, 1 candidate: (1 + 3) * 40 s = 160 s, longer than the 90 s budget.
    assert Bot.scan_budget_ms(@fast, 1, 1) == 160_000
    # 2 scans, 2 candidates: (2 + 6) * 40 s = 320 s.
    assert Bot.scan_budget_ms(@fast, 2, 2) == 320_000
  end

  test "the budget is capped at ten minutes" do
    # 5 scans, 12 candidates: (5 + 36) * 40 s is over the cap.
    assert Bot.scan_budget_ms(@fast, 5, 12) == 600_000
    assert Bot.scan_budget_ms(@fast, 5, 100) == 600_000
  end
end
