defmodule BezgelorDb.Schema.CharacterReputation do
  @moduledoc """
  A character's reputation with one faction (NexusForever
  `CharacterReputation`): the Faction2.tbl id and the amount (can be
  negative).
  """

  use Ecto.Schema
  import Ecto.Changeset

  @type t :: %__MODULE__{}

  schema "character_reputations" do
    belongs_to :character, BezgelorDb.Schema.Character
    field :faction_id, :integer
    field :amount, :float, default: 0.0

    timestamps(type: :utc_datetime)
  end

  def changeset(reputation, attrs) do
    reputation
    |> cast(attrs, [:character_id, :faction_id, :amount])
    |> validate_required([:character_id, :faction_id])
    |> foreign_key_constraint(:character_id)
    |> unique_constraint([:character_id, :faction_id])
  end
end
