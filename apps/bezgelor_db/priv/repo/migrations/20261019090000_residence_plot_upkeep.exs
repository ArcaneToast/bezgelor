defmodule BezgelorDb.Repo.Migrations.ResidencePlotUpkeep do
  use Ecto.Migration

  # A plug with upkeep (the mining, relic and thicket plugs decay after
  # HousingPlugItem.upkeepTime days) runs until `upkeep_expires_at`; paying its
  # upkeep cost (the client's Repair) moves it forward. NULL: no upkeep.
  def change do
    alter table(:residence_plots) do
      add :upkeep_expires_at, :utc_datetime
    end
  end
end
