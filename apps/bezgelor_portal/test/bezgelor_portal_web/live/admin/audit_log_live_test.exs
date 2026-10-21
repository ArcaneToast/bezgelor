defmodule BezgelorPortalWeb.Admin.AuditLogLiveTest do
  @moduledoc """
  The audit log is for `read` holders (`admin.view_audit_log`): GM chat commands show there with the
  command and the outcome; exporting needs `admin.export_audit_log`.
  """
  use BezgelorPortalWeb.AdminLiveCase, async: false
  @moduletag :no_client_data
  @moduletag permissions: ["admin.view_audit_log"]

  alias BezgelorDb.Authorization

  test "a GM command is listed for read holders, without the export buttons", %{
    conn: conn,
    admin: admin
  } do
    {:ok, _} =
      Authorization.log_gm_command(admin.id, %{
        verb: "teleport",
        character_id: 77,
        character: "Porter",
        command: "tp next",
        args: ["next"],
        permission: "characters.teleport",
        outcome: "ran"
      })

    {:ok, _view, html} = live(conn, ~p"/admin/audit-log?action=gm_command.*")
    assert html =~ "gm_command.teleport"
    refute html =~ "Export CSV"
  end

  @tag permissions: ["admin.view_audit_log", "admin.export_audit_log"]
  test "export holders see the export buttons", %{conn: conn} do
    {:ok, _view, html} = live(conn, ~p"/admin/audit-log")
    assert html =~ "Export CSV"
  end

  @tag permissions: ["chat.mute"]
  test "the page needs admin.view_audit_log", %{conn: conn} do
    assert {:error, {:redirect, %{to: "/admin", flash: %{"error" => message}}}} =
             live(conn, ~p"/admin/audit-log")

    assert message =~ "admin.view_audit_log"
  end
end
