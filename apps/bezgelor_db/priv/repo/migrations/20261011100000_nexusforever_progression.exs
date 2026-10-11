defmodule BezgelorDb.Repo.Migrations.NexusforeverProgression do
  use Ecto.Migration

  # Achievements, titles and reputation as NexusForever stores them.
  #
  #   * achievements: NexusForever `character_achievement` (Data0, Data1,
  #     DateCompleted). Data0 is the counter, or checklist flags 0-31; Data1 is
  #     checklist flags 32-63 (ServerAchievementInit sends them as they are).
  #     Replaces the invented columns (progress, criteria_progress, completed,
  #     points_awarded), which nothing ever filled in.
  #   * character_titles: NexusForever `character_title` (Title, TimeRemaining,
  #     Revoked). The active title is `characters.title` (it already exists).
  #   * character_reputations: NexusForever `character_reputation` (FactionId,
  #     Amount).
  #
  # The invented per-account title list was dropped by the F1 cleanup; its
  # `accounts.active_title_id` column goes here (the active title is a
  # character's choice).
  def up do
    alter table(:achievements) do
      add :data0, :bigint, null: false, default: 0
      add :data1, :bigint, null: false, default: 0
    end

    execute("UPDATE achievements SET data0 = progress")

    drop_if_exists index(:achievements, [:character_id, :completed])

    alter table(:achievements) do
      remove :progress
      remove :criteria_progress
      remove :completed
      remove :points_awarded
    end

    rename table(:achievements), :completed_at, to: :date_completed

    create table(:character_titles) do
      add :character_id, references(:characters, on_delete: :delete_all), null: false
      # CharacterTitle.tbl id
      add :title_id, :integer, null: false
      # Seconds left of a timed title (CharacterTitle lifeTimeSeconds); 0 when it doesn't expire
      add :time_remaining, :bigint, null: false, default: 0
      add :revoked, :boolean, null: false, default: false

      timestamps(type: :utc_datetime)
    end

    create unique_index(:character_titles, [:character_id, :title_id])

    create table(:character_reputations) do
      add :character_id, references(:characters, on_delete: :delete_all), null: false
      # Faction2.tbl id
      add :faction_id, :integer, null: false
      add :amount, :float, null: false, default: 0.0

      timestamps(type: :utc_datetime)
    end

    create unique_index(:character_reputations, [:character_id, :faction_id])

    alter table(:accounts) do
      remove :active_title_id
    end
  end

  def down do
    alter table(:accounts) do
      add :active_title_id, :integer
    end

    drop table(:character_reputations)
    drop table(:character_titles)

    rename table(:achievements), :date_completed, to: :completed_at

    alter table(:achievements) do
      add :progress, :integer, null: false, default: 0
      add :criteria_progress, :map, default: %{}
      add :completed, :boolean, null: false, default: false
      add :points_awarded, :integer, null: false, default: 0
    end

    execute("UPDATE achievements SET progress = LEAST(data0, 2147483647), completed = (completed_at IS NOT NULL)")

    create index(:achievements, [:character_id, :completed])

    alter table(:achievements) do
      remove :data0
      remove :data1
    end
  end
end
