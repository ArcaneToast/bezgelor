defmodule BezgelorDb.Schema.CharacterCostume do
  @moduledoc """
  A saved costume (NexusForever `CharacterCostumeModel`): its index (0-11) and
  the visibility mask (bit n set: costume slot n is shown). The pieces are
  `CharacterCostumeItem` rows; the worn costume is `characters.active_costume_index`.
  """

  use Ecto.Schema
  import Ecto.Changeset

  @type t :: %__MODULE__{}

  schema "character_costumes" do
    belongs_to :character, BezgelorDb.Schema.Character
    field :index, :integer
    field :visibility_mask, :integer, default: 0xFFFFFFFF

    timestamps(type: :utc_datetime)
  end

  def changeset(row, attrs) do
    row
    |> cast(attrs, [:character_id, :index, :visibility_mask])
    |> validate_required([:character_id, :index])
    |> validate_number(:index, greater_than_or_equal_to: 0, less_than: 12)
    |> foreign_key_constraint(:character_id)
    |> unique_constraint([:character_id, :index])
  end
end
