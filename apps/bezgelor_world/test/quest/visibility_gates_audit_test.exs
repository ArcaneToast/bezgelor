defmodule BezgelorWorld.Quest.VisibilityGatesAuditTest do
  @moduledoc """
  The quest-state visibility gates (`BezgelorWorld.Zone.VisibilityGates`, bez-95d) over every level
  1-15 quest of the release scope (`BezgelorWorld.Sweep.Scope.quests/0`): a quest's giver, objective
  targets and receiver are shown when the quest needs them (`BezgelorWorld.Sweep.VisibilityAudit`
  says how each moment's quest log is built). A regression, in the evaluator (`Spell.Prerequisite`),
  the gates, the chain `/c quest prep` completes (`Quest.Chain`) or the stand-ins, fails here.

  Where a gate alone hides every unit of a role, another creature of the same name must be the copy
  the game shows at that step (the zone then stands the one it has in for it); a gate failure with
  no such copy is a misread.
  """
  use ExUnit.Case, async: false

  alias BezgelorWorld.Sweep.VisibilityAudit

  @moduletag timeout: 600_000

  setup_all do
    {:ok, result: VisibilityAudit.run()}
  end

  test "every role a quest needs is shown at its moment", %{result: result} do
    by_cause = Enum.frequencies_by(result.gate_failures, & &1.cause)

    IO.puts(
      "\nVisibility gates audit: #{result.quests} quests, #{result.units} units checked, #{result.gated} gated, " <>
        "#{result.evaluations} gate evaluations; hidden by their gates alone: #{length(result.gate_failures)} " <>
        "#{inspect(by_cause)}, hidden as the zone shows them: #{length(result.failures)}; " <>
        "hidden copies beside a shown one: #{length(result.hidden_copies)}"
    )

    for f <- result.gate_failures, do: IO.puts("  " <> VisibilityAudit.format(f))

    assert result.gated > 0
    assert result.failures == [], Enum.map_join(result.failures, "\n", &VisibilityAudit.format/1)
  end

  test "a role its gates alone hide has a copy for that step", %{result: result} do
    unexplained = Enum.filter(result.gate_failures, &(&1.cause == :unexplained))
    assert unexplained == [], Enum.map_join(unexplained, "\n", &VisibilityAudit.format/1)
  end
end
