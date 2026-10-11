defmodule BezgelorDb.Schema.AccountPendingItem do
  @moduledoc """
  An account item waiting to be claimed (the client's pending item groups:
  gifts and purchases). The client claims it by `transaction_id`
  (`ClientPendingAccountItemClaim`); claiming moves it to the account inventory.
  """

  use Ecto.Schema
  import Ecto.Changeset

  @type t :: %__MODULE__{}

  schema "account_pending_items" do
    belongs_to :account, BezgelorDb.Schema.Account
    field :account_item_id, :integer
    field :transaction_id, :string
    field :group_id, :integer, default: 0
    field :giftable, :boolean, default: false

    timestamps(type: :utc_datetime, updated_at: false)
  end

  def changeset(row, attrs) do
    row
    |> cast(attrs, [:account_id, :account_item_id, :transaction_id, :group_id, :giftable])
    |> validate_required([:account_id, :account_item_id, :transaction_id])
    |> foreign_key_constraint(:account_id)
    |> unique_constraint([:account_id, :transaction_id])
  end
end
