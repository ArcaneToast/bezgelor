defmodule BezgelorPortalWeb.Admin.CharacterTutorialTest do
  @moduledoc """
  The New Player Experience tab of the admin character page: the chain's
  progress, Skip (Veteran start, level 3, quests completed) and Reset (quests
  forgotten, back to the cryo bay), audited; read only without the
  permission; read only on the player's own page.
  """
  use BezgelorPortalWeb.AdminLiveCase, async: false

  alias BezgelorDb.{Accounts, Authorization, Characters, Quests, Realms}

  @moduletag permissions: ["characters.view", "characters.manage_tutorial"]

  defp character(owner \\ nil, attrs \\ %{}) do
    owner_id =
      owner ||
        elem(Accounts.create_account("npe#{System.unique_integer([:positive])}@test.local", "password"), 1).id

    realm =
      List.first(Realms.list_realms()) ||
        elem(Realms.create_realm(%{name: "Portal", address: "127.0.0.1", port: 24000, type: :pve}), 1)

    {:ok, character} =
      Characters.create_character(
        owner_id,
        Map.merge(
          %{
            realm_id: realm.id,
            name: "Novice#{System.unique_integer([:positive])}",
            sex: 0,
            race: 4,
            class: 1,
            level: 1,
            faction_id: 167,
            world_id: 3460,
            world_zone_id: 6009,
            location_x: 29.1,
            location_y: -853.9,
            location_z: -560.2
          },
          attrs
        )
      )

    character
  end

  defp open(conn, character) do
    {:ok, view, _html} = live(conn, ~p"/admin/characters/#{character.id}")
    html = view |> element("button[role=tab]", "New Player Experience") |> render_click()
    {view, html}
  end

  defp audit_actions(admin), do: Authorization.list_audit_log(admin_id: admin.id) |> Enum.map(& &1.action)

  test "shows the faction's chain with each quest's state", %{conn: conn} do
    character = character()
    {:ok, _} = Quests.complete_quest(character.id, 10_513)
    {:ok, _} = Quests.save_quest_state(character.id, 10_527, :accepted, [1, 0, 0, 0, 0], 2)

    {view, html} = open(conn, character)
    assert html =~ "Navigating Nexus"
    assert html =~ "Bon Voyage"
    assert html =~ "In the tutorial"
    assert view |> element("#npe-step-10513") |> render() =~ "Completed"
    assert view |> element("#npe-step-10527") |> render() =~ "In progress"
    assert view |> element("#npe-step-10527") |> render() =~ "1 / 5"
  end

  test "Skip: the Aurin's Veteran start (Everstar Grove), level 3, the quests completed, audited",
       %{conn: conn, admin: admin} do
    character = character()
    {view, _} = open(conn, character)
    assert view |> element("#npe-skip") |> render_click() =~ "Tutorial skipped"

    character = Characters.get_character(character.id)
    assert character.world_id == 990
    assert character.level == 3 and character.total_xp == 1710
    assert Quests.has_completed?(character.id, 10_528)
    assert "character.npe_skip" in audit_actions(admin)
  end

  test "Reset: the quests forgotten, back to the cryo bay, audited", %{conn: conn, admin: admin} do
    character = character(nil, %{world_id: 426, world_zone_id: 0, level: 3})
    {:ok, _} = Quests.complete_quest(character.id, 10_513)
    {:ok, _} = Quests.complete_quest(character.id, 10_528)

    {view, _} = open(conn, character)
    assert view |> element("#npe-reset") |> render_click() =~ "Tutorial reset"

    character = Characters.get_character(character.id)
    assert character.world_id == 3460 and character.world_zone_id == 6009
    refute Quests.has_completed?(character.id, 10_513)
    refute Quests.has_completed?(character.id, 10_528)
    assert "character.npe_reset" in audit_actions(admin)
  end

  describe "permissions" do
    @tag permissions: ["characters.view"]
    test "without characters.manage_tutorial the tab is read only", %{conn: conn, admin: admin} do
      {view, html} = open(conn, character())
      assert html =~ "Read only"
      refute has_element?(view, "#npe-skip")
      assert audit_actions(admin) == []
    end
  end

  test "the player's own page shows the progress read only", %{conn: conn, admin: admin} do
    mine = character(admin.id)
    {:ok, view, _html} = live(conn, ~p"/characters/#{mine.id}")
    html = view |> element(".tab", "Tutorial") |> render_click()
    assert html =~ "Navigating Nexus"
    refute has_element?(view, "#npe-skip")
    refute html =~ "Read only"
  end
end
