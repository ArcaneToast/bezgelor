defmodule BezgelorDb.Schema.CharacterTitle do
  @moduledoc """
  A title a character owns (NexusForever `CharacterTitleModel`): the
  CharacterTitle.tbl id, the seconds left of a timed title (0 when it doesn't
  expire) and whether it was revoked. The active title is `characters.title`.
  """

  use Ecto.Schema
  import Ecto.Changeset

  @type t :: %__MODULE__{}

  schema "character_titles" do
    belongs_to :character, BezgelorDb.Schema.Character
    field :title_id, :integer
    field :time_remaining, :integer, default: 0
    field :revoked, :boolean, default: false

    timestamps(type: :utc_datetime)
  end

  def changeset(title, attrs) do
    title
    |> cast(attrs, [:character_id, :title_id, :time_remaining, :revoked])
    |> validate_required([:character_id, :title_id])
    |> validate_number(:time_remaining, greater_than_or_equal_to: 0)
    |> foreign_key_constraint(:character_id)
    |> unique_constraint([:character_id, :title_id])
  end
end
