defmodule BezgelorDb.Schema.CharacterCostumeItem do
  @moduledoc """
  One piece of a saved costume (NexusForever `CharacterCostumeItemModel`):
  the costume slot (0 Chest, 1 Legs, 2 Head, 3 Shoulder, 4 Feet, 5 Hands,
  6 Weapon), the Item2 id (0 for none) and the packed dye ramps.
  """

  use Ecto.Schema
  import Ecto.Changeset

  @type t :: %__MODULE__{}

  schema "character_costume_items" do
    belongs_to :character, BezgelorDb.Schema.Character
    field :costume_index, :integer
    field :slot, :integer
    field :item2_id, :integer, default: 0
    field :dye_data, :integer, default: 0

    timestamps(type: :utc_datetime)
  end

  def changeset(row, attrs) do
    row
    |> cast(attrs, [:character_id, :costume_index, :slot, :item2_id, :dye_data])
    |> validate_required([:character_id, :costume_index, :slot])
    |> validate_number(:slot, greater_than_or_equal_to: 0, less_than: 7)
    |> foreign_key_constraint(:character_id)
    |> unique_constraint([:character_id, :costume_index, :slot])
  end
end
