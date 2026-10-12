defmodule BezgelorDb.Marketplace.Settings do
  @moduledoc """
  The numbers the marketplace runs on, with the client's own values as defaults
  (the Lua constants `MarketplaceLib.k*`, which the client reads from
  GameFormula rows 1074, 1075, 1081 and 1130). The world server builds one from
  the game tables and config (`BezgelorWorld.Marketplace.Rules.settings/0`);
  tests use the defaults. Integer arithmetic only: copper never turns into a
  float.

    * `rake_pct` - the cut of a sale the seller pays, in percent
      (`kCommodityAuctionRake` and `kItemAuctionRake`, GameFormula 1075: 12).
    * `buy_tax_ppm`, `buy_tax_min` - the tax a buy order pays when it is posted,
      parts per million of its total and a minimum in copper
      (`kfCommodityBuyOrderTaxMultiplier` 0.02 and `knCommodityBuyOrderTaxMinimum`
      500, GameFormula 1130).
    * `order_days`, `auction_days` - how long an order or auction lasts
      (`kCommodityOrderListTimeDays`, `kItemAuctionListTimeDays`, GameFormula
      1074: 7 each).
    * `max_quantity` - the most units in one order (`kMaxCommodityOrder`,
      GameFormula 1081: 200).
    * `mail_days` - how long the mail the marketplace sends lasts before it
      expires (the mail system's 30 days).
    * `mail_sender_commodity`, `mail_sender_auction` - the names the mail comes from.
    * `max_stack`, `item_name` - functions from an item id (the database layer
      does not know the item tables): the stack size mail attachments split at,
      and the name used in mail subjects.
  """

  defstruct rake_pct: 12,
            buy_tax_ppm: 20_000,
            buy_tax_min: 500,
            order_days: 7,
            auction_days: 7,
            max_quantity: 200,
            mail_days: 30,
            mail_sender_commodity: "Commodities Exchange",
            mail_sender_auction: "Auction House",
            max_stack: &__MODULE__.default_max_stack/1,
            item_name: &__MODULE__.default_item_name/1

  @type t :: %__MODULE__{}

  @doc false
  def default_max_stack(_item_id), do: 1
  @doc false
  def default_item_name(item_id), do: "item #{item_id}"

  @doc "The seller's cut of a sale of `total` copper (rounded down)."
  @spec cut(t(), non_neg_integer()) :: non_neg_integer()
  def cut(%__MODULE__{rake_pct: pct}, total), do: div(total * pct, 100)

  @doc "The tax a buy order of `total` copper pays: its share, at least the minimum."
  @spec buy_tax(t(), non_neg_integer()) :: non_neg_integer()
  def buy_tax(%__MODULE__{buy_tax_ppm: ppm, buy_tax_min: min}, total), do: max(div(total * ppm, 1_000_000), min)
end
