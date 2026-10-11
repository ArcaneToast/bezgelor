defmodule BezgelorPortalWeb.Admin.InstancesLiveTest do
  use BezgelorPortalWeb.AdminLiveCase, async: false

  alias BezgelorWorld.WorldManager
  alias BezgelorWorld.Zone.InstanceSupervisor

  # A world id with no creature spawns, so the instance starts empty and fast.
  @world_id 59_999

  setup do
    {:ok, _pid} =
      InstanceSupervisor.start_instance(@world_id, 1, %{id: @world_id, name: "Portal Test Zone"})

    on_exit(fn -> InstanceSupervisor.stop_instance(@world_id, 1) end)
    :ok
  end

  test "lists running zone instances with their counts", %{conn: conn} do
    {:ok, _view, html} = live(conn, ~p"/admin/instances")

    assert html =~ "Zone Instances"
    assert html =~ "Portal Test Zone"
    refute html =~ "Lockout"
  end

  test "shows an instance's players and kicks one", %{conn: conn} do
    account_id = System.unique_integer([:positive])
    :ok = WorldManager.register_session(account_id, account_id, "ZoneWalker", self())
    :ok = WorldManager.update_session_zone(account_id, @world_id, 1)
    on_exit(fn -> WorldManager.unregister_session(account_id) end)

    {:ok, view, _html} = live(conn, ~p"/admin/instances")

    html =
      view
      |> element("button[phx-value-zone='#{@world_id}']", "Players")
      |> render_click()

    assert html =~ "ZoneWalker"

    view |> element("button[phx-value-account='#{account_id}']", "Kick") |> render_click()
    assert_receive {:disconnect, "Kicked by administrator"}
  end
end
