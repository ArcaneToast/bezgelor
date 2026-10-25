defmodule BezgelorWorld.Quest.TurnInBagsTest do
  @moduledoc """
  A turn-in the bags cannot hold is refused with ServerGenericError ItemInventoryFull (the client
  shows "Your inventory is full"; it never checks the bags itself): the quest stays Achieved and
  nothing is given, taken or mailed. "The Icing on the Cake" (5907), a choice of rewards.
  """
  use BezgelorDb.DataCase

  alias BezgelorDb.{Characters, Inventory, Quests}
  alias BezgelorProtocol.Packets.World.ServerGenericError
  alias BezgelorWorld.Quest.{DbStore, QuestLog}
  alias BezgelorWorld.Zone.PlayerQuests

  @quest 5907
  @giver 26_199
  @claws_choice 3742
  # A quest with a fixed stackable reward (83668 x15, stacks to 1000), receiver 71029.
  @stack_quest 10_453
  @stack_giver 71_029
  @stack_item 83_668

  setup do
    previous = Application.fetch_env(:bezgelor_world, :quest_store)
    Application.put_env(:bezgelor_world, :quest_store, DbStore)

    on_exit(fn ->
      case previous do
        {:ok, v} -> Application.put_env(:bezgelor_world, :quest_store, v)
        :error -> Application.delete_env(:bezgelor_world, :quest_store)
      end
    end)

    {_account, character} = account_with_character()
    {:ok, character: character}
  end

  defp info(character) do
    %{
      character: %{
        id: character.id,
        level: character.level,
        total_xp: character.total_xp || 0,
        rest_bonus_xp: 0,
        race: character.race,
        class: character.class,
        faction_id: 167
      },
      quests: QuestLog.new(DbStore.load(character.id)),
      guid: 1
    }
  end

  defp achieve(character, quest, objectives),
    do: DbStore.save_quest(character.id, %{id: quest, state: 2, flags: 2, objectives: objectives, reset: nil})

  defp fill_bags(character, free \\ 0) do
    for _ <- 1..(16 - free), do: {:ok, _} = Inventory.add_item(character.id, 1, 1, %{max_stack: 1})
  end

  defp items(character), do: length(Inventory.get_items(character.id))

  test "a full bag refuses the turn-in: error packet, still Achieved, nothing mailed", %{character: c} do
    achieve(c, @quest, [1])
    fill_bags(c)

    {info, out} = PlayerQuests.complete(info(c), @quest, @claws_choice, false, %{visible_creatures: [@giver]})

    assert [{:player, :server_generic_error, payload}, {:player, :server_chat, _}] = out
    assert payload == <<ServerGenericError.item_inventory_full()>>
    assert QuestLog.quest_state(info.quests, @quest) == 2
    assert QuestLog.quest_state(info(Characters.get_character(c.id)).quests, @quest) == 2
    refute Quests.has_completed?(c.id, @quest)
    assert items(c) == 16
    assert BezgelorDb.Mail.count(c.id) == 0
  end

  test "with one free slot the chosen reward arrives in the bag", %{character: c} do
    achieve(c, @quest, [1])
    fill_bags(c, 1)

    {info, out} = PlayerQuests.complete(info(c), @quest, @claws_choice, false, %{visible_creatures: [@giver]})

    refute Enum.any?(out, &match?({:player, :server_generic_error, _}, &1))
    assert QuestLog.quest_state(info.quests, @quest) == 3
    assert Quests.has_completed?(c.id, @quest)
    assert items(c) == 16
    assert Enum.any?(Inventory.get_items(c.id), &(&1.item_id == 11_759))
    assert BezgelorDb.Mail.count(c.id) == 0
  end

  test "a reward that stacks onto an existing stack works with full bags", %{character: c} do
    achieve(c, @stack_quest, [])
    fill_bags(c, 1)
    {:ok, _} = Inventory.add_item(c.id, @stack_item, 5, %{max_stack: 1000})

    {info, _out} =
      PlayerQuests.complete(info(c), @stack_quest, 0, false, %{visible_creatures: [@stack_giver]})

    assert QuestLog.quest_state(info.quests, @stack_quest) == 3
    stack = Enum.find(Inventory.get_items(c.id), &(&1.item_id == @stack_item))
    assert stack.quantity == 20
    assert items(c) == 16
    assert BezgelorDb.Mail.count(c.id) == 0
  end
end
