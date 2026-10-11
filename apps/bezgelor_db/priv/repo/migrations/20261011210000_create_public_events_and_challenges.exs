defmodule BezgelorDb.Repo.Migrations.CreatePublicEventsAndChallenges do
  use Ecto.Migration

  # Public events (BezgelorWorld.Zone.PublicEvents): every finished event and
  # each participant's result, for the portal's history and a player's
  # completions. Challenges (BezgelorWorld.Zone.PlayerChallenges): per
  # character, the challenges unlocked, how often completed, the best tier and
  # the cooldown.
  def change do
    create table(:public_event_runs) do
      add :event_id, :integer, null: false
      add :world_id, :integer, null: false
      add :instance_id, :integer, null: false, default: 1
      # success | failure | reset | stopped
      add :result, :string, null: false
      # proximity | timer | zone | script | gm | portal
      add :started_by, :string, null: false, default: "script"
      add :started_at, :utc_datetime_usec, null: false
      add :finished_at, :utc_datetime_usec, null: false
      add :duration_ms, :integer, null: false, default: 0
      add :participants, :integer, null: false, default: 0
      # objective id => %{status, count}
      add :objectives, :map, null: false, default: %{}

      timestamps(type: :utc_datetime, updated_at: false)
    end

    create index(:public_event_runs, [:finished_at])
    create index(:public_event_runs, [:event_id])

    create table(:public_event_participations) do
      add :run_id, references(:public_event_runs, on_delete: :delete_all), null: false
      add :character_id, references(:characters, on_delete: :delete_all), null: false
      add :event_id, :integer, null: false
      add :result, :string, null: false
      # PublicEventRewardTier: 0 none, 1 bronze, 2 silver, 3 gold
      add :tier, :integer, null: false, default: 0
      add :contribution, :integer, null: false, default: 0
      add :stats, :map, null: false, default: %{}
      add :finished_at, :utc_datetime_usec, null: false

      timestamps(type: :utc_datetime, updated_at: false)
    end

    create index(:public_event_participations, [:character_id, :finished_at])
    create unique_index(:public_event_participations, [:run_id, :character_id])

    create table(:character_challenges) do
      add :character_id, references(:characters, on_delete: :delete_all), null: false
      add :challenge_id, :integer, null: false
      add :unlocked_at, :utc_datetime_usec
      add :completion_count, :integer, null: false, default: 0
      add :failure_count, :integer, null: false, default: 0
      # tiers achieved: 0-3
      add :best_tier, :integer, null: false, default: 0
      add :last_tier, :integer, null: false, default: 0
      add :reward_points, :integer, null: false, default: 0
      add :last_completed_at, :utc_datetime_usec
      add :cooldown_until, :utc_datetime_usec

      timestamps(type: :utc_datetime_usec)
    end

    create unique_index(:character_challenges, [:character_id, :challenge_id])
    create index(:character_challenges, [:challenge_id])
  end
end
