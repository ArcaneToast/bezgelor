defmodule BezgelorDb.Schema.AccountCurrency do
  @moduledoc """
  An account's balance of one account currency (NexusForever `AccountCurrencyModel`):
  `currency_id` is the AccountCurrencyType.tbl id (service tokens 9, Omnibits 6,
  NCoins 7, ...). Balances never go negative (database check).
  """

  use Ecto.Schema
  import Ecto.Changeset

  @type t :: %__MODULE__{}

  schema "account_currencies" do
    belongs_to :account, BezgelorDb.Schema.Account
    field :currency_id, :integer
    field :amount, :integer, default: 0

    timestamps(type: :utc_datetime)
  end

  def changeset(row, attrs) do
    row
    |> cast(attrs, [:account_id, :currency_id, :amount])
    |> validate_required([:account_id, :currency_id])
    |> validate_number(:amount, greater_than_or_equal_to: 0)
    |> foreign_key_constraint(:account_id)
    |> unique_constraint([:account_id, :currency_id])
  end
end
