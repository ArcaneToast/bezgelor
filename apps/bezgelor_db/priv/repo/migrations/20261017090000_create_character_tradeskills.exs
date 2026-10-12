defmodule BezgelorDb.Repo.Migrations.CreateCharacterTradeskills do
  @moduledoc """
  Tradeskills, crafting and gathering (BezgelorWorld.Tradeskills): the
  tradeskills a character knows (XP, active, talent picks), the schematics it
  was taught or discovered (with the per-character grid coordinates of
  discoverable variants), its supply satchel, and its crafting state (the
  relearn cooldown and the coordinate craft in progress). The invented
  tradeskill tables were dropped in 20261011000000.
  """
  use Ecto.Migration

  def change do
    create table(:character_tradeskills) do
      add :character_id, references(:characters, on_delete: :delete_all), null: false
      add :tradeskill_id, :integer, null: false
      add :xp, :integer, null: false, default: 0
      add :active, :boolean, null: false, default: true
      add :talent_points, :integer, null: false, default: 0
      # TradeskillBonus id picked in each TradeskillTalentTier, in tree order (10 slots)
      add :talents, {:array, :integer}, null: false, default: []

      timestamps(type: :utc_datetime)
    end

    create unique_index(:character_tradeskills, [:character_id, :tradeskill_id])

    create table(:character_schematics) do
      add :character_id, references(:characters, on_delete: :delete_all), null: false
      add :schematic_id, :integer, null: false
      add :tradeskill_id, :integer, null: false
      add :learned, :boolean, null: false, default: true
      # Per-character centre of a discoverable variant on the grid (null otherwise)
      add :discovery_x, :float
      add :discovery_y, :float

      timestamps(type: :utc_datetime)
    end

    create unique_index(:character_schematics, [:character_id, :schematic_id])

    create table(:character_supply_satchel) do
      add :character_id, references(:characters, on_delete: :delete_all), null: false
      # TradeskillMaterial id (the satchel slot)
      add :material_id, :integer, null: false
      add :amount, :integer, null: false, default: 0

      timestamps(type: :utc_datetime)
    end

    create unique_index(:character_supply_satchel, [:character_id, :material_id])
    create constraint(:character_supply_satchel, :satchel_amount_non_negative, check: "amount >= 0")

    create table(:character_crafting_state, primary_key: false) do
      add :character_id, references(:characters, on_delete: :delete_all), primary_key: true
      add :relearn_cooldown_until, :utc_datetime
      add :relearn_count, :integer, null: false, default: 0
      # The coordinate craft in progress (schematic, station, cursor, additives), so it survives a relog
      add :current_craft, :map

      timestamps(type: :utc_datetime)
    end
  end
end
