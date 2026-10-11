defmodule BezgelorDb.Schema.AccountGenericUnlock do
  @moduledoc """
  A generic unlock an account owns (NexusForever `AccountGenericUnlockModel`):
  a GenericUnlockEntry.tbl id. Every entry in the client's table is a dye
  (type 1) whose `unlockObject` is the DyeColorRamp it unlocks.
  """

  use Ecto.Schema
  import Ecto.Changeset

  @type t :: %__MODULE__{}

  schema "account_generic_unlocks" do
    belongs_to :account, BezgelorDb.Schema.Account
    field :entry_id, :integer

    timestamps(type: :utc_datetime, updated_at: false)
  end

  def changeset(row, attrs) do
    row
    |> cast(attrs, [:account_id, :entry_id])
    |> validate_required([:account_id, :entry_id])
    |> foreign_key_constraint(:account_id)
    |> unique_constraint([:account_id, :entry_id])
  end
end
