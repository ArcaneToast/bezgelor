defmodule BezgelorProtocol.Packets.World.ClientMarketplaceTest do
  @moduledoc """
  The readers for the client's marketplace messages, against the bit layouts of
  the client's pack functions (docs/community/protocol/families/marketplace.md):
  the bytes are written here the way the client writes them.
  """
  use ExUnit.Case, async: true
  @moduletag :no_client_data

  alias BezgelorProtocol.PacketWriter
  alias BezgelorProtocol.Packets.World.ClientMarketplace

  defp bin(writer), do: PacketWriter.to_binary(writer)

  test "ClientCommodityOrderCancel: order id, item (18 bits), buy flag" do
    payload = PacketWriter.new() |> PacketWriter.write_uint64(0xABCDEF012) |> PacketWriter.write_bits(15_891, 18) |> PacketWriter.write_bits(1, 1) |> bin()
    assert {:ok, %{order_id: 0xABCDEF012, item_id: 15_891, buy?: true}} = ClientMarketplace.read(:client_commodity_order_cancel, payload)
    assert 11 == byte_size(payload)
  end

  test "ClientAuctionCancel: the item comes first (NexusForever reads the auction first)" do
    payload = PacketWriter.new() |> PacketWriter.write_bits(13_176, 18) |> PacketWriter.write_uint64(77) |> bin()
    assert {:ok, %{item_id: 13_176, auction_id: 77}} = ClientMarketplace.read(:client_auction_cancel, payload)
  end

  test "the empty requests and the item info request" do
    assert {:ok, %{}} = ClientMarketplace.read(:client_request_owned_commodity_orders, <<>>)
    assert {:ok, %{}} = ClientMarketplace.read(:client_request_owned_item_auctions, <<>>)
    payload = PacketWriter.new() |> PacketWriter.write_bits(262_143, 18) |> bin()
    assert {:ok, %{item_id: 262_143}} = ClientMarketplace.read(:client_request_commodity_info, payload)
  end

  test "ClientAuctionBuyOrderSubmit" do
    payload = PacketWriter.new() |> PacketWriter.write_bits(5, 18) |> PacketWriter.write_uint64(9) |> PacketWriter.write_uint64(1_234_567) |> bin()
    assert {:ok, %{item_id: 5, auction_id: 9, amount: 1_234_567}} = ClientMarketplace.read(:client_auction_buy_order_submit, payload)
  end

  test "ClientAuctionSellOrderSubmit" do
    payload = PacketWriter.new() |> PacketWriter.write_uint64(42) |> PacketWriter.write_uint64(500) |> PacketWriter.write_uint64(0) |> bin()
    assert {:ok, %{item_guid: 42, min_bid: 500, buyout: 0}} = ClientMarketplace.read(:client_auction_sell_order_submit, payload)
  end

  test "ClientCommoditySellOrderSubmit carries a whole CommodityOrder, buy or sell" do
    for {buy, immediate} <- [{1, 0}, {0, 1}] do
      payload =
        PacketWriter.new()
        |> PacketWriter.write_uint64(0)
        |> PacketWriter.write_bits(15_891, 18)
        |> PacketWriter.write_uint32(25)
        |> PacketWriter.write_uint64(1_500)
        |> PacketWriter.write_uint64(37_500)
        |> PacketWriter.write_bits(buy, 1)
        |> PacketWriter.write_bits(immediate, 1)
        |> PacketWriter.write_uint64(11)
        |> PacketWriter.write_uint64(22)
        |> bin()

      assert 47 == byte_size(payload)

      assert {:ok, %{item_id: 15_891, quantity: 25, price_per_unit: 1_500, price: 37_500, buy?: b, force_immediate?: i, listed_at: 11, expires_at: 22}} =
               ClientMarketplace.read(:client_commodity_sell_order_submit, payload)

      assert b == (buy == 1) and i == (immediate == 1)
    end
  end

  describe "ClientAuctionsByFilterRequest" do
    defp search_head(w, ids) do
      w = w |> PacketWriter.write_bits(1, 14) |> PacketWriter.write_bits(2, 14) |> PacketWriter.write_bits(3, 14) |> PacketWriter.write_uint32(length(ids))
      Enum.reduce(ids, w, &PacketWriter.write_uint32(&2, &1))
    end

    defp search_tail(w, filters, opts) do
      w = PacketWriter.write_uint32(w, length(filters))
      w = Enum.reduce(filters, w, fn f, w -> f.(w) end)

      w
      |> PacketWriter.write_uint32(Keyword.get(opts, :reverse, 0))
      |> PacketWriter.write_bits(Keyword.get(opts, :sort, 0), 3)
      |> PacketWriter.write_bits(Keyword.get(opts, :property, 0), 8)
      |> PacketWriter.write_uint32(Keyword.get(opts, :page, 0))
    end

    test "selector, sort and page" do
      payload = PacketWriter.new() |> search_head([10, 20]) |> search_tail([], reverse: 1, sort: 2, page: 3) |> bin()

      assert {:ok, %{family_id: 1, category_id: 2, type_id: 3, item_ids: [10, 20], filters: [], reverse?: true, sort: :time_left, page: 3}} =
               ClientMarketplace.read(:client_auctions_by_filter_request, payload)
    end

    test "every filter kind" do
      filters = [
        fn w -> w |> PacketWriter.write_bits(0, 3) |> PacketWriter.write_bits(42, 8) |> PacketWriter.write_float32(10.5) end,
        fn w -> w |> PacketWriter.write_bits(1, 3) |> PacketWriter.write_bits(7, 8) |> PacketWriter.write_float32(99.0) end,
        fn w -> w |> PacketWriter.write_bits(2, 3) |> PacketWriter.write_uint32(10) |> PacketWriter.write_uint32(20) end,
        fn w -> w |> PacketWriter.write_bits(3, 3) |> PacketWriter.write_bits(2, 4) |> PacketWriter.write_bits(5, 4) end,
        fn w -> w |> PacketWriter.write_bits(4, 3) |> PacketWriter.write_bits(9, 5) |> PacketWriter.write_uint32(1) end,
        fn w -> w |> PacketWriter.write_bits(5, 3) |> PacketWriter.write_uint64(123_456) end,
        fn w -> w |> PacketWriter.write_bits(6, 3) |> PacketWriter.write_bits(1, 14) |> PacketWriter.write_bits(4, 14) |> PacketWriter.write_bits(167, 14) |> PacketWriter.write_uint32(30) end
      ]

      payload = PacketWriter.new() |> search_head([]) |> search_tail(filters, sort: 3, property: 42) |> bin()
      assert {:ok, %{filters: parsed, sort: :property, sort_property: 42}} = ClientMarketplace.read(:client_auctions_by_filter_request, payload)

      assert [
               {:property_min, 42, 10.5},
               {:property_max, 7, 99.0},
               {:level, 10, 20},
               {:quality, 2, 5},
               {:rune_slot, 9, 1},
               {:buyout_max, 123_456},
               {:equippable_by, 1, 4, 167, 30}
             ] = parsed
    end

    test "a hostile count is refused, not looped over" do
      payload = PacketWriter.new() |> PacketWriter.write_bits(0, 14) |> PacketWriter.write_bits(0, 14) |> PacketWriter.write_bits(0, 14) |> PacketWriter.write_uint32(4_000_000_000) |> bin()
      assert {:error, _} = ClientMarketplace.read(:client_auctions_by_filter_request, payload)
    end

    test "a cut-short request is an error" do
      assert {:error, _} = ClientMarketplace.read(:client_auctions_by_filter_request, <<1, 2>>)
    end
  end

  test "an unknown message is an error" do
    assert {:error, {:unknown_marketplace_message, :client_nothing}} = ClientMarketplace.read(:client_nothing, <<>>)
  end
end
