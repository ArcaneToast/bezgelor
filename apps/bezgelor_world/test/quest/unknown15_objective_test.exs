defmodule BezgelorWorld.Quest.Unknown15ObjectiveTest do
  @moduledoc """
  Objective type 15 ("kill named creatures"): when `data` is a deleted or
  "[TEMPLATE]" creature, the objective's own TargetGroup names the targets
  ("What Must Be Done" 5922, found by the Dominion day-one run of #308).
  """
  use ExUnit.Case, async: true

  alias BezgelorWorld.Quest.{Info, ObjectiveRules, Relations}

  test "What Must Be Done (5922): killing Lord Venator (26124) counts, a stranger does not" do
    {:ok, info} = Info.get(5922)
    objective = Enum.find(info.objectives, &(&1.type == 15))
    assert objective.data == 32_739
    assert objective.target_group == 7097

    assert ObjectiveRules.matches?(objective, {:kill, 26_124}, Relations.target_groups(26_124))
    refute ObjectiveRules.matches?(objective, {:kill, 12_345}, Relations.target_groups(12_345))
    refute ObjectiveRules.matches?(objective, {:activate, 26_124}, Relations.target_groups(26_124))
  end
end
