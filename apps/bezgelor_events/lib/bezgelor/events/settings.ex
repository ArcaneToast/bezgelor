defmodule Bezgelor.Events.Settings do
  @moduledoc "Small persistent settings of the event stream (`event_settings`): the IP salt."

  alias BezgelorDb.Repo

  @doc "The stored value of `key`, creating it with `fun.()` the first time."
  @spec get_or_create(String.t(), (-> String.t())) :: String.t()
  def get_or_create(key, fun) do
    case Repo.query!("SELECT value FROM event_settings WHERE key = $1", [key]) do
      %{rows: [[value]]} ->
        value

      _ ->
        Repo.query!(
          "INSERT INTO event_settings (key, value, inserted_at) VALUES ($1, $2, now()) ON CONFLICT (key) DO NOTHING",
          [key, fun.()]
        )

        %{rows: [[value]]} = Repo.query!("SELECT value FROM event_settings WHERE key = $1", [key])
        value
    end
  end
end
