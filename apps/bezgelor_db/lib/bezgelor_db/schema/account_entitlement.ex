defmodule BezgelorDb.Schema.AccountEntitlement do
  @moduledoc "An account-scope entitlement count (NexusForever `AccountEntitlementModel`); Entitlement.tbl id."

  use Ecto.Schema
  import Ecto.Changeset

  @type t :: %__MODULE__{}

  schema "account_entitlements" do
    belongs_to :account, BezgelorDb.Schema.Account
    field :entitlement_id, :integer
    field :amount, :integer, default: 0

    timestamps(type: :utc_datetime)
  end

  def changeset(row, attrs) do
    row
    |> cast(attrs, [:account_id, :entitlement_id, :amount])
    |> validate_required([:account_id, :entitlement_id])
    |> validate_number(:amount, greater_than_or_equal_to: 0)
    |> foreign_key_constraint(:account_id)
    |> unique_constraint([:account_id, :entitlement_id])
  end
end
