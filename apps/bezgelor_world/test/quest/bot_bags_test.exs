defmodule BezgelorWorld.DayOne.BagsTest do
  @moduledoc """
  The day-one bot's bag decisions (`BezgelorWorld.DayOne.Bags`, bez-f9c), on the real item and quest
  tables: the slots a turn-in's rewards take, what goes first to make room (junk, then gear the
  class can't use or no better than what it wears, then the cheapest common items), what never goes
  (quest items, items an active quest needs), and which bags to equip. The session test
  (`test/e2e/bot_bags_session_test.exs`) runs the same through the protocol.
  """
  use ExUnit.Case, async: true

  alias BezgelorWorld.DayOne.{Bags, Knowledge}

  @warrior 1
  # Quality 1, Item2Family 25.
  @junk 7080
  # Quality 2 reagents (Item2Family 18).
  @reagent 3876
  @other_reagent 3877
  # Item2Family 24 (quest item).
  @quest_item 287
  # Light armour (Item2Category 1, ItemProficiency 8): a Warrior wears heavy (18 = heavy 2 + swords 16).
  @light_chest 6283
  # Heavy armour, quality 2, power level 1, the same Item2Type (15).
  @heavy 1126
  @heavy_same 1130
  # Bags (Item2Family 5): MaxStackCount is the size.
  @bag4 4753
  @bag6 4754

  defp item(id, item_id, slot, extra \\ %{}),
    do: Map.merge(%{id: id, item_id: item_id, slot: slot, quantity: 1}, extra)

  defp ctx(needed \\ MapSet.new()), do: %{class: @warrior, level: 5, needed: needed}

  describe "reward_slots/2" do
    test "fixed rewards count, a stack as one slot: 6304 gives a stack of 81917 and a bag" do
      assert Bags.reward_slots(Knowledge.info(6304), 0) == 2
    end

    test "the chosen reward counts too: 5907's claws (Quest2Reward 3742)" do
      info = Knowledge.info(5907)
      without = Bags.reward_slots(info, 0)
      assert Bags.reward_slots(info, 3742) == without + 1
    end

    test "a quest without item rewards needs no room" do
      info = %{
        rewards: %{
          1 => %{id: 1, quest2RewardTypeId: 2, objectId: 177, objectAmount: 100, flags: 0}
        }
      }

      assert Bags.reward_slots(info, 0) == 0
      assert Bags.reward_slots(nil, 0) == 0
    end
  end

  describe "candidates/3" do
    test "junk first, then gear the class can't wear, then common items; quest items never" do
      bag = [
        item(1, @reagent, 0),
        item(2, @quest_item, 1),
        item(3, @light_chest, 2),
        item(4, @junk, 3)
      ]

      assert [{1, %{item_id: @junk}}, {2, %{item_id: @light_chest}}, {3, %{item_id: @reagent}}] =
               Bags.candidates(bag, [], ctx())
    end

    test "an item an active quest needs is kept, whatever its quality" do
      bag = [item(1, @reagent, 0), item(2, @other_reagent, 1)]

      assert [{3, %{item_id: @reagent}}] =
               Bags.candidates(bag, [], ctx(MapSet.new([@other_reagent])))
    end

    test "gear no better than what is worn goes; an upgrade for an empty slot stays" do
      [slot | _] =
        BezgelorProtocol.EquippedSlot.indexes(BezgelorData.Store.get_item_slot(@heavy_same))

      worn = [item(10, @heavy_same, slot)]
      assert [{2, %{item_id: @heavy}}] = Bags.candidates([item(1, @heavy, 0)], worn, ctx())
      assert [] = Bags.candidates([item(1, @heavy, 0)], [], ctx())
    end

    test "the cheapest common items go first" do
      bag = [item(1, @reagent, 0, %{quantity: 50}), item(2, @reagent, 1, %{quantity: 1})]
      assert [{3, %{id: 2}}, {3, %{id: 1}}] = Bags.candidates(bag, [], ctx())
    end

    test "a bag goes only as a spare: all four bag slots hold one at least as big" do
      worn = for {s, n} <- Enum.with_index(17..20), do: item(20 + n, @bag6, s, %{max_stack: 6})
      assert [{2, %{item_id: @bag4}}] = Bags.candidates([item(1, @bag4, 0)], worn, ctx())

      smaller = for {s, n} <- Enum.with_index(17..20), do: item(20 + n, @bag4, s, %{max_stack: 4})
      assert [] = Bags.candidates([item(1, @bag6, 0)], smaller, ctx())
    end
  end

  describe "protected?/2 and needed_items/1" do
    test "quest items (Item2Family 24) and the items a quest pushes are protected" do
      assert Bags.protected?(@quest_item, MapSet.new())
      refute Bags.protected?(@junk, MapSet.new())

      # 3668 pushes its Datachron Tracking Program (6912) on accept (Quest2 pushed_itemId0).
      needed = Bags.needed_items([Knowledge.info(3668), nil])
      assert MapSet.member?(needed, 6912)
      assert Bags.protected?(6912, needed)
    end
  end

  describe "bag_moves/3" do
    test "a bag goes into an empty bag slot" do
      assert [{%{item_id: @bag6}, 17}] = Bags.bag_moves([item(1, @bag6, 0)], [], 0)
    end

    test "a bigger bag replaces the smallest worn one when the inventory can take it back" do
      worn =
        [item(20, @bag6, 17, %{max_stack: 6})] ++
          for s <- 18..20, do: item(s, @bag4, s, %{max_stack: 4})

      assert [{%{item_id: @bag6}, 18}] = Bags.bag_moves([item(1, @bag6, 0)], worn, 4)
      assert [] = Bags.bag_moves([item(1, @bag6, 0)], worn, 3)
      assert [] = Bags.bag_moves([item(1, @bag4, 0)], worn, 10)
    end

    test "items that are not bags are never moved into a bag slot" do
      assert [] = Bags.bag_moves([item(1, @junk, 0), item(2, @heavy, 1)], [], 5)
    end
  end
end
