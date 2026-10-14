defmodule BezgelorDb.Repo.Migrations.CreatePlayerMemories do
  use Ecto.Migration

  # What veterans remember of the original game (`!remember`, docs/design/player-commands.md).
  # A lead for the ground-truth workflow, never a fact: staff review it and check it against
  # other sources. Account and character ids carry no foreign key (the memory outlives a
  # deleted character). No chat, e-mail or IP is stored, only the text the player typed and
  # where they were standing when they typed it.
  def change do
    create table(:player_memories) do
      add :account_id, :integer, null: false
      add :character_id, :integer
      add :character_name, :string
      add :text, :text, null: false
      add :world_id, :integer
      add :zone_id, :integer
      add :instance_id, :integer
      add :position_x, :float
      add :position_y, :float
      add :position_z, :float
      # the unit the player had targeted
      add :target_creature_id, :integer
      add :target_name, :string
      # the nearest boss or encounter of the instance or world (from the data, not read from the text)
      add :encounter_id, :string
      add :encounter_name, :string
      add :encounter_creature_id, :integer
      # the quest the player named with `!remember quest`
      add :quest_id, :integer
      add :server_version, :string
      add :context, :map, null: false, default: %{}
      # new, reviewed, used (it settled a guess or led to a source), dismissed
      add :status, :string, null: false, default: "new"
      add :review_note, :text
      add :reviewed_by, :integer
      add :reviewed_at, :utc_datetime_usec

      timestamps(type: :utc_datetime_usec)
    end

    create index(:player_memories, [:account_id, :inserted_at])
    create index(:player_memories, [:status])

    create index(:player_memories, [:target_creature_id],
             where: "target_creature_id IS NOT NULL",
             name: :player_memories_creature
           )

    create index(:player_memories, [:quest_id], where: "quest_id IS NOT NULL", name: :player_memories_quest)
    create index(:player_memories, [:zone_id])
  end
end
