defmodule BezgelorDb.Repo.Migrations.GameTwoFactor do
  @moduledoc """
  Game-login 2-Step Verification (issue #21, docs/research/2026-10-11-game-2fa.md):

  - `accounts.totp_last_step`: the last accepted TOTP time step, for replay
    protection (a code is accepted once, and never an older one after it);
  - `accounts.totp_failed_attempts` and `totp_locked_until`: the per-account
    attempt limit shared by the game client and the portal;
  - `account_trusted_ips`: addresses that skip the code for a while after a
    successful 2-step login ("Remember current IP", the client's checkbox).
  """
  use Ecto.Migration

  def change do
    alter table(:accounts) do
      add :totp_last_step, :bigint
      add :totp_failed_attempts, :integer, null: false, default: 0
      add :totp_locked_until, :utc_datetime
    end

    create table(:account_trusted_ips) do
      add :account_id, references(:accounts, on_delete: :delete_all), null: false
      add :ip, :string, null: false
      add :expires_at, :utc_datetime, null: false
      add :last_used_at, :utc_datetime

      timestamps(type: :utc_datetime)
    end

    create unique_index(:account_trusted_ips, [:account_id, :ip])
  end
end
