defmodule BezgelorDb.Repo.Migrations.RunesAsMap do
  @moduledoc """
  An item's rune state is a map (BezgelorWorld.Runecrafting): `slots` (the type
  of each rune slot, 1-7) and `installed` (the rune item in each, 0 for empty).
  Replaces the integer array added a step earlier, which could not hold the
  slot types. Null for items nobody has engraved (their slots follow from the
  item and its id, BezgelorData.Runes).
  """
  use Ecto.Migration

  def change do
    alter table(:inventory_items) do
      remove :runes, {:array, :integer}
      add :runes, :map
    end
  end
end
