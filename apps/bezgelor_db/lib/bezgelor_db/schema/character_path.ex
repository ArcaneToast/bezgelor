defmodule BezgelorDb.Schema.CharacterPath do
  @moduledoc """
  One of a character's four paths (NexusForever `CharacterPathModel`): whether
  it is unlocked, its total XP and the highest level whose rewards were given.

  Path: 0 Soldier, 1 Settler, 2 Scientist, 3 Explorer. The active path is
  `characters.active_path`.
  """

  use Ecto.Schema
  import Ecto.Changeset

  @type t :: %__MODULE__{}

  schema "character_paths" do
    belongs_to :character, BezgelorDb.Schema.Character
    field :path, :integer
    field :unlocked, :boolean, default: false
    field :total_xp, :integer, default: 0
    field :level_rewarded, :integer, default: 0

    timestamps(type: :utc_datetime)
  end

  def changeset(path, attrs) do
    path
    |> cast(attrs, [:character_id, :path, :unlocked, :total_xp, :level_rewarded])
    |> validate_required([:character_id, :path])
    |> validate_inclusion(:path, 0..3)
    |> validate_number(:total_xp, greater_than_or_equal_to: 0)
    |> unique_constraint([:character_id, :path])
  end
end
