defmodule BezgelorPortalWeb.SignedInPagesTest do
  @moduledoc "Signed-in pages say only what is true: real currencies, real server status, legal links."
  use BezgelorPortalWeb.AdminLiveCase, async: false
  @moduletag :no_client_data

  alias BezgelorDb.{Characters, Inventory, Realms}

  defp character(account_id) do
    realm =
      List.first(Realms.list_realms()) ||
        elem(Realms.create_realm(%{name: "Test", address: "127.0.0.1", port: 24000, type: :pve}), 1)

    {:ok, c} =
      Characters.create_character(account_id, %{
        name: "Rich" <> (System.unique_integer([:positive]) |> Integer.to_string() |> String.to_charlist() |> Enum.map(&(&1 + 49)) |> to_string()),
        sex: 0,
        race: 1,
        class: 1,
        level: 9,
        realm_id: realm.id,
        faction_id: 166,
        world_id: 1,
        world_zone_id: 100
      })

    c
  end

  test "the dashboard tells a new player how to start playing", %{conn: conn, admin: admin} do
    {:ok, _view, html} = live(conn, ~p"/dashboard")

    assert html =~ "Start playing"
    assert html =~ "build 16042"
    assert html =~ ~s(href="/downloads/bezgelor-launcher.bat")
    assert html =~ ~s(href="/download")
    assert html =~ admin.email
    assert html =~ "sign in with"
  end

  test "the currencies tab shows what the character holds, not zeros", %{conn: conn, admin: admin} do
    mine = character(admin.id)
    {:ok, _} = Inventory.modify_currency(mine.id, :gold, 12_345)
    {:ok, _} = Inventory.modify_currency(mine.id, :prestige, 77)

    {:ok, view, _html} = live(conn, ~p"/characters/#{mine.id}")
    html = view |> element("button", "Currencies") |> render_click()

    assert html =~ "Credits"
    assert html =~ "1g 23s 45c"
    assert html =~ "Prestige"
    assert html =~ ">77<"
    refute html =~ "Gold"
    refute html =~ "coming soon"
  end

  test "a character with nothing shows zero credits", %{conn: conn, admin: admin} do
    mine = character(admin.id)
    {:ok, view, _html} = live(conn, ~p"/characters/#{mine.id}")
    html = view |> element("button", "Currencies") |> render_click()
    assert html =~ "0c"
  end

  test "the signed-in footer links the terms and privacy policy", %{conn: conn} do
    {:ok, _view, html} = live(conn, ~p"/dashboard")
    assert html =~ ~s(href="/terms")
    assert html =~ ~s(href="/privacy")
  end

  @tag permissions: ["server.view_logs", "economy.view_stats"]
  test "the economy page links to the marketplace instead of saying it is missing", %{conn: conn} do
    {:ok, _view, html} = live(conn, ~p"/admin/economy")
    assert html =~ ~s(href="/admin/marketplace")
    refute html =~ "Not yet implemented"
  end

  test "the admin dashboard shows the world server's real status", %{conn: conn} do
    {:ok, _view, html} = live(conn, ~p"/admin")
    refute html =~ "Portal operational"
    refute html =~ "Real-time tracking coming soon"

    case BezgelorPortalWeb.ServerStatus.fetch() do
      {:ok, %{online_players: n}} ->
        assert html =~ ~s(id="online-players")
        assert html =~ ">#{n}<"
        assert html =~ "Online"

      :unavailable ->
        assert html =~ "Unavailable"
    end
  end
end
