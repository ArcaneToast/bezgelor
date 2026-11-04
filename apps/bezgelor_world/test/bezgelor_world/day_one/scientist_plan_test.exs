defmodule BezgelorWorld.DayOne.ScientistPlanTest do
  @moduledoc """
  What the day-one bot plans for Scientist path missions, from the data (`DayOne.ScientistPlan`).
  """
  use ExUnit.Case, async: true

  alias BezgelorData.Paths, as: PathData
  alias BezgelorWorld.DayOne.{Knowledge, ScientistPlan}

  defp mission(id), do: PathData.mission(id)

  defp units(creature, n, live \\ true), do: %{creature => List.duplicate(%{live: live}, n)}

  describe "scans left" do
    test "a Scan mission counts 20 percent a scan" do
      m = mission(3159)
      assert m.pathMissionTypeEnum == 2
      assert ScientistPlan.scans_left(m, 0) == 5
      assert ScientistPlan.scans_left(m, 20) == 4
      assert ScientistPlan.scans_left(m, 80) == 1
      assert ScientistPlan.scans_left(m, 100) == 0
    end
  end

  describe "checklist kinds" do
    test "a ScanChecklist counts one bit a scan, as many as the checklist says" do
      m = mission(709)
      assert m.pathMissionTypeEnum == 14
      assert ScientistPlan.scans_left(m, 0) == 4
      assert ScientistPlan.scans_left(m, 0b101) == 2
      assert ScientistPlan.scans_left(m, 0b1111) == 0
    end

    test "mission 3156 needs 8 scans of units that spawn twice: a gap" do
      assert {:error, {:too_few_units, 2, 8}} = ScientistPlan.scan_plan(mission(3156), 0, Knowledge.spawns(51))
    end
  end

  describe "specimen survey (23)" do
    test "mission 1958 (Squirg) is four bits of units that spawn by the hundred" do
      m = mission(1958)
      assert m.pathMissionTypeEnum == 23
      assert ScientistPlan.scans_left(m, 0) == 4
      assert {:ok, %{scans: 4, units: units}} = ScientistPlan.scan_plan(m, 0, Knowledge.spawns(51))
      assert units >= 4
    end
  end

  describe "field study (20)" do
    test "mission 1686 needs its eight checklist texts' worth of scans of the study's creatures" do
      m = mission(1686)
      assert m.pathMissionTypeEnum == 20
      assert ScientistPlan.scans_left(m, 0) == 8
      assert ScientistPlan.basis(m) == "derived"
      assert {:ok, %{scans: 8, units: units}} = ScientistPlan.scan_plan(m, 0, Knowledge.spawns(51))
      assert units >= 8
      # In another world nothing of it spawns.
      assert {:error, {:too_few_units, 0, 8}} = ScientistPlan.scan_plan(m, 0, Knowledge.spawns(49))
    end
  end

  describe "scan plan" do
    test "mission 3159 (Osiric Totem): five scans need five live units" do
      m = mission(3159)
      assert {:ok, plan} = ScientistPlan.scan_plan(m, 0, units(53_082, 23))
      assert plan.targets == [53_082]
      assert plan.scans == 5
      assert plan.units == 23
    end

    test "fewer live units than scans is a gap, and a unit that does not spawn does not count" do
      m = mission(3159)
      assert {:error, {:too_few_units, 4, 5}} = ScientistPlan.scan_plan(m, 0, units(53_082, 4))
      assert {:error, {:too_few_units, 0, 5}} = ScientistPlan.scan_plan(m, 0, units(53_082, 9, false))
      assert {:ok, %{scans: 1}} = ScientistPlan.scan_plan(m, 80, units(53_082, 1))
    end

    test "a finished mission has nothing to plan" do
      assert {:error, :done} = ScientistPlan.scan_plan(mission(3159), 100, units(53_082, 23))
    end

    test "a mission whose data derives no target creature is a gap (778, Exile Whitevale)" do
      assert PathData.scan_targets(778) == []
      assert {:error, :no_targets} = ScientistPlan.scan_plan(mission(778), 0, %{})
    end

    test "the basis says when the targets are a guess" do
      assert ScientistPlan.basis(mission(3159)) =~ "guess"
      assert ScientistPlan.basis(mission(1251)) == "derived"
    end

    test "with the world's real spawns: 3159 is playable in Galeras (world 51)" do
      assert {:ok, %{scans: 5, units: units}} = ScientistPlan.scan_plan(mission(3159), 0, Knowledge.spawns(51))
      assert units >= 5
    end
  end

  describe "gaps are worded for the report" do
    test "no targets and too few units" do
      assert ScientistPlan.describe_gap(778, :no_targets) =~ "no creature is derived"
      text = ScientistPlan.describe_gap(3156, {:too_few_units, 2, 8})
      assert text =~ "server gap"
      assert text =~ "8 scan(s)"
      assert text =~ "2 live unit(s)"
    end
  end
end
