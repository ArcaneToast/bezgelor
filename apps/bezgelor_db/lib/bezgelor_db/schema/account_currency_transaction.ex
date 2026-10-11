defmodule BezgelorDb.Schema.AccountCurrencyTransaction do
  @moduledoc """
  One change of an account currency balance: what changed (`delta`), the
  balance after it, and why (`reason`, the `actor` that did it and free-form
  `details`). The trail behind the portal's grant and revoke, and the data a
  currency-flow page reads.
  """

  use Ecto.Schema

  @type t :: %__MODULE__{}

  schema "account_currency_transactions" do
    belongs_to :account, BezgelorDb.Schema.Account
    field :currency_id, :integer
    field :delta, :integer
    field :balance, :integer
    field :reason, :string
    field :actor, :string
    field :details, :map, default: %{}

    timestamps(type: :utc_datetime, updated_at: false)
  end
end
