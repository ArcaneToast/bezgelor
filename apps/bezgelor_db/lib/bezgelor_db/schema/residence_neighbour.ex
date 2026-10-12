defmodule BezgelorDb.Schema.ResidenceNeighbour do
  @moduledoc """
  A neighbour of a residence (designed: NexusForever has the messages but no
  storage). `permission` is `HousingLib.NeighborPermissionLevel`: 0 neighbour,
  1 roommate (may decorate).
  """
  use Ecto.Schema
  import Ecto.Changeset

  @type t :: %__MODULE__{}

  schema "residence_neighbours" do
    belongs_to(:residence, BezgelorDb.Schema.Residence)
    belongs_to(:character, BezgelorDb.Schema.Character)
    field(:permission, :integer, default: 0)

    timestamps(type: :utc_datetime)
  end

  @fields ~w(residence_id character_id permission)a

  def changeset(row, attrs) do
    row
    |> cast(attrs, @fields)
    |> validate_required([:residence_id, :character_id])
    |> validate_inclusion(:permission, 0..2)
    |> unique_constraint([:residence_id, :character_id])
    |> foreign_key_constraint(:residence_id)
    |> foreign_key_constraint(:character_id)
  end
end
