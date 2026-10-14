defmodule BezgelorDb.Schema.PlayerMemory do
  @moduledoc """
  What a player remembers of the original game, recorded with `/c remember`
  (docs/design/player-commands.md). A lead for the ground-truth workflow, not a fact: staff
  review it and check it against other sources before any data changes.

  `status`: `new` (nobody has looked), `reviewed` (looked at, nothing changed), `used` (it
  settled a guess or led to a source) and `dismissed`.
  """
  use Ecto.Schema
  import Ecto.Changeset

  @statuses ~w(new reviewed used dismissed)
  # As a bug report's description, and the client's own text boxes.
  @max_text 500

  schema "player_memories" do
    field :account_id, :integer
    field :character_id, :integer
    field :character_name, :string
    field :text, :string
    field :world_id, :integer
    field :zone_id, :integer
    field :instance_id, :integer
    field :position_x, :float
    field :position_y, :float
    field :position_z, :float
    field :target_creature_id, :integer
    field :target_name, :string
    field :encounter_id, :string
    field :encounter_name, :string
    field :encounter_creature_id, :integer
    field :quest_id, :integer
    field :server_version, :string
    field :context, :map, default: %{}
    field :status, :string, default: "new"
    field :review_note, :string
    field :reviewed_by, :integer
    field :reviewed_at, :utc_datetime_usec

    timestamps(type: :utc_datetime_usec)
  end

  @type t :: %__MODULE__{}

  @create ~w(account_id character_id character_name text world_id zone_id instance_id position_x position_y
             position_z target_creature_id target_name encounter_id encounter_name encounter_creature_id
             quest_id server_version context)a
  @review ~w(status review_note reviewed_by reviewed_at)a

  def statuses, do: @statuses
  def max_text, do: @max_text

  def changeset(memory, attrs) do
    memory
    |> cast(attrs, @create)
    |> validate_required([:account_id, :text])
    |> validate_length(:text, min: 1, max: @max_text)
  end

  def review_changeset(memory, attrs) do
    memory
    |> cast(attrs, @review)
    |> validate_inclusion(:status, @statuses)
    |> validate_length(:review_note, max: 2000)
  end
end
