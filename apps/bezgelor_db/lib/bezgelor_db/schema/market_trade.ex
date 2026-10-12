defmodule BezgelorDb.Schema.MarketTrade do
  @moduledoc """
  One match on the commodity exchange: `quantity` units at `unit_price`, the
  seller's cut `fee` taken from `total`. The price history the exchange keeps;
  it outlives the orders and the characters (ids without a foreign key).
  """
  use Ecto.Schema

  @type t :: %__MODULE__{}

  schema "market_trades" do
    field :item_id, :integer
    field :unit_price, :integer
    field :quantity, :integer
    field :total, :integer
    field :fee, :integer
    field :buy_order_id, :integer
    field :sell_order_id, :integer
    field :buyer_id, :integer
    field :seller_id, :integer
    field :at, :utc_datetime_usec
  end
end
