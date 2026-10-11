defmodule BezgelorDb.Schema.AccountCostumeUnlock do
  @moduledoc """
  A costume item an account has unlocked for its wardrobe (NexusForever
  `AccountCostumeUnlockModel`): an Item2.tbl id. Account-wide, so every
  character of the account can use it.
  """

  use Ecto.Schema
  import Ecto.Changeset

  @type t :: %__MODULE__{}

  schema "account_costume_unlocks" do
    belongs_to :account, BezgelorDb.Schema.Account
    field :item_id, :integer

    timestamps(type: :utc_datetime, updated_at: false)
  end

  def changeset(row, attrs) do
    row
    |> cast(attrs, [:account_id, :item_id])
    |> validate_required([:account_id, :item_id])
    |> foreign_key_constraint(:account_id)
    |> unique_constraint([:account_id, :item_id])
  end
end
