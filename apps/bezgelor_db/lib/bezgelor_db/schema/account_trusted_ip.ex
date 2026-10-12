defmodule BezgelorDb.Schema.AccountTrustedIp do
  @moduledoc """
  An address that skips the game login's 2-Step Verification code until
  `expires_at` (the client's "Remember current IP" checkbox, or added from the
  portal with a code). See `BezgelorDb.TwoFactor`.
  """
  use Ecto.Schema

  @type t :: %__MODULE__{}

  schema "account_trusted_ips" do
    belongs_to :account, BezgelorDb.Schema.Account
    field :ip, :string
    field :expires_at, :utc_datetime
    field :last_used_at, :utc_datetime

    timestamps(type: :utc_datetime)
  end
end
