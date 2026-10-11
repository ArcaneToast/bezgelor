defmodule BezgelorWorld.VendorTest do
  @moduledoc "NexusForever vendor logic on the inventory model (no database)."
  use ExUnit.Case, async: true

  alias BezgelorProtocol.Packets.World.{
    ServerBuybackItemRemoved,
    ServerBuybackItemUpdated,
    ServerItemDelete,
    ServerItemError,
    ServerVendorItemsUpdated
  }

  alias BezgelorWorld.{Inventory, Vendor}

  # Supply Officer Mazzu (NexusForever world DB entity 263029)
  @mazzu 24491
  # Mazzu's first item: power level 5, quality 2, vendor multiplier 1.4
  @item 13179

  defp model(items \\ []) do
    Inventory.new(
      1,
      for {id, item_id, slot, qty} <- items do
        %{
          id: id,
          item_id: item_id,
          container_type: :bag,
          slot: slot,
          quantity: qty,
          max_stack: 1,
          durability: 100,
          bound: false
        }
      end
    )
  end

  test "prices follow ItemInfo.CalculateVendorAmount (GameFormula 1078, 1026)" do
    # 7.5 x 5^2 x quality 2 x 1.4 = 525; sell x 0.15
    assert Vendor.buy_price(@item) == [{1, 525}, {0, 0}]
    assert Vendor.sell_price(@item) == [{1, 78}, {1, 0}]
    assert Vendor.buy_stack_count(@item) == 1
  end

  test "calculated prices are at least 1 copper, as the client computes them" do
    # PL 1, quality 2: 7.5 x 2 x the multipliers rounds down to 0 without the minimum
    assert [{1, buy}, _] = Vendor.buy_price(4_886)
    assert buy >= 1
    assert [{1, sell}, _] = Vendor.sell_price(4_886)
    assert sell >= 1
    assert Vendor.item_value(4_886) == buy
  end

  test "opening a vendor with NexusForever data" do
    assert {:ok, %ServerVendorItemsUpdated{guid: 77} = packet} = Vendor.open(@mazzu, 77)
    assert length(packet.categories) == 4
    assert length(packet.items) == 24
    assert %{index: 1, category_index: 1, item_id: @item} = hd(packet.items)
    assert Vendor.open(999_999_999, 77) == :error
    assert Vendor.selected_unit() == 77
  end

  test "a vendor without published stock opens an empty shop (sell, buyback and repair work)" do
    # Armorer Thaako in Gallow
    assert {:ok, %ServerVendorItemsUpdated{guid: 88, categories: [], items: []} = packet} =
             Vendor.open(21_264, 88)

    assert packet.sell_price_multiplier == 1.0
    assert Vendor.selected_unit() == 88

    assert {:ok, _model, [{1, 78}], _} =
             Vendor.sell(model([{5, @item, 2, 1}]), %{location: 1, bag_index: 2}, 1)
  end

  test "a damaged item sells for less: the repair cost comes off (the client's GetSellPrice)" do
    {:ok, _} = Vendor.open(@mazzu, 77)

    damaged = fn durability ->
      Inventory.new(1, [
        %{
          id: 5,
          item_id: @item,
          container_type: :bag,
          slot: 2,
          quantity: 1,
          max_stack: 1,
          durability: durability,
          bound: false
        }
      ])
    end

    # 78 copper new; the client shows 23 of its 25 points at 90% (repair 11), 13
    # points at 50% (repair 63) and none at 0% (repair 131, more than it fetches)
    assert {:ok, _, [{1, 78}], _} = Vendor.sell(damaged.(100), %{location: 1, bag_index: 2}, 1)
    assert {:ok, _, [{1, 67}], _} = Vendor.sell(damaged.(90), %{location: 1, bag_index: 2}, 1)
    assert {:ok, _, [{1, 15}], _} = Vendor.sell(damaged.(50), %{location: 1, bag_index: 2}, 1)
    assert {:ok, _, [], _} = Vendor.sell(damaged.(0), %{location: 1, bag_index: 2}, 1)
  end

  test "purchase charges credits and creates the item" do
    assert {:ignore, :no_vendor} = Vendor.purchase(model(), %{1 => 10_000}, 1, 1)
    {:ok, _} = Vendor.open(@mazzu, 77)

    assert {:ignore, :cannot_afford} = Vendor.purchase(model(), %{1 => 524}, 1, 1)
    assert {:ignore, :no_item} = Vendor.purchase(model(), %{1 => 10_000}, 99, 1)

    assert {:ok, model, [{1, -1050}], []} = Vendor.purchase(model(), %{1 => 10_000}, 1, 2)
    assert [{:item_add, _, :no_reason}, {:item_add, _, :no_reason}] = model.packets
  end

  test "purchase into a full inventory fails before charging" do
    {:ok, _} = Vendor.open(@mazzu, 77)
    full = model(for i <- 0..15, do: {100 + i, 447, i, 1})

    assert {:error, %ServerItemError{error_code: :item_inventory_full}} =
             Vendor.purchase(full, %{1 => 10_000}, 1, 1)
  end

  test "sell, then buy back" do
    {:ok, _} = Vendor.open(@mazzu, 77)

    assert {:ok, model, [{1, 78}], [%ServerBuybackItemUpdated{item: item}]} =
             Vendor.sell(model([{5, @item, 2, 1}]), %{location: 1, bag_index: 2}, 1)

    assert model.packets == [%ServerItemDelete{guid: 5, reason: :vendor}]
    assert %{unique_id: 1, item_id: @item, quantity: 1, currencies: [{1, 78}]} = item

    assert {:ignore, :cannot_afford} = Vendor.buyback(model(), %{1 => 10}, 1)

    assert {:ok, model, [{1, -78}], [%ServerBuybackItemRemoved{unique_id: 1}]} =
             Vendor.buyback(model(), %{1 => 100}, 1)

    assert [{:item_add, _, :no_reason}] = model.packets
    assert {:ignore, :no_item} = Vendor.buyback(model(), %{1 => 100}, 1)
  end

  test "selling part of a stack keeps the rest" do
    {:ok, _} = Vendor.open(@mazzu, 77)

    assert {:ok, model, _, _} =
             Vendor.sell(model([{5, 987, 0, 12}]), %{location: 1, bag_index: 0}, 5)

    assert [%{guid: 5, stack_count: 7, reason: :vendor}] = model.packets
  end

  test "buyback items expire after 30 minutes" do
    {:ok, _} = Vendor.open(@mazzu, 77)
    {:ok, _, _, _} = Vendor.sell(model([{5, @item, 2, 1}]), %{location: 1, bag_index: 2}, 1)
    assert Vendor.expire_buyback() == []
    later = System.monotonic_time(:millisecond) + 1_800_000
    assert [%ServerBuybackItemRemoved{unique_id: 1}] = Vendor.expire_buyback(later)
    assert Vendor.session().buyback == []
  end
end
