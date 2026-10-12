defmodule BezgelorDb.Schema.StorePurchase do
  @moduledoc """
  One storefront purchase: what was bought, who paid, what was charged. The audit
  trail behind the portal's purchase log and the client's purchase history window.
  """
  use Ecto.Schema

  @type t :: %__MODULE__{}

  schema "store_purchases" do
    belongs_to :account, BezgelorDb.Schema.Account
    field :character_id, :integer
    field :offer_id, :integer
    field :offer_name, :string
    field :category_id, :integer
    field :quantity, :integer, default: 1
    field :currency_id, :integer
    field :price, :integer
    field :list_price, :integer
    field :mode, :string
    field :status, :string, default: "completed"
    field :account_item_ids, {:array, :integer}, default: []
    belongs_to :gift_to_account, BezgelorDb.Schema.Account
    field :gift_to_character, :string
    field :bound_character_id, :integer
    field :loyalty_points, :integer, default: 0

    timestamps(type: :utc_datetime, updated_at: false)
  end
end
