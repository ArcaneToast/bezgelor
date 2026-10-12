defmodule BezgelorProtocol.Packets.World.ClientMarketplace do
  @moduledoc """
  Readers for the client's commodity exchange and auction house messages, in the
  client's own layout (its pack functions; `docs/community/protocol/families/marketplace.md`;
  bit-packed, no byte alignment). `read(opcode, payload)` returns `{:ok, map}`.

  | Opcode | Message | Fields |
  |---|---|---|
  | 0x0093 | ClientCommodityOrderCancel | order id u64, item 18, buy order 1 |
  | 0x0094 | ClientAuctionCancel | item 18, auction id u64 |
  | 0x03E6 | ClientRequestCommodityInfo | item 18 |
  | 0x03EC | ClientRequestOwnedCommodityOrders | (empty) |
  | 0x03ED | ClientRequestOwnedItemAuctions | (empty) |
  | 0x055E | ClientAuctionBuyOrderSubmit | item 18, auction id u64, amount offered u64 |
  | 0x06DA | ClientCommoditySellOrderSubmit | a CommodityOrder (372 bits): buy and sell orders both |
  | 0x06DC | ClientAuctionSellOrderSubmit | item guid u64, minimum bid u64, buyout price u64 |
  | 0x07DC | ClientAuctionsByFilterRequest | see `read_search/1` |

  NexusForever reads `ClientAuctionCancel` as auction id then item; the client
  packs the item (18 bits) first.
  """

  alias BezgelorProtocol.PacketReader

  # The client allows 10 item ids and 6 filters per search (MarketplaceLib.kAuctionSearchMaxIds
  # and kAuctionSearchMaxFilters); a hostile count must not make the reader loop.
  @max_list 64

  @doc "The most ids or filters a search request may carry before it is refused."
  def max_list, do: @max_list

  @spec read(atom(), binary()) :: {:ok, map()} | {:error, term()}
  def read(opcode, payload), do: do_read(opcode, PacketReader.new(payload))

  defp do_read(:client_commodity_order_cancel, r) do
    with {:ok, id, r} <- PacketReader.read_uint64(r),
         {:ok, item, r} <- PacketReader.read_bits(r, 18),
         {:ok, buy, _r} <- PacketReader.read_bits(r, 1),
         do: {:ok, %{order_id: id, item_id: item, buy?: buy == 1}}
  end

  defp do_read(:client_auction_cancel, r) do
    with {:ok, item, r} <- PacketReader.read_bits(r, 18),
         {:ok, id, _r} <- PacketReader.read_uint64(r),
         do: {:ok, %{item_id: item, auction_id: id}}
  end

  defp do_read(:client_request_commodity_info, r) do
    with {:ok, item, _r} <- PacketReader.read_bits(r, 18), do: {:ok, %{item_id: item}}
  end

  defp do_read(op, _r) when op in [:client_request_owned_commodity_orders, :client_request_owned_item_auctions],
    do: {:ok, %{}}

  defp do_read(:client_auction_buy_order_submit, r) do
    with {:ok, item, r} <- PacketReader.read_bits(r, 18),
         {:ok, id, r} <- PacketReader.read_uint64(r),
         {:ok, amount, _r} <- PacketReader.read_uint64(r),
         do: {:ok, %{item_id: item, auction_id: id, amount: amount}}
  end

  defp do_read(:client_commodity_sell_order_submit, r) do
    with {:ok, id, r} <- PacketReader.read_uint64(r),
         {:ok, item, r} <- PacketReader.read_bits(r, 18),
         {:ok, quantity, r} <- PacketReader.read_uint32(r),
         {:ok, per_unit, r} <- PacketReader.read_uint64(r),
         {:ok, price, r} <- PacketReader.read_uint64(r),
         {:ok, buy, r} <- PacketReader.read_bits(r, 1),
         {:ok, immediate, r} <- PacketReader.read_bits(r, 1),
         {:ok, listed, r} <- PacketReader.read_uint64(r),
         {:ok, expires, _r} <- PacketReader.read_uint64(r) do
      {:ok,
       %{
         order_id: id,
         item_id: item,
         quantity: quantity,
         price_per_unit: per_unit,
         price: price,
         buy?: buy == 1,
         force_immediate?: immediate == 1,
         listed_at: listed,
         expires_at: expires
       }}
    end
  end

  defp do_read(:client_auction_sell_order_submit, r) do
    with {:ok, guid, r} <- PacketReader.read_uint64(r),
         {:ok, min_bid, r} <- PacketReader.read_uint64(r),
         {:ok, buyout, _r} <- PacketReader.read_uint64(r),
         do: {:ok, %{item_guid: guid, min_bid: min_bid, buyout: buyout}}
  end

  defp do_read(:client_auctions_by_filter_request, r), do: read_search(r)

  defp do_read(op, _r), do: {:error, {:unknown_marketplace_message, op}}

  @doc """
  ClientAuctionsByFilterRequest:

  ```
  FamilyId 14, CategoryId 14, TypeId 14, IdCount u32, ItemIds u32[IdCount],
  FilterCount u32, AuctionFilter[FilterCount], ReverseSort u32 (bit 0),
  Sort 3 (0 MinBid, 1 Buyout, 2 TimeLeft, 3 Property), SortProperty 8, Page u32 (0-based)
  ```

  AuctionFilter: `Type 3` then, by type: 0 and 1 property min / max
  (`property 8, value float32`), 2 level (`min u32, max u32`), 3 quality
  (`min 4, max 4`), 4 rune slot (`type 5, minimum u32`), 5 buyout max
  (`price u64`), 6 equippable by (`race 14, class 14, faction 14, level u32`).
  Filters come back as `{kind, ...}` tuples.
  """
  @spec read_search(PacketReader.t()) :: {:ok, map()} | {:error, term()}
  def read_search(r) do
    with {:ok, family, r} <- PacketReader.read_bits(r, 14),
         {:ok, category, r} <- PacketReader.read_bits(r, 14),
         {:ok, type, r} <- PacketReader.read_bits(r, 14),
         {:ok, id_count, r} <- PacketReader.read_uint32(r),
         true <- id_count <= @max_list || {:error, {:too_many_ids, id_count}},
         {:ok, ids, r} <- read_n(r, id_count, &PacketReader.read_uint32/1),
         {:ok, filter_count, r} <- PacketReader.read_uint32(r),
         true <- filter_count <= @max_list || {:error, {:too_many_filters, filter_count}},
         {:ok, filters, r} <- read_n(r, filter_count, &read_filter/1),
         {:ok, reverse, r} <- PacketReader.read_uint32(r),
         {:ok, sort, r} <- PacketReader.read_bits(r, 3),
         {:ok, sort_property, r} <- PacketReader.read_bits(r, 8),
         {:ok, page, _r} <- PacketReader.read_uint32(r) do
      {:ok,
       %{
         family_id: family,
         category_id: category,
         type_id: type,
         item_ids: ids,
         filters: filters,
         reverse?: Bitwise.band(reverse, 1) == 1,
         sort: sort_name(sort),
         sort_property: sort_property,
         page: page
       }}
    end
  end

  defp sort_name(0), do: :min_bid
  defp sort_name(1), do: :buyout
  defp sort_name(2), do: :time_left
  defp sort_name(3), do: :property
  defp sort_name(_), do: :min_bid

  defp read_filter(r) do
    with {:ok, type, r} <- PacketReader.read_bits(r, 3) do
      read_filter(type, r)
    end
  end

  defp read_filter(type, r) when type in [0, 1] do
    with {:ok, property, r} <- PacketReader.read_bits(r, 8),
         {:ok, value, r} <- PacketReader.read_float32(r) do
      {:ok, {if(type == 0, do: :property_min, else: :property_max), property, value}, r}
    end
  end

  defp read_filter(2, r) do
    with {:ok, min, r} <- PacketReader.read_uint32(r),
         {:ok, max, r} <- PacketReader.read_uint32(r),
         do: {:ok, {:level, min, max}, r}
  end

  defp read_filter(3, r) do
    with {:ok, min, r} <- PacketReader.read_bits(r, 4),
         {:ok, max, r} <- PacketReader.read_bits(r, 4),
         do: {:ok, {:quality, min, max}, r}
  end

  defp read_filter(4, r) do
    with {:ok, kind, r} <- PacketReader.read_bits(r, 5),
         {:ok, min, r} <- PacketReader.read_uint32(r),
         do: {:ok, {:rune_slot, kind, min}, r}
  end

  defp read_filter(5, r) do
    with {:ok, price, r} <- PacketReader.read_uint64(r), do: {:ok, {:buyout_max, price}, r}
  end

  defp read_filter(6, r) do
    with {:ok, race, r} <- PacketReader.read_bits(r, 14),
         {:ok, class, r} <- PacketReader.read_bits(r, 14),
         {:ok, faction, r} <- PacketReader.read_bits(r, 14),
         {:ok, level, r} <- PacketReader.read_uint32(r),
         do: {:ok, {:equippable_by, race, class, faction, level}, r}
  end

  defp read_filter(type, _r), do: {:error, {:unknown_auction_filter, type}}

  defp read_n(r, n, fun), do: read_n(r, n, fun, [])
  defp read_n(r, 0, _fun, acc), do: {:ok, Enum.reverse(acc), r}

  defp read_n(r, n, fun, acc) do
    with {:ok, value, r} <- fun.(r), do: read_n(r, n - 1, fun, [value | acc])
  end
end
