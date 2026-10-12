defmodule BezgelorDb.Schema.AccountDailyLogin do
  @moduledoc """
  An account's daily login progress: the days it has logged in on (`total_days`,
  each calendar day in UTC counts once), the current run (`streak_days`), the last
  day counted, and how many days' rewards were claimed (`claimed_through`).
  """
  use Ecto.Schema

  @primary_key {:account_id, :id, autogenerate: false}
  @type t :: %__MODULE__{}

  schema "account_daily_logins" do
    field :total_days, :integer, default: 0
    field :streak_days, :integer, default: 0
    field :last_login_on, :date
    field :claimed_through, :integer, default: 0

    timestamps(type: :utc_datetime)
  end
end
