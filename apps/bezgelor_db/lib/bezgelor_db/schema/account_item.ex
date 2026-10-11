defmodule BezgelorDb.Schema.AccountItem do
  @moduledoc """
  An item in an account's account inventory (the client's `ServerAccountItems`
  rows): its row id is the `UserInventoryId` the client takes it by, and
  `account_item_id` the AccountItem.tbl row that says what it grants (an item,
  an entitlement or an account currency). `character_id` binds it to one
  character (the client ignores it).
  """

  use Ecto.Schema
  import Ecto.Changeset

  @type t :: %__MODULE__{}

  schema "account_items" do
    belongs_to :account, BezgelorDb.Schema.Account
    belongs_to :character, BezgelorDb.Schema.Character
    field :account_item_id, :integer

    timestamps(type: :utc_datetime, updated_at: false)
  end

  def changeset(row, attrs) do
    row
    |> cast(attrs, [:account_id, :character_id, :account_item_id])
    |> validate_required([:account_id, :account_item_id])
    |> foreign_key_constraint(:account_id)
  end
end
