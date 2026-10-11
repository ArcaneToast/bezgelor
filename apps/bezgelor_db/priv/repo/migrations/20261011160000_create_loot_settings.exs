defmodule BezgelorDb.Repo.Migrations.CreateLootSettings do
  use Ecto.Migration

  # Realm loot multipliers set from the admin portal (BezgelorWorld.Loot.Settings):
  # one row per multiplier (credits, gear, junk, materials). Changes are also
  # written to the admin audit log.
  def change do
    create table(:loot_settings, primary_key: false) do
      add :key, :string, primary_key: true
      add :value, :float, null: false
      add :updated_by_account_id, references(:accounts, on_delete: :nilify_all)

      timestamps(type: :utc_datetime)
    end
  end
end
