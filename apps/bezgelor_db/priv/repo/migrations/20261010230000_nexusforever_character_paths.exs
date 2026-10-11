defmodule BezgelorDb.Repo.Migrations.NexusforeverCharacterPaths do
  use Ecto.Migration

  # Paths as NexusForever stores them (character_path: one row per path with
  # unlocked / total XP / level rewarded) plus the path missions the player has
  # (designed: NexusForever has no missions). Replaces the earlier invented
  # tables (one path per character, missions with a string state and a progress
  # map), which nothing ever wrote.
  def up do
    drop_if_exists table(:path_missions)
    drop_if_exists table(:character_paths)

    create table(:character_paths) do
      add :character_id, references(:characters, on_delete: :delete_all), null: false
      # Path: 0 Soldier, 1 Settler, 2 Scientist, 3 Explorer
      add :path, :smallint, null: false
      add :unlocked, :boolean, null: false, default: false
      add :total_xp, :bigint, null: false, default: 0
      add :level_rewarded, :smallint, null: false, default: 0

      timestamps(type: :utc_datetime)
    end

    create unique_index(:character_paths, [:character_id, :path])

    create table(:character_path_missions) do
      add :character_id, references(:characters, on_delete: :delete_all), null: false
      # PathMission.tbl id
      add :mission_id, :integer, null: false
      add :completed, :boolean, null: false, default: false
      # ServerPathMissionUpdate ObjectiveCompletionFlags / StateFlags (uint32)
      add :objective_flags, :bigint, null: false, default: 0
      add :state_flags, :bigint, null: false, default: 0

      timestamps(type: :utc_datetime)
    end

    create unique_index(:character_path_missions, [:character_id, :mission_id])

    alter table(:characters) do
      # NexusForever Player.PathActivatedTime (path change cooldown)
      add :path_activated_at, :utc_datetime
    end
  end

  def down do
    alter table(:characters) do
      remove :path_activated_at
    end

    drop table(:character_path_missions)
    drop table(:character_paths)

    create table(:character_paths) do
      add :character_id, references(:characters, on_delete: :delete_all), null: false
      add :path_type, :integer, null: false
      add :path_xp, :integer, default: 0
      add :path_level, :integer, default: 1
      add :unlocked_abilities, {:array, :integer}, default: []
      timestamps(type: :utc_datetime)
    end

    create unique_index(:character_paths, [:character_id])

    create table(:path_missions) do
      add :character_id, references(:characters, on_delete: :delete_all), null: false
      add :mission_id, :integer, null: false
      add :state, :string, default: "active"
      add :progress, :map, default: %{}
      add :completed_at, :utc_datetime
      timestamps(type: :utc_datetime)
    end

    create unique_index(:path_missions, [:character_id, :mission_id])
  end
end
