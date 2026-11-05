defmodule BezgelorWorld.Quest.TruthboundKillCreditTest do
  @moduledoc """
  "Kill Truthbound cultists" (Purging the Truth(bound) 5397, objective 7941): KillTargetGroups (type 8)
  over TargetGroup 2362, a CreatureIdGroup (type 9) of seven creatures, with a count of 12. The progress
  the bot reads as "0/1000" is per mille (a dynamic objective, `Info.max_progress/1` = 1000): each kill
  adds 1000 / 12 and the twelfth completes it. Drill 20261105T120747-03194d17 showed no kills, because
  the world has no live spawn of these creatures near the objective's marker (a spawn data gap, see
  docs/design/quest-blockers-20-25.md, decision 2), not because the credit misses them.
  """
  use ExUnit.Case, async: true

  alias BezgelorWorld.Quest.{Info, QuestLog, Relations}
  alias BezgelorWorld.Zone.PlayerQuests

  @truthbound_group 2362
  # Spawned in world 51 (creature_spawns.json), a member of the group.
  @member 23_051

  defp info(quests),
    do: %{character: %{id: nil, level: 23}, quests: QuestLog.new(quests), guid: 1}

  test "every member of the group lists it" do
    assert @truthbound_group in Relations.target_groups(@member)
    assert @truthbound_group in Relations.target_groups(22_807)
  end

  test "each kill of a member adds 1000 / 12 per mille, and the twelfth completes the objective" do
    {:ok, quest} = Info.get(5397)
    index = Enum.find_index(quest.objectives, &(&1.id == 7941))
    objective = Enum.at(quest.objectives, index)
    assert objective.type == 8
    assert objective.data == @truthbound_group
    assert Info.max_progress(objective) == 1000

    info = info([%{id: 5397, state: 1, objectives: List.duplicate(0, length(quest.objectives))}])

    # The progress after each kill, per mille: 1000 / 12 rounded down, then 1000 at the twelfth.
    progress =
      Enum.map_reduce(1..12, info, fn _kill, info ->
        {info, _out} = PlayerQuests.creature_killed(info, @member)
        [%{objectives: objectives}] = QuestLog.active(info.quests)
        {Enum.at(objectives, index), info}
      end)
      |> elem(0)

    assert Enum.at(progress, 0) == 83
    assert Enum.at(progress, 10) == 916
    assert List.last(progress) == 1000
  end
end
