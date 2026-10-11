defmodule BezgelorDb.Repo.Migrations.CreateInstanceLockouts do
  use Ecto.Migration

  # Instanced maps (F4, BezgelorWorld.Instances):
  #
  # - instance_lockouts: a character saved to an instance of a world with a
  #   lockout (raids, weekly): which instance, the encounters defeated in it and
  #   when the save expires (ServerRaidInfoResponse). One per character, world
  #   and difficulty.
  # - character_instance_returns: where a character in an instanced world goes
  #   back to (the open-world spot it entered from), and which instance it was
  #   in when it logged out, so a relog can put it back.
  def change do
    create table(:instance_lockouts) do
      add :character_id, references(:characters, on_delete: :delete_all), null: false
      add :world_id, :integer, null: false
      add :difficulty, :integer, null: false, default: 0
      add :instance_id, :bigint, null: false
      add :prime_level, :integer, null: false, default: 0
      add :encounters, {:array, :string}, null: false, default: []
      add :expires_at, :utc_datetime, null: false

      timestamps(type: :utc_datetime)
    end

    create unique_index(:instance_lockouts, [:character_id, :world_id, :difficulty])
    create index(:instance_lockouts, [:instance_id])
    create index(:instance_lockouts, [:expires_at])

    create table(:character_instance_returns, primary_key: false) do
      add :character_id, references(:characters, on_delete: :delete_all), primary_key: true
      add :world_id, :integer, null: false
      add :world_zone_id, :integer, null: false, default: 0
      add :position, {:array, :float}, null: false
      add :rotation, {:array, :float}, null: false
      add :instance_world_id, :integer
      add :instance_id, :bigint
      add :logged_out_at, :utc_datetime

      timestamps(type: :utc_datetime)
    end
  end
end
