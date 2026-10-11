defmodule BezgelorDb.Schema.CharacterEntitlement do
  @moduledoc "A character-scope entitlement count (NexusForever `CharacterEntitlementModel`); Entitlement.tbl id."

  use Ecto.Schema
  import Ecto.Changeset

  @type t :: %__MODULE__{}

  schema "character_entitlements" do
    belongs_to :character, BezgelorDb.Schema.Character
    field :entitlement_id, :integer
    field :amount, :integer, default: 0

    timestamps(type: :utc_datetime)
  end

  def changeset(row, attrs) do
    row
    |> cast(attrs, [:character_id, :entitlement_id, :amount])
    |> validate_required([:character_id, :entitlement_id])
    |> validate_number(:amount, greater_than_or_equal_to: 0)
    |> foreign_key_constraint(:character_id)
    |> unique_constraint([:character_id, :entitlement_id])
  end
end
