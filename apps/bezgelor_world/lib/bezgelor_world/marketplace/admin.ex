defmodule BezgelorWorld.Marketplace.Admin do
  @moduledoc """
  What the portal's marketplace page (`/admin/marketplace`) shows and does:
  the open commodity orders and auctions with names, what the marketplace
  holds, the exchanges' switches, and the staff actions that cancel an order
  or a listing with a refund (through the same transactions as a player's
  cancel, so the owner is mailed what the row held and, if online, told). The
  portal writes the audit log entry.
  """

  alias Bezgelor.Events.Query
  alias BezgelorDb.Marketplace, as: Db
  alias BezgelorWorld.Marketplace
  alias BezgelorWorld.Marketplace.Rules

  @doc "Open commodity orders for the page (newest first), each with the owner's name and the item's name."
  @spec orders(keyword()) :: [map()]
  def orders(opts \\ []) do
    rows = Db.list_orders(opts)

    Enum.map(rows, fn o ->
      %{
        id: o.id,
        character_id: o.character_id,
        character: o.character && o.character.name,
        item_id: o.item_id,
        item: Rules.item_name(o.item_id),
        side: o.side,
        quantity: o.quantity,
        remaining: o.remaining,
        unit_price: o.unit_price,
        value: o.remaining * o.unit_price,
        listed_at: o.listed_at,
        expires_at: o.expires_at
      }
    end)
  end

  @doc "Open auctions for the page (newest first), with the seller's and the leader's names."
  @spec auctions(keyword()) :: [map()]
  def auctions(opts \\ []) do
    rows = Db.list_auctions(opts)
    names = Db.character_names(rows |> Enum.map(& &1.top_bidder_id) |> Enum.reject(&is_nil/1))

    Enum.map(rows, fn a ->
      %{
        id: a.id,
        seller_id: a.seller_id,
        seller: a.seller && a.seller.name,
        item_id: a.item_id,
        item: Rules.item_name(a.item_id),
        quantity: a.quantity,
        min_bid: a.min_bid,
        buyout: a.buyout,
        current_bid: a.current_bid,
        top_bidder_id: a.top_bidder_id,
        top_bidder: Map.get(names, a.top_bidder_id),
        bids: a.bid_count,
        listed_at: a.listed_at,
        expires_at: a.expires_at
      }
    end)
  end

  @doc "What the marketplace holds now (`BezgelorDb.Marketplace.holdings/0`) with item names."
  @spec holdings() :: map()
  def holdings do
    h = Db.holdings()
    Map.put(h, :named_items, h.items |> Enum.map(fn {id, n} -> %{item_id: id, item: Rules.item_name(id), units: n} end) |> Enum.sort_by(&(-&1.units)))
  end

  @doc "Trade and fee statistics from the event stream for the last `hours` hours."
  @spec activity(pos_integer()) :: map()
  def activity(hours) do
    to = DateTime.utc_now()
    from = DateTime.add(to, -hours * 3600, :second)
    %{top_items: Query.market_top_items(from, to, 10), activity: Query.market_activity(from, to)}
  end

  @doc "Trades per bucket from the event stream (volume and price charts); `item_id` nil is every commodity."
  @spec trade_series(pos_integer(), integer() | nil) :: [map()]
  def trade_series(hours, item_id) do
    to = DateTime.utc_now()
    from = DateTime.add(to, -hours * 3600, :second)
    bucket = if hours <= 72, do: "hour", else: "day"
    Query.market_trades(from, to, bucket, item_id)
  end

  @doc "Cancel any open commodity order (refund by mail). `{:ok, result}` or `{:error, :not_found}`."
  @spec cancel_order(integer(), integer()) :: {:ok, map()} | {:error, term()}
  def cancel_order(order_id, admin_account_id), do: Marketplace.admin_cancel_order(order_id, admin_account_id)

  @doc "Cancel any open auction (the bid back to its leader, the item back to the seller). `{:ok, result}` or `{:error, :not_found}`."
  @spec cancel_auction(integer(), integer()) :: {:ok, map()} | {:error, term()}
  def cancel_auction(auction_id, admin_account_id), do: Marketplace.admin_cancel_auction(auction_id, admin_account_id)
end
