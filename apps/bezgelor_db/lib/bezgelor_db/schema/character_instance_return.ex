defmodule BezgelorDb.Schema.CharacterInstanceReturn do
  @moduledoc """
  Where a character in an instanced world goes back to (instanced maps, F4):
  the open-world spot it entered from, and the instance it was in when it
  logged out (`instance_world_id`, `instance_id`, `logged_out_at`).
  """
  use Ecto.Schema
  import Ecto.Changeset

  @type t :: %__MODULE__{}

  @primary_key false
  schema "character_instance_returns" do
    belongs_to :character, BezgelorDb.Schema.Character, primary_key: true
    field :world_id, :integer
    field :world_zone_id, :integer, default: 0
    field :position, {:array, :float}
    field :rotation, {:array, :float}
    field :instance_world_id, :integer
    field :instance_id, :integer
    field :logged_out_at, :utc_datetime

    timestamps(type: :utc_datetime)
  end

  @fields ~w(character_id world_id world_zone_id position rotation instance_world_id instance_id logged_out_at)a

  def changeset(row, attrs) do
    row
    |> cast(attrs, @fields)
    |> validate_required([:character_id, :world_id, :position, :rotation])
    |> foreign_key_constraint(:character_id)
  end
end
