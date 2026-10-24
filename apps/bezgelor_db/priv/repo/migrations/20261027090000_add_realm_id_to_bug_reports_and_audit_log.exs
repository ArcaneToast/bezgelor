defmodule BezgelorDb.Repo.Migrations.AddRealmIdToBugReportsAndAuditLog do
  @moduledoc """
  Bug reports and the admin audit log say which server instance (realm) they come from
  (docs/design/instances.md), so a report, its bead and its reply mail name the server it concerns.

  The column is nullable and the rows already there get this node's realm id
  (`BezgelorCore.Realm.id/0`): a build from before this migration keeps inserting without it, and
  the code reads a missing realm as this node's. Down drops the columns.
  """
  use Ecto.Migration

  def change do
    alter table(:bug_reports) do
      add :realm_id, :integer
    end

    alter table(:admin_audit_log) do
      add :realm_id, :integer
    end

    execute(
      fn ->
        id = BezgelorCore.Realm.id()
        repo().query!("UPDATE bug_reports SET realm_id = $1 WHERE realm_id IS NULL", [id])
        repo().query!("UPDATE admin_audit_log SET realm_id = $1 WHERE realm_id IS NULL", [id])
      end,
      fn -> :ok end
    )

    create index(:bug_reports, [:realm_id])
    create index(:admin_audit_log, [:realm_id])
  end
end
