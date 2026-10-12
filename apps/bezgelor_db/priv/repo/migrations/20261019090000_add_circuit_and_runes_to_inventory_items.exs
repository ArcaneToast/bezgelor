defmodule BezgelorDb.Repo.Migrations.AddCircuitAndRunesToInventoryItems do
  @moduledoc """
  Crafted gear carries what its maker chose (BezgelorWorld.Crafting.Circuit):
  `circuit` holds the properties picked per socket, the sockets' crafting
  groups, the charge multipliers, the Assault/Support split and the power
  core, and `runes` the rune item installed in each rune slot (0 for an empty
  slot; BezgelorWorld.Runecrafting). Both are null for ordinary items.
  """
  use Ecto.Migration

  def change do
    alter table(:inventory_items) do
      add :circuit, :map
      add :runes, {:array, :integer}
    end
  end
end
