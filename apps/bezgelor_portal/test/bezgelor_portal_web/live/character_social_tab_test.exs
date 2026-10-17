defmodule BezgelorPortalWeb.CharacterSocialTabTest do
  @moduledoc "The player's own read-only view of their character's friends."
  use BezgelorPortalWeb.AdminLiveCase, async: false
  @moduletag :no_client_data

  alias BezgelorDb.{Characters, Friendships, Realms}

  defp character(account_id, prefix) do
    n = System.unique_integer([:positive])

    realm =
      List.first(Realms.list_realms()) ||
        elem(Realms.create_realm(%{name: "Test", address: "127.0.0.1", port: 24000, type: :pve}), 1)

    suffix = n |> Integer.to_string() |> String.to_charlist() |> Enum.map(&(&1 + 49)) |> to_string()

    {:ok, c} =
      Characters.create_character(account_id, %{
        name: prefix <> suffix,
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

  test "shows friends, rivals, ignores and invites, read-only", %{conn: conn, admin: admin} do
    mine = character(admin.id, "Mine")
    {:ok, other} = BezgelorDb.Accounts.create_account("someone#{System.unique_integer([:positive])}@test.com", "password123")
    friend = character(other.id, "Pal")
    rival = character(other.id, "Foe")
    nuisance = character(other.id, "Nuisance")
    suitor = character(other.id, "Suitor")

    {:ok, _} = Friendships.put(mine.id, friend.id, 0, "from the raid")
    {:ok, _} = Friendships.put(mine.id, rival.id, 3)
    {:ok, _} = Friendships.put(mine.id, nuisance.id, 1)
    {:ok, _} = Friendships.create_invite(suitor.id, mine.id, "be friends?", 60)

    {:ok, view, _html} = live(conn, ~p"/characters/#{mine.id}")
    html = view |> element("button", "Friends") |> render_click()

    assert html =~ friend.name and html =~ "from the raid"
    assert html =~ rival.name
    assert html =~ nuisance.name
    assert html =~ suitor.name and html =~ "be friends?"
    refute html =~ "phx-click=\"remove"
  end

  test "an empty list explains where to add friends", %{conn: conn, admin: admin} do
    mine = character(admin.id, "Lonely")
    {:ok, view, _html} = live(conn, ~p"/characters/#{mine.id}")
    html = view |> element("button", "Friends") |> render_click()
    assert html =~ "No friends yet"
  end
end
