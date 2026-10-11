defmodule BezgelorDb.Schema.CharacterAbilityState do
  @moduledoc """
  A character's ability progression that isn't per action set: which action
  sets are unlocked (a bitmask), the inlaid AMPs unlocked, the AMP power and
  ability tier points granted on top of the level's, and when the action set
  was last switched (the switch cooldown).
  """
  use Ecto.Schema
  import Ecto.Changeset

  @type t :: %__MODULE__{}

  schema "character_ability_state" do
    belongs_to :character, BezgelorDb.Schema.Character
    field :unlocked_specs, :integer, default: 1
    field :unlocked_amps, {:array, :integer}, default: []
    field :bonus_amp_power, :integer, default: 0
    field :bonus_tier_points, :integer, default: 0
    field :last_spec_change_at, :utc_datetime_usec

    timestamps(type: :utc_datetime)
  end

  def changeset(state, attrs) do
    state
    |> cast(attrs, [
      :character_id,
      :unlocked_specs,
      :unlocked_amps,
      :bonus_amp_power,
      :bonus_tier_points,
      :last_spec_change_at
    ])
    |> validate_required([:character_id])
    |> validate_number(:bonus_amp_power, greater_than_or_equal_to: 0)
    |> validate_number(:bonus_tier_points, greater_than_or_equal_to: 0)
    |> unique_constraint(:character_id)
  end
end
