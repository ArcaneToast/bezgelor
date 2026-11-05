defmodule BezgelorWorld.Quest.FactionGroupSpellTest do
  @moduledoc """
  A SpellSuccess objective (QuestObjectiveType 11) whose TargetGroup is a FactionIdGroup (TargetGroup
  type 3) names creatures by faction, as a kill objective does. "Use Migisi's stinkbombs on Redmoon
  Marauders" (Redmoon's Reekage 5576, objective 8221): Spell4 30832, TargetGroup 2591 = faction 390,
  whose child faction 656 holds the Marauders of the Redmoon's Dockyard markers (Creature2 24090).
  Drill 20261105T120747-03194d17 (overkill gear): 0/10 after 3 attempts, the bot casting at no target
  and the server crediting nothing, because a cast credited only creatures in CreatureIdGroup
  (type 1, 9, 10, 11) groups.
  """
  use ExUnit.Case, async: true

  alias BezgelorWorld.DayOne.Knowledge
  alias BezgelorWorld.Quest.{Info, QuestLog, Relations}
  alias BezgelorWorld.Zone.PlayerQuests

  @migisi_stinkbombs 30_832
  @redmoon_marauder 24_090
  @faction_group 2591
  # A Redmoon boss (First Mate Barugh, Creature2 39793) of faction 219, outside group 2591's faction 390.
  @barugh 39_793

  defp info(quests),
    do: %{character: %{id: nil, level: 25}, quests: QuestLog.new(quests), guid: 1}

  defp sent_types(out), do: for({:player, opcode, _} <- out, do: opcode)

  defp objective_index!(quest_id, objective_id) do
    {:ok, quest} = Info.get(quest_id)

    Enum.find_index(quest.objectives, &(&1.id == objective_id)) ||
      flunk("no objective #{objective_id}")
  end

  defp accepted_5576(objective_count),
    do: info([%{id: 5576, state: 1, objectives: List.duplicate(0, objective_count)}])

  test "the TargetGroup of the stinkbomb objective is a faction group, as the data says" do
    {:ok, quest} = Info.get(5576)
    objective = Enum.find(quest.objectives, &(&1.id == 8221))
    assert objective.type == 11
    assert objective.data == @migisi_stinkbombs
    assert objective.target_group == @faction_group
    assert @faction_group in Relations.faction_groups(@redmoon_marauder)
    refute @faction_group in Relations.faction_groups(@barugh)
  end

  test "a stinkbomb hit on a Redmoon Marauder credits the objective" do
    {:ok, quest} = Info.get(5576)
    count = length(quest.objectives)
    info = accepted_5576(count)

    {info, out} = PlayerQuests.spell_succeeded(info, @migisi_stinkbombs, [@redmoon_marauder])
    assert sent_types(out) == [:server_quest_objective_update]

    # A SpellSuccess objective counts casts (0/10 in the drill), not per mille.
    index = objective_index!(5576, 8221)
    assert [%{objectives: objectives}] = QuestLog.active(info.quests)
    assert Enum.at(objectives, index) == 1
  end

  test "a stinkbomb hit on a creature outside the faction group does not credit it" do
    {:ok, quest} = Info.get(5576)
    info = accepted_5576(length(quest.objectives))

    assert {_, []} = PlayerQuests.spell_succeeded(info, @migisi_stinkbombs, [@barugh])
    assert {_, []} = PlayerQuests.spell_succeeded(info, @migisi_stinkbombs, [])
  end

  test "the day-one bot aims the stinkbombs at the faction's creatures, not at nothing" do
    {:ok, quest} = Info.get(5576)
    objective = Enum.find(quest.objectives, &(&1.id == 8221))

    assert {:spell, @migisi_stinkbombs, targets} = Knowledge.plan(objective)
    assert @redmoon_marauder in targets
    refute targets == []
  end
end
