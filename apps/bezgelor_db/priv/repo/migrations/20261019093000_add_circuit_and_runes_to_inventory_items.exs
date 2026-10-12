defmodule BezgelorDb.Repo.Migrations.AddCircuitAndRunesToInventoryItems do
  @moduledoc """
  Crafted gear carries what its maker chose (BezgelorWorld.Crafting.Circuit):
  `circuit` holds the properties picked per socket, the sockets' crafting
  groups, the charge multipliers, the Assault/Support split and the power
  core, and `runes` the engraving (see the next migration). Both are null for
  ordinary items.
  """
  use Ecto.Migration

  def change do
    alter table(:inventory_items) do
      add_if_not_exists :circuit, :map
      add_if_not_exists :runes, {:array, :integer}
    end
  end
end
