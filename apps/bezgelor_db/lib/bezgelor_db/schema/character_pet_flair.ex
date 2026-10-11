defmodule BezgelorDb.Schema.CharacterPetFlair do
  @moduledoc "A pet flair a character has unlocked (NexusForever `CharacterPetFlairModel`); PetFlair.tbl id."

  use Ecto.Schema
  import Ecto.Changeset

  @type t :: %__MODULE__{}

  schema "character_pet_flairs" do
    belongs_to :character, BezgelorDb.Schema.Character
    field :pet_flair_id, :integer

    timestamps(type: :utc_datetime, updated_at: false)
  end

  def changeset(row, attrs) do
    row
    |> cast(attrs, [:character_id, :pet_flair_id])
    |> validate_required([:character_id, :pet_flair_id])
    |> foreign_key_constraint(:character_id)
    |> unique_constraint([:character_id, :pet_flair_id])
  end
end
