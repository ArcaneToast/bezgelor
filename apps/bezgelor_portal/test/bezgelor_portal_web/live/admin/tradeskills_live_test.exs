defmodule BezgelorPortalWeb.Admin.TradeskillsLiveTest do
  @moduledoc """
  The tradeskills admin page (schematic browser, gathering node spawns), the
  admin character Tradeskills tab with its GM actions, permissions and audit
  entries, and the player's read-only tab.
  """
  use BezgelorPortalWeb.AdminLiveCase, async: false

  alias BezgelorDb.{Accounts, Authorization, Characters, Realms}
  alias BezgelorWorld.{SupplySatchel, Tradeskills}

  @all ["tradeskills.view", "characters.manage_tradeskills", "characters.view"]

  defp character(owner \\ nil) do
    owner = owner || elem(Accounts.create_account("ts#{System.unique_integer([:positive])}@test.local", "password"), 1)

    realm =
      List.first(Realms.list_realms()) ||
        elem(Realms.create_realm(%{name: "Portal", address: "127.0.0.1", port: 24000, type: :pve}), 1)

    suffix = System.unique_integer([:positive]) |> Integer.to_string() |> String.to_charlist() |> Enum.map(&(&1 + 49)) |> to_string()

    {:ok, character} =
      Characters.create_character(owner.id, %{
        realm_id: realm.id, name: "Crafter" <> suffix, sex: 0, race: 1, class: 1, level: 20,
        faction_id: 166, world_id: 426, world_zone_id: 0
      })

    character
  end

  defp audited?(admin, action), do: action in Enum.map(Authorization.list_audit_log(admin_id: admin.id), & &1.action)

  describe "the admin page" do
    @tag permissions: @all
    test "schematics: filter by tradeskill and name, a schematic's variants", %{conn: conn} do
      {:ok, view, _html} = live(conn, ~p"/admin/tradeskills")
      html = view |> form("#schematic-filter", tradeskill: "2", tier: "", q: "") |> render_change()
      assert html =~ "schematic-1098"
      {:ok, view, html} = live(conn, ~p"/admin/tradeskills?schematic=1098")
      assert has_element?(view, "#variant-1099")
      assert html =~ "discoverable"
    end

    @tag permissions: @all
    test "gathering node spawns per world, and a node's positions", %{conn: conn} do
      {:ok, view, html} = live(conn, ~p"/admin/tradeskills?tab=nodes")
      assert has_element?(view, "#node-world-51")
      assert html =~ "Mining"
      {:ok, view, _} = live(conn, ~p"/admin/tradeskills?tab=nodes&world=51&creature=18563")
      assert has_element?(view, "#node-positions")
    end

    @tag permissions: ["characters.view"]
    test "needs tradeskills.view", %{conn: conn} do
      assert {:error, {:redirect, %{to: "/admin", flash: %{"error" => message}}}} =
               live(conn, ~p"/admin/tradeskills")

      assert message =~ "tradeskills.view"
    end
  end

  describe "character pages" do
    @tag permissions: @all
    test "the Tradeskills tab lists the bonuses a character's talents give", %{conn: conn} do
      c = character()
      {:ok, _} = Tradeskills.learn(%{id: c.id, name: c.name}, 1, 0)
      BezgelorDb.Tradeskills.put_tradeskill(c.id, 1, %{talent_points: 3, talents: [359]})
      {:ok, view, _html} = live(conn, ~p"/admin/characters/#{c.id}")
      html = view |> element("button[role=tab]", "Tradeskills") |> render_click()
      assert has_element?(view, "#bonus-359")
      assert html =~ "Decreases failure rate by 10%"
    end

    @tag permissions: @all
    test "the admin Tradeskills tab: list, set XP, teach, satchel, cooldown (audited)", %{conn: conn, admin: admin} do
      c = character()
      {:ok, _} = Tradeskills.learn(%{id: c.id, name: c.name}, 13, 0)
      {:ok, view, _html} = live(conn, ~p"/admin/characters/#{c.id}")
      html = view |> element("button[role=tab]", "Tradeskills") |> render_click()
      assert html =~ "tradeskill-13"

      view |> form("#tradeskill-set-xp", tradeskill_id: "13", xp: "1500") |> render_submit()
      assert %{xp: 1500} = Enum.find(Tradeskills.list(c.id), &(&1.tradeskill_id == 13))
      assert audited?(admin, "character.tradeskill_xp")

      view |> form("#tradeskill-teach", schematic_id: "1098") |> render_submit()
      assert has_element?(view, "#schematic-1098")
      assert audited?(admin, "character.tradeskill_teach")

      view |> form("#tradeskill-satchel-set", item_id: "81821", amount: "40") |> render_submit()
      assert SupplySatchel.count(SupplySatchel.load(c.id), 81_821) == 40
      assert has_element?(view, "#satchel-165")

      view |> element("#tradeskill-clear-cooldown") |> render_click()
      assert audited?(admin, "character.tradeskill_cooldown")
    end

    @tag permissions: ["characters.view"]
    test "read only without characters.manage_tradeskills", %{conn: conn} do
      c = character()
      {:ok, view, _html} = live(conn, ~p"/admin/characters/#{c.id}")
      view |> element("button[role=tab]", "Tradeskills") |> render_click()
      refute has_element?(view, "#tradeskill-actions")
    end

    @tag permissions: @all
    test "the player's own page: read only", %{conn: conn, admin: admin} do
      mine = character(admin)
      {:ok, _} = Tradeskills.learn(%{id: mine.id, name: mine.name}, 13, 0)
      {:ok, view, _html} = live(conn, ~p"/characters/#{mine.id}")
      html = view |> element("button[phx-value-tab='tradeskills']") |> render_click()
      assert html =~ "Mining"
      refute html =~ "tradeskill-actions"
    end
  end
end
