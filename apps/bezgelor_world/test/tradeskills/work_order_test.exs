defmodule BezgelorWorld.Tradeskills.WorkOrderTest do
  @moduledoc """
  Tradeskill quests ("work orders", quest category 53) on the quest log with
  real quests: "Medishot Madness" (6097, daily, ObtainSchematic 272 x12; rewards
  Technologist XP, Crafting Vouchers, credits) and "Now I Am an Architect" (9081,
  CraftSchematic 374), the Info mapping of the tradeskill objective types, the
  turn-in that takes the items, the daily reset, the XP reward through the
  quest system, and the hooks the connection calls.
  """
  use BezgelorDb.DataCase

  alias BezgelorWorld.Quest.{Info, QuestLog, Relations}
  alias BezgelorWorld.Tradeskills
  alias BezgelorWorld.Tradeskills.QuestHooks

  @medishot_quest 6097
  # Technologist schematic 272 makes this item
  @schematic 272
  @craft_quest 9081

  defp ctx(quest_id, overrides \\ %{}) do
    {:ok, entry} = BezgelorData.Store.get_quest(quest_id)

    visible = MapSet.new(Relations.givers(quest_id) ++ Relations.receivers(quest_id))
    # QuestPlayerFaction 0 is for Exiles (167), 1 for Dominion (166)
    faction = if entry.questPlayerFactionEnum == 1, do: 166, else: 167

    Map.merge(
      %{visible_creatures: visible, level: 50, race: 1, class: 1, faction: faction, meets_prerequisite: fn _ -> true end, item: nil, now: ~U[2026-10-12 12:00:00Z]},
      overrides
    )
  end

  defp output_item(schematic_id), do: BezgelorData.Tradeskills.schematic(schematic_id).item2IdOutput

  describe "objective types" do
    test "ObtainSchematic wants the schematic's output; CollectItem its item; others nothing" do
      assert Info.collect_item(%{type: 38, data: @schematic}) == output_item(@schematic)
      assert Info.collect_item(%{type: 4, data: 14_426}) == 14_426
      assert Info.collect_item(%{type: 33, data: 374}) == nil
      assert Info.collect_item(%{type: 38, data: 999_999_999}) == nil
    end

    test "the work orders are tradeskill quests with the shapes the hooks drive" do
      {:ok, info} = Info.get(@medishot_quest)
      assert [%{type: 38, data: @schematic, count: 12}] = info.objectives
      assert Info.repeat_period(info) == 1
      {:ok, info} = Info.get(@craft_quest)
      assert [%{type: 33, data: 374, count: 1}] = info.objectives
    end
  end

  describe "a daily work order" do
    test "accept, hold twelve medishots, turn in: items taken, XP, vouchers and credits rewarded, repeatable tomorrow" do
      {:ok, log, _} = QuestLog.accept(QuestLog.new(), @medishot_quest, ctx(@medishot_quest))
      item = output_item(@schematic)

      # 11 are not enough; 12 achieve the quest
      {:ok, log, _} = QuestLog.objective_set(log, fn _q, o -> Info.collect_item(o) == item end, 11)
      assert {:error, :not_achieved} = QuestLog.complete(log, @medishot_quest, 0, false, ctx(@medishot_quest))

      {:ok, log, _} = QuestLog.objective_set(log, fn _q, o -> Info.collect_item(o) == item end, 12)
      assert {:ok, log, events} = QuestLog.complete(log, @medishot_quest, 0, false, ctx(@medishot_quest))

      assert {:take_item, ^item, 12} = Enum.find(events, &match?({:take_item, _, _}, &1))
      assert {:tradeskill_xp, 34, 100} = Enum.find(events, &match?({:tradeskill_xp, _, _}, &1))
      assert {:currency, 4, vouchers} = Enum.find(events, &match?({:currency, 4, _}, &1))
      assert vouchers == 211

      # not again today; after the daily reset (10:00 UTC next day) it can be
      assert {:error, _} = QuestLog.accept(log, @medishot_quest, ctx(@medishot_quest))
      assert {:ok, _, _} = QuestLog.accept(log, @medishot_quest, ctx(@medishot_quest, %{now: ~U[2026-10-13 10:30:00Z]}))
    end
  end

  describe "CraftSchematic" do
    test "crafting the schematic once achieves 'Now I Am an Architect' (Dominion)" do
      {:ok, log, _} = QuestLog.accept(QuestLog.new(), @craft_quest, ctx(@craft_quest))
      # another schematic does nothing
      {:ok, log, _} = QuestLog.objective_update(log, 33, 375, 1)
      assert {:error, :not_achieved} = QuestLog.complete(log, @craft_quest, 0, false, ctx(@craft_quest))
      {:ok, log, _} = QuestLog.objective_update(log, 33, 374, 1)
      assert {:ok, _, _} = QuestLog.complete(log, @craft_quest, 0, false, ctx(@craft_quest))
    end
  end

  describe "the XP reward" do
    test "tradeskill XP goes to the tier's tradeskill when the character has it" do
      {_a, character} = account_with_character()
      cid = character.id
      c = %{id: cid, name: character.name}
      {:ok, _} = Tradeskills.learn(c, 16, 0)

      # Technologist tier 1 is TradeskillTier 34
      info = %{character: %{id: cid}, quests: nil}
      {_info, packets} = BezgelorWorld.Zone.PlayerQuests.reward(info, [{:tradeskill_xp, 34, 100}])
      assert [{:player, :server_profession_update, payload}] = packets
      assert is_binary(payload)
      assert %{xp: 100} = Enum.find(Tradeskills.list(cid), &(&1.tradeskill_id == 16))

      # a tradeskill the character does not have gives nothing
      {_info, packets} = BezgelorWorld.Zone.PlayerQuests.reward(info, [{:tradeskill_xp, 20, 100}])
      assert packets == []
    end
  end

  describe "hooks" do
    test "without a zone the hooks do nothing" do
      assert QuestHooks.crafted(%{}, 272, 272, 1) == :ok
      assert QuestHooks.learned(%{}) == :ok
      assert QuestHooks.items_changed(%{world_id: nil, entity_guid: nil}) == :ok
    end
  end
end
