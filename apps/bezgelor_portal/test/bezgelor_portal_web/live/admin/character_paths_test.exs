defmodule BezgelorPortalWeb.Admin.CharacterPathsTest do
  @moduledoc """
  The Paths tab of the admin character page (levels, per-mission state,
  complete and reset, audited), its permission, and the player's read-only
  Paths tab. The characters are offline: their stored progress is edited.
  """
  use BezgelorPortalWeb.AdminLiveCase, async: false

  alias BezgelorDb.{Accounts, Authorization, Characters, Paths, Realms}

  @moduletag permissions: ["characters.view", "characters.manage_paths"]

  # Northern Wilds Soldier episode 8: holdouts 33, 34, 156.
  defp character(owner \\ nil) do
    owner =
      owner ||
        elem(
          Accounts.create_account(
            "paths#{System.unique_integer([:positive])}@test.local",
            "password"
          ),
          1
        )

    realm =
      List.first(Realms.list_realms()) ||
        elem(
          Realms.create_realm(%{name: "Portal", address: "127.0.0.1", port: 24000, type: :pve}),
          1
        )

    {:ok, character} =
      Characters.create_character(owner.id, %{
        realm_id: realm.id,
        name: "Path#{System.unique_integer([:positive])}",
        sex: 0,
        race: 1,
        class: 1,
        level: 3,
        faction_id: 167,
        world_id: 426,
        world_zone_id: 35
      })

    # Progress in the episode, so its missions are listed.
    :ok =
      Paths.save_mission(character.id, %{
        mission_id: 33,
        completed: false,
        objective_flags: 0,
        state_flags: 0
      })

    character
  end

  defp open(conn, character) do
    {:ok, view, _html} = live(conn, ~p"/admin/characters/#{character.id}")
    html = view |> element("button[role=tab]", "Paths") |> render_click()
    {view, html}
  end

  defp audit_actions(admin),
    do: Authorization.list_audit_log(admin_id: admin.id) |> Enum.map(& &1.action)

  defp stored(character, mission), do: Map.get(Paths.missions(character.id), mission)

  test "levels and the episode's missions with their state and teleport targets", %{conn: conn} do
    {view, html} = open(conn, character())

    assert has_element?(view, "#path-level-0", "Level 1")
    assert html =~ "active"
    assert has_element?(view, "#path-mission-33", "Holdout")
    assert has_element?(view, "#path-mission-34")
    assert has_element?(view, "#path-mission-156")
    assert html =~ "/c teleport location 7760"
    assert html =~ "Offline: stored progress is edited"
  end

  test "complete and reset a mission, both audited", %{conn: conn, admin: admin} do
    character = character()
    {view, _} = open(conn, character)

    html = view |> element("#path-mission-34 button", "Complete") |> render_click()
    assert html =~ "Mission 34 completed"
    assert %{completed: true} = stored(character, 34)
    assert has_element?(view, "#path-mission-34", "complete")

    html = view |> element("#path-mission-34 button", "Reset") |> render_click()
    assert html =~ "Mission 34 reset"
    assert %{completed: false, objective_flags: 0} = stored(character, 34)

    assert "character.path_mission_complete" in audit_actions(admin)
    assert "character.path_mission_reset" in audit_actions(admin)
  end

  @tag permissions: ["characters.view"]
  test "without characters.manage_paths the tab is read only and forged events change nothing", %{
    conn: conn,
    admin: admin
  } do
    character = character()
    {view, html} = open(conn, character)
    assert html =~ "Read only (needs characters.manage_paths)"
    refute has_element?(view, "#path-mission-34 button")

    html = view |> with_target("#paths") |> render_hook("complete", %{"id" => "34"})
    assert html =~ "You may not change this"
    assert stored(character, 34) == nil
    assert audit_actions(admin) == []
  end

  test "the player's own page shows its paths read-only", %{conn: conn, admin: admin} do
    mine = character(admin)
    {:ok, view, _html} = live(conn, ~p"/characters/#{mine.id}")
    html = view |> element("button[phx-value-tab='paths']") |> render_click()

    assert has_element?(view, "#paths-tab")
    assert has_element?(view, "#path-mission-33")
    refute html =~ "Read only"
    refute has_element?(view, "#path-mission-33 button")
  end
end
