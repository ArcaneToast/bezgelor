defmodule BezgelorPortalWeb.Admin.TeleportersLiveTest do
  use BezgelorPortalWeb.AdminLiveCase, async: false
  @moduletag :no_client_data

  @moduletag permissions: ["server.view_logs"]

  test "lists the pads with their rule, provenance and the GM command", %{conn: conn} do
    {:ok, view, html} = live(conn, ~p"/admin/teleporters")

    assert html =~ "Teleporters"
    assert html =~ "Exo-Lab 79"
    assert html =~ "quest_direction"
    assert html =~ "derived"
    # the command that takes a GM to the pad (one unit above it)
    assert html =~ "/c teleport coordinates"
    assert has_element?(view, "#teleporters")
  end

  test "filters by name, world or quest", %{conn: conn} do
    {:ok, view, _html} = live(conn, ~p"/admin/teleporters")

    html = view |> element("form") |> render_change(%{"filter" => "Exo-Lab 78"})
    assert html =~ "Exo-Lab 78"
    refute html =~ "Exo-Lab 79"

    html = view |> element("form") |> render_change(%{"filter" => "5693"})
    assert html =~ "Exo-Lab 79"
    refute html =~ "Exo-Lab 78"

    html = view |> element("form") |> render_change(%{"filter" => "nothing like it"})
    assert html =~ "No pad matches"
  end
end
