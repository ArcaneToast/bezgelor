defmodule BezgelorPortalWeb.Admin.ScriptsLiveTest.PortalScript do
  @moduledoc false
  use BezgelorWorld.Script

  @impl true
  def on_load(_ctx), do: {[], %{pokes: 0}}

  @impl true
  def on_signal("poke", _data, ctx), do: {[], %{pokes: state(ctx).pokes + 1}}
  def on_signal("crash", _data, _ctx), do: raise("portal boom")
  def on_signal(_name, _data, _ctx), do: :ok
end

defmodule BezgelorPortalWeb.Admin.ScriptsLiveTest do
  use BezgelorPortalWeb.AdminLiveCase, async: false

  @moduletag permissions: ["server.view_logs", "server.reload_data"]

  import Ecto.Query

  alias BezgelorDb.Repo
  alias BezgelorDb.Schema.AdminAuditLog
  alias BezgelorPortalWeb.Admin.ScriptsLiveTest.PortalScript
  alias BezgelorWorld.Zone.{Instance, InstanceSupervisor}

  @world_id 59_997

  setup do
    {:ok, _pid} =
      InstanceSupervisor.start_instance(@world_id, 1, %{
        id: @world_id,
        name: "Script Portal Zone",
        scripts: [{:map, :all, PortalScript, nil}]
      })

    on_exit(fn -> InstanceSupervisor.stop_instance(@world_id, 1) end)
    _ = Instance.info({@world_id, 1})
    :ok
  end

  defp key_id,
    do: Enum.find(Instance.scripts({@world_id, 1}, :list), &(&1.module == PortalScript)).id

  defp audit(action), do: Repo.all(from(l in AdminAuditLog, where: l.action == ^action))

  test "lists the loaded scripts per zone and every binding", %{conn: conn} do
    {:ok, _view, html} = live(conn, ~p"/admin/scripts")

    assert html =~ "Zone Scripts"
    assert html =~ "World #{@world_id} / instance 1"
    assert html =~ "PortalScript"
    # Bindings from modules and from the instance JSON.
    assert html =~ "NorthernWildsMapScript"
    assert html =~ "Kraggar the Earth-Render"
    assert html =~ "world-bosses.json#kraggar"
  end

  test "trigger hook runs the script's hook and is audited", %{conn: conn} do
    {:ok, view, _html} = live(conn, ~p"/admin/scripts")

    html =
      view
      |> form("#scripts-#{@world_id}-1 form", %{
        "zone" => @world_id,
        "instance" => 1,
        "key" => key_id(),
        "hook" => "on_signal",
        "args" => ~s(["poke", null])
      })
      |> render_submit()

    assert html =~ "on_signal triggered"
    assert html =~ "pokes: 1"
    assert [%{target_id: @world_id}] = audit("scripts.trigger")
  end

  test "a script error shows in recent errors; the zone keeps running", %{conn: conn} do
    :ok = Instance.scripts({@world_id, 1}, {:trigger, key_id(), :on_signal, ["crash", nil]})
    {:ok, _view, html} = live(conn, ~p"/admin/scripts")
    assert html =~ "portal boom"
    assert %{zone_id: @world_id} = Instance.info({@world_id, 1})
  end

  test "reload scripts is audited", %{conn: conn} do
    {:ok, view, _html} = live(conn, ~p"/admin/scripts")
    html = view |> element("#reload-scripts") |> render_click()
    assert html =~ "Scripts reloaded"
    assert [_] = audit("scripts.reload")
    # The zone still has its script (bindings from zone data are kept).
    assert Enum.any?(Instance.scripts({@world_id, 1}, :list), &(&1.module == PortalScript))
  end

  @tag permissions: ["server.view_logs"]
  test "without server.reload_data: no reload or trigger", %{conn: conn} do
    {:ok, _view, html} = live(conn, ~p"/admin/scripts")
    refute html =~ "Reload scripts"
    refute html =~ "Trigger hook"
  end
end
