defmodule BezgelorDb.Schema.MarketOrder do
  @moduledoc """
  A commodity exchange order (CX). A sell order holds `remaining` units of the
  item (taken from the seller's bags when it was posted); a buy order holds
  `remaining * unit_price` credits (taken from the buyer's purse). Nothing else
  holds them, so the rows are the escrow.

  `status`: `"open"`, `"filled"`, `"cancelled"` or `"expired"`. Orders match by
  price, then by `id` (time of posting).
  """
  use Ecto.Schema
  import Ecto.Changeset

  alias BezgelorDb.Schema.Character

  @type t :: %__MODULE__{}

  schema "market_orders" do
    belongs_to :character, Character
    field :item_id, :integer
    field :side, Ecto.Enum, values: [:buy, :sell]
    field :unit_price, :integer
    field :quantity, :integer
    field :remaining, :integer
    field :tax_paid, :integer, default: 0
    field :status, Ecto.Enum, values: [:open, :filled, :cancelled, :expired], default: :open
    field :listed_at, :utc_datetime_usec
    field :expires_at, :utc_datetime_usec
    field :closed_at, :utc_datetime_usec

    timestamps(type: :utc_datetime_usec)
  end

  @fields [:character_id, :item_id, :side, :unit_price, :quantity, :remaining, :tax_paid, :status, :listed_at, :expires_at, :closed_at]

  @doc false
  def changeset(order, attrs) do
    order
    |> cast(attrs, @fields)
    |> validate_required([:character_id, :item_id, :side, :unit_price, :quantity, :remaining, :listed_at, :expires_at])
    |> validate_number(:unit_price, greater_than: 0)
    |> validate_number(:quantity, greater_than: 0)
    |> validate_number(:remaining, greater_than_or_equal_to: 0)
    |> foreign_key_constraint(:character_id)
  end

  @doc "Credits a buy order holds."
  @spec escrow(t()) :: non_neg_integer()
  def escrow(%__MODULE__{side: :buy, remaining: remaining, unit_price: price, status: :open}), do: remaining * price
  def escrow(_), do: 0
end
