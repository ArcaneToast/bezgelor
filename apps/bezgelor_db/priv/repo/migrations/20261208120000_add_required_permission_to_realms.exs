defmodule BezgelorDb.Repo.Migrations.AddRequiredPermissionToRealms do
  use Ecto.Migration

  # A realm row may name a permission (a `BezgelorDb.Authorization.Registry` key) that an account
  # must hold for that realm to select it in Change Realm or enter it through the handoff
  # (docs/design/test-world.md, "Who may enter"). Null, on every existing row: no requirement, as
  # before. A nullable column without a default is a catalog-only change in PostgreSQL (no table
  # rewrite, no scan); the ACCESS EXCLUSIVE lock it takes on `realms` is held for milliseconds.
  #
  #   up:   ALTER TABLE "realms" ADD COLUMN "required_permission" varchar(255) NULL
  #   down: ALTER TABLE "realms" DROP COLUMN "required_permission"
  def change do
    alter table(:realms) do
      add(:required_permission, :string, null: true)
    end
  end
end
