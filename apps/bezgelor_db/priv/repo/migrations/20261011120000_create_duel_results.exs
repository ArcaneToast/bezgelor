defmodule BezgelorDb.Repo.Migrations.CreateDuelResults do
  use Ecto.Migration

  # Finished duels (BezgelorWorld.Zone.Duels): the duel history and per-character
  # standings in the portal. Names are kept with the row so the history reads
  # well after a character is renamed or deleted.
  def change do
    create table(:duel_results) do
      add :challenger_id, references(:characters, on_delete: :nilify_all)
      add :opponent_id, references(:characters, on_delete: :nilify_all)
      add :winner_id, references(:characters, on_delete: :nilify_all)
      add :loser_id, references(:characters, on_delete: :nilify_all)
      add :challenger_name, :string, null: false
      add :opponent_name, :string, null: false
      # defeated | left_area | forfeit | forfeit_other | declined | cancelled
      add :reason, :string, null: false
      # what ended it: defeated, forfeit, left_area, logout, teleport, death, mount, sanctuary, gm, ...
      add :cause, :string, null: false
      add :world_id, :integer
      add :started_at, :utc_datetime_usec, null: false
      add :ended_at, :utc_datetime_usec, null: false
      add :duration_ms, :integer, null: false, default: 0

      timestamps(type: :utc_datetime, updated_at: false)
    end

    create index(:duel_results, [:ended_at])
    create index(:duel_results, [:winner_id])
    create index(:duel_results, [:loser_id])
    create index(:duel_results, [:challenger_id])
    create index(:duel_results, [:opponent_id])
  end
end
