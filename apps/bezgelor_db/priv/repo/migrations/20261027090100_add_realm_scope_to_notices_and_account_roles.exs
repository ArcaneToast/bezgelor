defmodule BezgelorDb.Repo.Migrations.AddRealmScopeToNoticesAndAccountRoles do
  @moduledoc """
  A notice or a role assignment can be limited to one server instance (realm,
  docs/design/instances.md): a notice for the testing server only, a Game Master on testing only.

  `realm_id` is nullable and null means every realm, which is what every row already there meant,
  so nothing is backfilled and older builds keep working. Down drops the columns.
  """
  use Ecto.Migration

  def change do
    alter table(:notices) do
      add :realm_id, :integer
    end

    alter table(:account_roles) do
      add :realm_id, :integer
    end
  end
end
