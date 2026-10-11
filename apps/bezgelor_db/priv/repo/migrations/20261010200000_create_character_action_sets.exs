defmodule BezgelorDb.Repo.Migrations.CreateCharacterActionSets do
  use Ecto.Migration

  # A character's Limited Action Sets (NexusForever character_action_set_shortcut):
  # one row per spec, slots as {"slot": spell4_base_id}.
  def change do
    create table(:character_action_sets) do
      add :character_id, references(:characters, on_delete: :delete_all), null: false
      add :spec_index, :smallint, null: false
      add :slots, :map, null: false, default: %{}
      add :amps, {:array, :integer}, null: false, default: []

      timestamps(type: :utc_datetime)
    end

    create unique_index(:character_action_sets, [:character_id, :spec_index])
  end
end
