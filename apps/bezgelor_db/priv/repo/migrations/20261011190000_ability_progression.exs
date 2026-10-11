defmodule BezgelorDb.Repo.Migrations.AbilityProgression do
  use Ecto.Migration

  # Ability progression beyond the action bar (BezgelorWorld.Ability): ability tiers and the
  # non-spell shortcuts of each action set, and the per-character state that isn't per set.
  def change do
    alter table(:character_action_sets) do
      # %{"spell4_base_id" => tier}: the tier each placed ability is held at (tier 1 isn't stored)
      add :tiers, :map, null: false, default: %{}
      # %{"slot" => [shortcut_type, object_id]}: the item / macro / game command shortcuts of the
      # action bars (slots 12 to 47; slots 0 to 11 are the abilities in `slots`)
      add :shortcuts, :map, null: false, default: %{}
    end

    create table(:character_ability_state) do
      add :character_id, references(:characters, on_delete: :delete_all), null: false
      # Bit n set: action set n is unlocked (UnlockActionBar effects; set 0 is always open)
      add :unlocked_specs, :integer, null: false, default: 1
      # Inlaid AMPs unlocked (UnlockInlaidAugment effects)
      add :unlocked_amps, {:array, :integer}, null: false, default: []
      # AMP power on top of the level's (ServerAmpPowerUpdate)
      add :bonus_amp_power, :integer, null: false, default: 0
      # Ability tier points on top of the level's (GiveAbilityPointsToPlayer effects)
      add :bonus_tier_points, :integer, null: false, default: 0
      add :last_spec_change_at, :utc_datetime_usec

      timestamps(type: :utc_datetime)
    end

    create unique_index(:character_ability_state, [:character_id])
  end
end
