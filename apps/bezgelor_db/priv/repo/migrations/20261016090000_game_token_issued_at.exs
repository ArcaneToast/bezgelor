defmodule BezgelorDb.Repo.Migrations.GameTokenIssuedAt do
  @moduledoc """
  Issue #105: the realm game token is single-use and short-lived. `issued_at` is stamped
  when the STS issues the token (`RequestGameToken`); the realm server consumes the token
  with one conditional UPDATE and refuses it after `:game_token_ttl_seconds`.
  """
  use Ecto.Migration

  def change do
    alter table(:accounts) do
      add :game_token_issued_at, :utc_datetime_usec
    end
  end
end
