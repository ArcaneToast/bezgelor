defmodule BezgelorPortalWeb.Admin.CharacterInstancesTest do
  @moduledoc """
  The Instances tab (instanced maps, F4): a character's lockouts and return
  location on the admin page, removing a lockout (permission, audit log), and
  the player's read-only view.
  """
  use BezgelorPortalWeb.AdminLiveCase, async: false
  @moduletag :no_client_data

  alias BezgelorDb.{Accounts, Authorization, Characters, Realms}

  @moduletag permissions: ["characters.view", "instances.reset_lockouts"]

  defp character(owner \\ nil) do
    owner = owner || elem(Accounts.create_account("owner#{System.unique_integer([:positive])}@test.local", "password"), 1)

    realm =
      List.first(Realms.list_realms()) ||
        elem(Realms.create_realm(%{name: "Portal", address: "127.0.0.1", port: 24000, type: :pve}), 1)

    {:ok, character} =
      Characters.create_character(owner.id, %{
        realm_id: realm.id,
        name: "Inst#{System.unique_integer([:positive])}",
        sex: 0,
        race: 1,
        class: 1,
        level: 50,
        faction_id: 167,
        world_id: 1462,
        world_zone_id: 0
      })

    character
  end

  defp save(character) do
    {:ok, _} =
      BezgelorDb.Instances.save(
        %{
          character_id: character.id,
          world_id: 1462,
          difficulty: 1,
          instance_id: 4242,
          prime_level: 0,
          expires_at: DateTime.add(DateTime.utc_now(), 3 * 86_400, :second) |> DateTime.truncate(:second)
        },
        "experiment_x89"
      )

    {:ok, _} = BezgelorDb.Instances.put_return(character.id, %{world_id: 1061, position: {4425.0, -910.0, -4410.0}})
  end

  defp open(conn, character) do
    {:ok, view, _html} = live(conn, ~p"/admin/characters/#{character.id}")
    html = view |> element("button[role=tab]", "Instances") |> render_click()
    {view, html}
  end

  test "lists the lockouts and the return location, and removes a lockout (audited)", %{conn: conn, admin: admin} do
    character = character()
    save(character)
    {view, html} = open(conn, character)

    assert has_element?(view, "#lockout-1462-1")
    assert html =~ "Genetic Archives"
    assert html =~ "experiment_x89"
    assert html =~ "4242"
    assert html =~ "Returns to world 1061"

    html = view |> element("#lockout-1462-1 button", "Reset") |> render_click()
    assert html =~ "1 lockout(s) removed"
    refute has_element?(view, "#lockout-1462-1")
    assert BezgelorDb.Instances.lockouts(character.id) == []
    assert "character.lockout_reset" in Enum.map(Authorization.list_audit_log(admin_id: admin.id), & &1.action)
  end

  @tag permissions: ["characters.view"]
  test "without instances.reset_lockouts it is read only", %{conn: conn} do
    character = character()
    save(character)
    {view, html} = open(conn, character)
    assert html =~ "Read only (needs instances.reset_lockouts)"
    refute has_element?(view, "#lockout-1462-1 button")
  end

  test "the player's own page shows them read only", %{conn: conn, admin: admin} do
    mine = character(admin)
    save(mine)
    {:ok, view, _html} = live(conn, ~p"/characters/#{mine.id}")
    html = view |> element("button[phx-value-tab='instances']") |> render_click()
    assert has_element?(view, "#lockout-1462-1")
    assert html =~ "experiment_x89"
    refute has_element?(view, "#lockout-1462-1 button")
    refute html =~ "Read only"
  end
end
