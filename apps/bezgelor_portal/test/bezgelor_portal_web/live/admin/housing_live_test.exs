defmodule BezgelorPortalWeb.Admin.HousingLiveTest do
  @moduledoc """
  The housing admin pages: the residence list and search, a residence's
  detail (decor counts, plugs, privacy, neighbours), the GM actions (add and
  remove decor, privacy, reset, teleport) with their permissions and audit
  entries; the admin character Housing tab and the player's read-only tab.
  """
  use BezgelorPortalWeb.AdminLiveCase, async: false

  alias BezgelorDb.{Accounts, Authorization, Characters, Realms}
  alias BezgelorDb.Housing, as: Db
  alias BezgelorWorld.Housing

  @all ["housing.view", "housing.manage", "characters.view", "characters.teleport"]

  defp character(owner \\ nil, prefix \\ "Home") do
    owner =
      owner ||
        elem(
          Accounts.create_account(
            "owner#{System.unique_integer([:positive])}@test.local",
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

    suffix =
      System.unique_integer([:positive])
      |> Integer.to_string()
      |> String.to_charlist()
      |> Enum.map(&(&1 + 49))
      |> to_string()

    {:ok, character} =
      Characters.create_character(owner.id, %{
        realm_id: realm.id,
        name: prefix <> suffix,
        sex: 0,
        race: 1,
        class: 1,
        level: 20,
        faction_id: 166,
        world_id: 426,
        world_zone_id: 0
      })

    character
  end

  defp residence(character) do
    {:ok, r} = Housing.ensure_residence(character)
    {:ok, 2} = Housing.add_decor(r.id, 4, 2)
    r
  end

  defp audited?(admin, action),
    do: action in Enum.map(Authorization.list_audit_log(admin_id: admin.id), & &1.action)

  describe "the list" do
    @tag permissions: @all
    test "lists residences with their owner, privacy and decor; search", %{conn: conn} do
      owner = character()
      r = residence(owner)

      {:ok, view, html} = live(conn, ~p"/admin/housing")
      assert has_element?(view, "#residence-#{r.id}")
      assert html =~ "#{owner.name}&#39;s House" or html =~ owner.name
      assert html =~ "Public"

      html = view |> form("#residence-search", q: "nobody-has-this-name") |> render_change()
      refute html =~ "residence-#{r.id}\""
      html = view |> form("#residence-search", q: owner.name) |> render_change()
      assert html =~ "residence-#{r.id}"
    end

    @tag permissions: ["characters.view"]
    test "needs housing.view", %{conn: conn} do
      assert {:error, {:redirect, %{to: "/admin", flash: %{"error" => message}}}} =
               live(conn, ~p"/admin/housing")

      assert message =~ "housing.view"
    end
  end

  describe "a residence" do
    @tag permissions: @all
    test "shows plugs, decor and privacy; adds and removes decor, sets privacy, resets (audited)",
         %{conn: conn, admin: admin} do
      owner = character()
      r = residence(owner)

      {:ok, view, html} = live(conn, ~p"/admin/housing/#{r.id}")
      assert html =~ "Construction Yard"
      assert view |> element("#residence-crated") |> render() =~ "2"
      assert view |> element("#residence-privacy") |> render() =~ "Public"

      html =
        view |> form("#residence-grant-form", decor_info_id: "4", count: "3") |> render_submit()

      assert html =~ "3 decor added to the crate"
      assert view |> element("#residence-crated") |> render() =~ "5"
      assert audited?(admin, "housing.decor_grant")

      [first | _] = Db.load(r.id).decor
      html = view |> element("#decor-#{first.id} button", "Remove") |> render_click()
      assert html =~ "Decor #{first.id} removed"
      assert audited?(admin, "housing.decor_remove")

      html = view |> form("#residence-privacy-form", level: "3") |> render_submit()
      assert html =~ "Privacy: Private"
      assert %{privacy_level: 3} = Db.get(r.id)
      assert audited?(admin, "housing.privacy")

      html = view |> element("#residence-reset") |> render_click()
      assert html =~ "Residence reset"
      assert Db.decor_counts(r.id) == %{placed: 0, crated: 0}
      assert audited?(admin, "housing.reset")

      # Teleporting an offline character is refused.
      html =
        view |> form("#residence-teleport-form", character_id: "#{owner.id}") |> render_submit()

      assert html =~ "offline"
    end

    @tag permissions: @all
    test "the house's exterior as the client gets it: residence info and default parts", %{conn: conn} do
      r = residence(character())
      # Cozy Cassian House -> HousingResidenceInfo 22.
      :ok = Db.put_plot(r.id, 0, %{plug_item_id: 293, build_state: 4})

      {:ok, view, _html} = live(conn, ~p"/admin/housing/#{r.id}")
      exterior = view |> element("#residence-exterior") |> render()
      assert exterior =~ "residence info 22"
      assert exterior =~ "Blue Roof (Cassian)"
      assert exterior =~ "Door (Small, Cassian)"
    end

    @tag permissions: @all
    test "a decayed plug shows Needs repair and the GM repairs it (audited)", %{conn: conn, admin: admin} do
      r = residence(character())
      past = DateTime.utc_now() |> DateTime.add(-3600, :second) |> DateTime.truncate(:second)
      # Mineral Deposit Tier 1 on a small plot, built, its upkeep ran out an hour ago.
      :ok = Db.put_plot(r.id, 2, %{plug_item_id: 25, build_state: 1, upkeep_expires_at: past})

      {:ok, view, html} = live(conn, ~p"/admin/housing/#{r.id}")
      assert html =~ "Mineral Deposit Tier 1"
      assert view |> element("#plot-2") |> render() =~ "Needs repair"

      html = view |> element("#plot-repair-2") |> render_click()
      assert html =~ "Plot 2 repaired"
      assert audited?(admin, "housing.plug_repair")
      assert %DateTime{} = at = BezgelorDb.Repo.get_by(BezgelorDb.Schema.ResidencePlot, residence_id: r.id, index: 2).upkeep_expires_at
      assert DateTime.compare(at, DateTime.utc_now()) == :gt
      assert view |> element("#plot-2") |> render() =~ "d left"
    end

    @tag permissions: ["housing.view", "characters.view"]
    test "read only without housing.manage; forged events are refused", %{conn: conn} do
      r = residence(character())
      {:ok, view, _html} = live(conn, ~p"/admin/housing/#{r.id}")
      refute has_element?(view, "#residence-grant-form")
      refute has_element?(view, "#residence-reset")
      html = render_hook(view, "reset", %{"keep" => "false"})
      assert html =~ "Needs housing.manage"
      assert Db.decor_counts(r.id).crated == 2
    end
  end

  describe "character pages" do
    @tag permissions: @all
    test "the admin character page's Housing tab", %{conn: conn} do
      owner = character()
      r = residence(owner)
      {:ok, view, _html} = live(conn, ~p"/admin/characters/#{owner.id}")
      html = view |> element("button[role=tab]", "Housing") |> render_click()
      assert html =~ "0 decor placed, 2 in the crate"
      assert html =~ "/admin/housing/#{r.id}"
    end

    @tag permissions: @all
    test "the player's own page: read only, no manage link", %{conn: conn, admin: admin} do
      mine = character(admin)
      residence(mine)
      {:ok, view, _html} = live(conn, ~p"/characters/#{mine.id}")
      html = view |> element("button[phx-value-tab='housing']") |> render_click()
      assert html =~ "2 in the crate"
      refute html =~ "Manage"
    end
  end
end
