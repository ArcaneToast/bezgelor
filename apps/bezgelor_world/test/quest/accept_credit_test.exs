defmodule BezgelorWorld.Quest.AcceptCreditTest do
  @moduledoc """
  Credit given during an accept is what is stored: an accept credits the
  quest's objectives already satisfied - a CompleteQuest (24) whose quest is
  completed, a CollectItem (4) counting the bag - and the row written for the
  accept must be the log's current copy, not the accept-time one.

  Real client data:

    * "Elderoot's Request" (7540): objectives 13654 and 13655 are CompleteQuest
      6305 and 6306, both completed before the quest is taken;
    * "All In Good Faith" (6587): its objective 10241 is a sequential
      CompleteQuest 6593 that waits for the steps before it, which finish after
      the accept;
    * "A Little Help" (3292): a task whose CollectItem objective (4275) counts
      the item 6217 in the bag at accept.
  """
  use BezgelorDb.DataCase

  alias BezgelorDb.Inventory
  alias BezgelorWorld.Quest.{Info, MemoryStore, QuestLog}
  alias BezgelorWorld.Zone.PlayerQuests

  setup do
    {_account, character} =
      account_with_character(%{name: "Credit#{System.unique_integer([:positive])}"})

    MemoryStore.reset(character.id)
    on_exit(fn -> MemoryStore.reset(character.id) end)

    {:ok, character: character}
  end

  defp info(character, faction \\ 167) do
    %{
      character: %{id: character.id, level: 12, race: 1, class: 1, faction_id: faction},
      quests: log(character)
    }
  end

  defp log(character), do: QuestLog.new(MemoryStore.load(character.id))

  defp seed(character, quest_id, state, objectives),
    do:
      MemoryStore.save_quest(character.id, %{
        id: quest_id,
        state: state,
        flags: 2,
        objectives: objectives,
        reset: nil
      })

  defp completed(character, quest_id) do
    {:ok, quest_info} = Info.get(quest_id)
    seed(character, quest_id, 3, List.duplicate(0, length(quest_info.objectives)))
  end

  defp accept(info, quest_id, giver) do
    PlayerQuests.accept(info, quest_id, PlayerQuests.no_item(), %{
      visible_creatures: MapSet.new([giver])
    })
  end

  defp log_quest(info, quest_id), do: Map.fetch!(info.quests.quests, quest_id)

  defp stored(character, quest_id),
    do: get_in(MemoryStore.dump(character.id), [:quests, quest_id])

  test "a completed prerequisite's CompleteQuest objectives are credited and stored", %{
    character: character
  } do
    # 7540's own prerequisite, and the two quests its objectives name.
    completed(character, 6302)
    completed(character, 6305)
    completed(character, 6306)

    {info, _out} = accept(info(character), 7540, 36247)

    assert %{state: 2, objectives: [1, 1]} = log_quest(info, 7540)
    assert %{state: 2, objectives: [1, 1]} = stored(character, 7540)
  end

  test "a sequential CompleteQuest objective is credited when its earlier steps finish", %{
    character: character
  } do
    completed(character, 6606)
    completed(character, 6593)

    {info, _out} = accept(info(character, 166), 6587, 30256)

    # 10241 (CompleteQuest 6593) is sequential: the steps before it are open yet.
    assert %{state: 1, objectives: [0, 0, 0, 0, 0, 0]} = log_quest(info, 6587)

    # Its first two steps: VirtualCollect 908 (3) and ActivateEntity 30224 (1).
    {info, _out} = PlayerQuests.objective(info, 32, 908, 3)
    {info, out} = PlayerQuests.objective(info, 3, 30224, 1)

    assert %{state: 1, objectives: [3, 1, 1, 0, 0, 0]} = log_quest(info, 6587)
    assert %{state: 1, objectives: [3, 1, 1, 0, 0, 0]} = stored(character, 6587)
    assert Enum.any?(out, &match?({:player, :server_quest_objective_update, _}, &1))
  end

  test "a CollectItem objective keeps the items already in the bag at accept", %{
    character: character
  } do
    completed(character, 3151)
    {:ok, _} = Inventory.add_item(character.id, 6217, 3, %{max_stack: 16})

    {info, _out} = accept(info(character), 3292, 10223)

    assert %{state: 1, objectives: [3]} = log_quest(info, 3292)
    assert %{state: 1, objectives: [3]} = stored(character, 3292)
  end
end
