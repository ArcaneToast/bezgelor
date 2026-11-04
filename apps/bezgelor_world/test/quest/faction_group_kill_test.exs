defmodule BezgelorWorld.Quest.FactionGroupKillTest do
  @moduledoc """
  A KillTargetGroups objective (type 8) whose `data` is a FactionIdGroup (TargetGroup type 3)
  names creatures by faction, not by id. "Unfortunate Force" (6577, objective 10262) kills group
  3513 = factions 1018 and 323; faction 1018 is the Stormseeker Pell units (Tome-Binder Pell
  Hydris 30450, the day-one gate round of 2026-11-04 held dominion-esper and -spellslinger at
  "kill []" because no creature resolved from the group).
  """
  use ExUnit.Case, async: true

  alias BezgelorWorld.Quest.{Foes, Info, ObjectiveRules, Relations}

  @pell_hydris 30_450

  test "the group resolves to creatures of its factions" do
    assert @pell_hydris in Relations.faction_group_creatures(3513)
    assert 3513 in Relations.faction_groups(@pell_hydris)
    refute 3513 in Relations.faction_groups(12_345)
  end

  test "killing a Stormseeker counts for Unfortunate Force, a stranger does not" do
    {:ok, info} = Info.get(6577)
    objective = Enum.find(info.objectives, &(&1.type == 8))
    assert objective.data == 3513

    assert ObjectiveRules.matches?(objective, {:kill, @pell_hydris}, Relations.target_groups(@pell_hydris))
    refute ObjectiveRules.matches?(objective, {:kill, 12_345}, Relations.target_groups(12_345))
    refute ObjectiveRules.matches?(objective, {:activate, @pell_hydris}, Relations.target_groups(@pell_hydris))
  end

  test "the quest's foes list the faction's creatures" do
    {:ok, info} = Info.get(6577)
    objective = Enum.find(info.objectives, &(&1.type == 8))
    assert @pell_hydris in Foes.targets(objective)
  end

  test "the day-one bot plans to kill them" do
    {:ok, info} = Info.get(6577)
    objective = Enum.find(info.objectives, &(&1.type == 8))
    assert {:kill, targets} = BezgelorWorld.DayOne.Knowledge.plan(objective)
    assert @pell_hydris in targets
  end
end
