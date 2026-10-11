defmodule BezgelorDb.Schema.ActionSet do
  @moduledoc """
  One Limited Action Set spec of a character: `slots` maps a UI slot (as a
  string key) to the Spell4Base id placed there; `amps` are AMP ids.
  """
  use Ecto.Schema
  import Ecto.Changeset

  @type t :: %__MODULE__{}

  schema "character_action_sets" do
    belongs_to :character, BezgelorDb.Schema.Character
    field :spec_index, :integer
    field :slots, :map, default: %{}
    field :amps, {:array, :integer}, default: []

    timestamps(type: :utc_datetime)
  end

  def changeset(action_set, attrs) do
    action_set
    |> cast(attrs, [:character_id, :spec_index, :slots, :amps])
    |> validate_required([:character_id, :spec_index])
    |> validate_number(:spec_index, greater_than_or_equal_to: 0, less_than: 4)
    |> unique_constraint([:character_id, :spec_index])
  end
end
