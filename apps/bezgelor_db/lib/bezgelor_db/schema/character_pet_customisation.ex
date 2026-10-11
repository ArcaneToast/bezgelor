defmodule BezgelorDb.Schema.CharacterPetCustomisation do
  @moduledoc """
  A pet's name and equipped flair (NexusForever `CharacterPetCustomisationModel`):
  `type` is the PetType (0 ScanBot, 1 GroundMount, 2 HoverBoard), `object_id`
  what it customises (a scanbot profile, mount or board), `flair_id_mask` the
  four PetFlair ids of the flair slots, 16 bits each, slot 0 lowest.
  """

  use Ecto.Schema
  import Ecto.Changeset

  @type t :: %__MODULE__{}

  schema "character_pet_customisations" do
    belongs_to :character, BezgelorDb.Schema.Character
    field :type, :integer
    field :object_id, :integer
    field :name, :string, default: ""
    field :flair_id_mask, :integer, default: 0

    timestamps(type: :utc_datetime)
  end

  def changeset(row, attrs) do
    row
    |> cast(attrs, [:character_id, :type, :object_id, :name, :flair_id_mask])
    |> validate_required([:character_id, :type, :object_id])
    |> foreign_key_constraint(:character_id)
    |> unique_constraint([:character_id, :type, :object_id])
  end
end
