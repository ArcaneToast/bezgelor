defmodule BezgelorWorld.Sweep.PlannerTest do
  @moduledoc """
  The sweep planner (`BezgelorWorld.Sweep.Planner`): the class, race, path, quest states and
  objective progress, achievements, titles and zone a character needs to meet a quest's
  Prerequisite row, decided by the server's own evaluator (`BezgelorWorld.Spell.Prerequisite`).

  Pure and offline: the rows are the real client tables, the answers are the planner's plan or
  its `{:cannot_plan, reason}`. Each row is named by the quest that uses it:
  QuestState, an OR and a nested OtherPrerequisite, Path, Class, Race, Achievement, and the types
  no client action can reach (UnderSpell, RandomPercent, public events).
  """
  use ExUnit.Case, async: true

  alias BezgelorWorld.Sweep.Planner

  defp plan(quest_id, faction \\ :exile), do: Planner.plan(quest_id, faction)

  describe "QuestState (6)" do
    # "Support Training: Assault" 5552 needs 5549 not Equal 0: a quest seeded Accepted, because
    # "not state 0" means the quest is present (0 is "not taken").
    test "8226: a NotEqual 0 QuestState seeds the quest Accepted" do
      assert {:ok, plan} = plan(5552)
      assert plan.quest_states[5549] == 1
    end

    # 6303/6304 "A Plagued Forest" need 7540 Equal 1 (Accepted).
    test "14130: an Equal 1 QuestState seeds the quest Accepted" do
      assert {:ok, plan} = plan(6303)
      assert plan.quest_states[7540] == 1
    end

    # 3300 needs 7455: achievement 1126 complete.
    test "7455: an AchievementState (7) seeds the achievement" do
      assert {:ok, plan} = plan(3300)
      assert 1126 in plan.achievements
    end

    test "7454: achievement 1125" do
      assert {:ok, plan} = plan(3301)
      assert 1125 in plan.achievements
    end
  end

  describe "Class (3) and Race (2)" do
    # "Support Training: Assault" 10043 needs 37982: OR of classes 3, 4, 7.
    test "37982: an OR of classes picks one the faction can create" do
      assert {:ok, plan} = plan(10043)
      assert plan.class in [3, 4, 7]
      assert plan.race == 1
    end

    # "The Arboretum" 7499 needs 11250: race 16 (Mordesh), Exile.
    test "11250: a Race (2) seeds the race and a class that offers it" do
      assert {:ok, plan} = plan(7499)
      assert plan.race == 16
      assert plan.class in [1, 2, 4, 5, 7]
    end
  end

  describe "Path (52)" do
    # "The Power of the Eldan" 7361 needs 2968: path 1 (Settler).
    test "2968: a Path (52) seeds the path" do
      assert {:ok, plan} = plan(7361)
      assert plan.path == 1
    end
  end

  describe "nested OtherPrerequisite (11)" do
    # "Fiery Vengeance" 4743 needs 7467: OR of 7459 (quest 4737 or 5408 Accepted),
    # 7468 (either Achieved) and 7469 (either Completed). The first satisfiable branch is picked.
    test "7467: a nested OR takes its first branch" do
      assert {:ok, plan} = plan(4743)
      assert plan.quest_states[4737] == 1 or plan.quest_states[5408] == 1
    end

    # 7004 needs 23601: AND of 23602 and 23603, each an OR of two quest states -> all seeded.
    test "23601: a nested AND seeds every nested OR" do
      assert {:ok, plan} = plan(7004)
      assert plan.quest_states[7000] in [2, 3]
      assert plan.quest_states[6999] in [2, 3]
    end
  end

  describe "types no client action can reach" do
    # "Training: Assault" 4998 needs 6152: UnderSpell (15).
    test "an UnderSpell (15) prerequisite is cannot_plan" do
      assert {:cannot_plan, reason} = plan(4998)
      assert reason =~ "UnderSpell"
    end

    # "A Cry for Help" 9737 needs 34169: PublicEventObjective (118).
    test "a public event objective (118) is cannot_plan" do
      assert {:cannot_plan, reason} = plan(9737)
      assert reason =~ "public event objective"
    end
  end

  describe "the planner's plan is the server's answer" do
    # The whole point of the round: for every row the planner reports a plan for, feeding that plan
    # back to the server's evaluator must make the server's own `Prerequisite.met?/2` true.
    test "every planned row is met by the evaluator" do
      rows = [
        {5552, 8226},
        {4718, 6974},
        {6303, 14130},
        {7361, 2968},
        {10043, 37982},
        {7499, 11250},
        {3300, 7455},
        {3301, 7454},
        {4743, 7467},
        {7004, 23601}
      ]

      for {quest_id, prerequisite_id} <- rows do
        assert {:ok, plan} = plan(quest_id), "quest #{quest_id} should be plannable"

        unit = %{
          level: plan.level || 1,
          race: plan.race,
          class: plan.class,
          faction: 167,
          path: plan.path,
          world_zone_id: plan.zone || 0,
          achievements: MapSet.new(plan.achievements),
          titles: MapSet.new(plan.titles),
          quests: plan_quest_log(plan)
        }

        assert BezgelorWorld.Spell.Prerequisite.met?(prerequisite_id, unit),
               "quest #{quest_id}'s prerequisite #{prerequisite_id} is not met by its own plan"
      end
    end

    defp plan_quest_log(plan) do
      quests =
        for {q, state} <- plan.quest_states, into: [] do
          objectives = Map.get(plan.objectives, q, %{})
          count = objective_count(q)

          %{
            id: q,
            state: state,
            flags: 0,
            objectives: for(i <- 0..(count - 1)//1, do: Map.get(objectives, i, 0)),
            reset: nil
          }
        end

      BezgelorWorld.Quest.QuestLog.new(quests)
    end

    defp objective_count(quest_id) do
      with {:ok, info} <- BezgelorWorld.Quest.Info.get(quest_id),
           do: length(info.objectives),
           else: (_ -> 0)
    end
  end
end
