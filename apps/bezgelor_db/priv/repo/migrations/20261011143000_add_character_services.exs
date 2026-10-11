defmodule BezgelorDb.Repo.Migrations.AddCharacterServices do
  use Ecto.Migration

  # Everyday player services (bank, repair, bind point and recall):
  #
  #   * bind_point_id: the BindPoint.tbl row the character is bound to (0 = none);
  #     it is what the client's ServerPlayerCreate carries and what
  #     GameLib.HasBindPoint() tests. The recall destination is looked up from it.
  #   * bank_slots_bought: the character's ExtraBankSlots entitlement (0-8), the
  #     bank bag slots bought on top of the free ones.
  #   * recall_ready_at: when the Recall spell's cooldown (SpellCoolDown 168) ends,
  #     so logging out doesn't reset it.
  #
  # Item durability needs no column: inventory_items.durability (percent of the
  # item's maximum, 0-100) already exists.
  def change do
    alter table(:characters) do
      add :bind_point_id, :integer, null: false, default: 0
      add :bank_slots_bought, :integer, null: false, default: 0
      add :recall_ready_at, :utc_datetime
    end
  end
end
