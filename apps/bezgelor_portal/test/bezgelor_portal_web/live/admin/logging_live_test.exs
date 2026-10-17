defmodule BezgelorPortalWeb.Admin.LoggingLiveTest do
  @moduledoc "Per-subsystem log levels from the portal, with audit (foundation F9)."
  use BezgelorPortalWeb.AdminLiveCase, async: false
  @moduletag :no_client_data

  @moduletag permissions: ["server.view_metrics", "server.set_log_levels"]

  import Ecto.Query

  alias BezgelorDb.Repo
  alias BezgelorDb.Schema.AdminAuditLog
  alias BezgelorWorld.Telemetry.LogLevels

  setup do
    original = Logger.level()

    on_exit(fn ->
      for sub <- LogLevels.subsystems(), do: Logger.delete_module_level(LogLevels.modules(sub))
      Logger.configure(level: original)
    end)

    :ok
  end

  defp audit(action), do: Repo.all(from(l in AdminAuditLog, where: l.action == ^action))

  test "lists every subsystem with its level", %{conn: conn} do
    {:ok, view, html} = live(conn, ~p"/admin/logging")

    assert html =~ "Log Levels"
    assert html =~ "Packet logging"
    assert html =~ "Spells"

    for sub <- LogLevels.subsystems() do
      assert has_element?(view, "#subsystem-#{sub.id}")
    end

    assert has_element?(view, "#level-spells", "default")
  end

  test "setting a level changes the running logger and is audited", %{conn: conn, admin: admin} do
    {:ok, view, _html} = live(conn, ~p"/admin/logging")

    view
    |> form("#form-spells", %{"subsystem" => "spells", "level" => "debug"})
    |> render_submit()

    assert has_element?(view, "#level-spells", "debug")
    assert Logger.get_module_level(BezgelorWorld.Spell.Caster) == [{BezgelorWorld.Spell.Caster, :debug}]

    assert [entry] = audit("logging.set_level")
    assert entry.admin_account_id == admin.id
    assert entry.details["subsystem"] == "spells"
    assert entry.details["level"] == "debug"
    assert entry.details["previous"] == "default"

    # And back to the default.
    view |> form("#form-spells", %{"subsystem" => "spells", "level" => "default"}) |> render_submit()
    assert has_element?(view, "#level-spells", "default")
    assert Logger.get_module_level(BezgelorWorld.Spell.Caster) == []
    assert [_, %{details: %{"previous" => "debug"}}] = Enum.sort_by(audit("logging.set_level"), & &1.id)
  end

  test "the global level can be set and is audited", %{conn: conn} do
    {:ok, view, _html} = live(conn, ~p"/admin/logging")

    view |> form("#global-form", %{"level" => "error"}) |> render_submit()

    assert Logger.level() == :error
    assert has_element?(view, "#global-level", "error")
    assert [%{details: %{"level" => "error"}}] = audit("logging.set_global")
  end

  @tag permissions: ["server.view_metrics"]
  test "without server.set_log_levels the page is read-only and the event is refused", %{conn: conn} do
    {:ok, view, html} = live(conn, ~p"/admin/logging")
    refute html =~ "form-spells"

    html = render_hook(view, "set", %{"subsystem" => "spells", "level" => "debug"})
    assert html =~ "don&#39;t have permission"
    assert Logger.get_module_level(BezgelorWorld.Spell.Caster) == []
    assert audit("logging.set_level") == []
  end

  @tag permissions: ["server.view_logs"]
  test "needs server.view_metrics to open", %{conn: conn} do
    assert {:error, {:redirect, %{to: "/admin"}}} = live(conn, ~p"/admin/logging")
  end
end
