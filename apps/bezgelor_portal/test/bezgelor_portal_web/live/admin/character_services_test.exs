defmodule BezgelorPortalWeb.Admin.CharacterServicesTest do
  @moduledoc """
  The bank, durability and bind point tabs of the admin character page, their
  permissions and audit log entries, and the player's read-only Services tab.
  """
  use BezgelorPortalWeb.AdminLiveCase, async: false

  alias BezgelorDb.Inventory, as: Db
  alias BezgelorDb.Schema.InventoryItem
  alias BezgelorDb.{Accounts, Authorization, CharacterServices, Characters, Realms, Repo}

  @all [
    "characters.view",
    "characters.manage_bank",
    "characters.manage_durability",
    "characters.manage_bindpoint"
  ]

  @moduletag permissions: @all

  @chest 81_359
  @sword 81_346
  @stackable 987

  defp character(owner \\ nil) do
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

    {:ok, character} =
      Characters.create_character(owner.id, %{
        realm_id: realm.id,
        name: "Svc#{System.unique_integer([:positive])}",
        sex: 0,
        race: 1,
        class: 1,
        level: 3,
        faction_id: 167,
        world_id: 51,
        world_zone_id: 21
      })

    character
  end

  defp put_item(character, item_id, container, slot, opts \\ []) do
    %InventoryItem{}
    |> InventoryItem.changeset(%{
      character_id: character.id,
      item_id: item_id,
      container_type: container,
      bag_index: 0,
      slot: slot,
      quantity: Keyword.get(opts, :quantity, 1),
      max_stack: Keyword.get(opts, :max_stack, 1),
      durability: Keyword.get(opts, :durability, 100)
    })
    |> Repo.insert!()
  end

  defp open(conn, character, tab) do
    {:ok, view, _html} = live(conn, ~p"/admin/characters/#{character.id}")
    html = view |> element("button[role=tab]", tab) |> render_click()
    {view, html}
  end

  defp audit_actions(admin),
    do: Authorization.list_audit_log(admin_id: admin.id) |> Enum.map(& &1.action)

  describe "the bank tab" do
    test "shows the contents, the capacity and the bag slots", %{conn: conn} do
      character = character()
      put_item(character, @stackable, :bank, 0, quantity: 7, max_stack: 20)
      {view, html} = open(conn, character, "Bank")

      assert html =~ "bank-items"
      assert has_element?(view, "#bank-capacity", "1/32")
      assert html =~ "2 free + 0 bought"
      assert html =~ "5g"
      assert html =~ "7"
    end

    test "an empty bank says so", %{conn: conn} do
      {_view, html} = open(conn, character(), "Bank")
      assert html =~ "The bank is empty."
    end

    test "put items in the bank and move one to the bags, both audited", %{
      conn: conn,
      admin: admin
    } do
      character = character()
      {view, _} = open(conn, character, "Bank")

      html =
        view
        |> form("#bank-grant", %{"item_id" => "#{@chest}", "quantity" => "1"})
        |> render_submit()

      assert html =~ "Items put in the bank"
      assert [%{item_id: @chest, container_type: :bank}] = Db.get_items(character.id, :bank)

      item = hd(Db.get_items(character.id, :bank))
      html = view |> element("#bank-item-#{item.id} button", "Move to bags") |> render_click()
      assert html =~ "Item moved to the bags"
      assert Db.get_items(character.id, :bank) == []
      assert [%{item_id: @chest}] = Db.get_items(character.id, :bag)

      assert "character.bank_grant" in audit_actions(admin)
      assert "character.bank_withdraw" in audit_actions(admin)
    end

    test "a refused grant explains why and isn't audited", %{conn: conn, admin: admin} do
      character = character()
      {view, _} = open(conn, character, "Bank")

      html =
        view
        |> form("#bank-grant", %{"item_id" => "999999999", "quantity" => "1"})
        |> render_submit()

      assert html =~ "unknown item"
      refute "character.bank_grant" in audit_actions(admin)
    end

    test "set the bank bag slots bought", %{conn: conn, admin: admin} do
      character = character()
      {view, _} = open(conn, character, "Bank")

      html = view |> form("#bank-slots", %{"slots" => "4"}) |> render_submit()
      assert html =~ "Bank bag slots set"
      assert CharacterServices.get(character.id).bank_slots_bought == 4
      assert has_element?(view, "#bank-bag-slots", "6")
      assert "character.bank_slots_set" in audit_actions(admin)

      html = view |> form("#bank-slots", %{"slots" => "12"}) |> render_submit()
      assert html =~ "0 to 8"
    end
  end

  describe "the durability tab" do
    test "shows each durable item's durability and repair cost", %{conn: conn} do
      character = character()
      put_item(character, @chest, :equipped, 0, durability: 0)
      put_item(character, @sword, :equipped, 16, durability: 50)
      put_item(character, 8534, :equipped, 15, durability: 0)
      {_view, html} = open(conn, character, "Durability")

      assert html =~ "durability-items"
      assert html =~ "broken"
      assert html =~ "50%"
      # 19 + 11 copper
      assert html =~ "30c"
    end

    test "repair all is free and audited", %{conn: conn, admin: admin} do
      character = character()
      chest = put_item(character, @chest, :equipped, 0, durability: 0)
      sword = put_item(character, @sword, :equipped, 16, durability: 50)
      {view, _} = open(conn, character, "Durability")

      html = view |> element("#repair-all") |> render_click()
      assert html =~ "Equipment repaired"
      assert Repo.get(InventoryItem, chest.id).durability == 100
      assert Repo.get(InventoryItem, sword.id).durability == 100
      assert "character.repair_all" in audit_actions(admin)

      # nothing left
      assert has_element?(view, "#repair-all[disabled]")
    end

    test "nothing damaged: nothing to repair", %{conn: conn} do
      character = character()
      put_item(character, @chest, :equipped, 0)
      {view, html} = open(conn, character, "Durability")
      assert html =~ "durability-items"
      assert has_element?(view, "#repair-all[disabled]")
    end
  end

  describe "the bind point tab" do
    test "an unbound character, then bind, clear and end the cooldown", %{
      conn: conn,
      admin: admin
    } do
      character = character()
      {view, html} = open(conn, character, "Bind point")

      assert has_element?(view, "#bind-current", "none")
      assert html =~ "ready"

      html = view |> form("#bind-set", %{"id" => "21"}) |> render_submit()
      assert html =~ "Bind point set"
      assert has_element?(view, "#bind-current", "Thayd")
      assert has_element?(view, "#bind-place", "world 51")
      assert CharacterServices.get(character.id).bind_point_id == 21

      BezgelorWorld.Recall.cooldown_started(character.id)
      {view, _} = open(conn, character, "Bind point")
      assert render(view) =~ "19m"

      view |> element("#recall-reset") |> render_click()
      assert CharacterServices.get(character.id).recall_ready_at == nil

      view |> element("#bind-clear") |> render_click()
      assert CharacterServices.get(character.id).bind_point_id == 0

      actions = audit_actions(admin)
      assert "character.bindpoint_set" in actions
      assert "character.recall_reset" in actions
    end

    test "the Wake Here cooldown and the death rules; ending the cooldown is audited", %{conn: conn, admin: admin} do
      character = character()
      {view, _html} = open(conn, character, "Bind point")
      assert has_element?(view, "#wake-here-cooldown", "ready")
      assert has_element?(view, "#death-mode", "gentle")

      CharacterServices.set_wake_here_ready_at(character.id, DateTime.add(DateTime.utc_now(), 90, :second))
      {view, _} = open(conn, character, "Bind point")
      refute has_element?(view, "#wake-here-cooldown", "ready")

      view |> element("#wake-here-reset") |> render_click()
      assert CharacterServices.get(character.id).wake_here_ready_at == nil
      assert has_element?(view, "#wake-here-cooldown", "ready")
      assert "character.wake_here_reset" in audit_actions(admin)
    end

    test "lists all 62 bind points, those without a place marked", %{conn: conn} do
      {_view, html} = open(conn, character(), "Bind point")
      assert html =~ "All bind points (62)"
      assert html =~ "no known place"
      assert html =~ "Gallow"
    end
  end

  describe "permissions" do
    @tag permissions: ["characters.view"]
    test "without the manage permissions every tab is read only", %{conn: conn, admin: admin} do
      character = character()
      put_item(character, @chest, :equipped, 0, durability: 10)
      put_item(character, @stackable, :bank, 0, quantity: 2, max_stack: 20)

      {_view, html} = open(conn, character, "Bank")
      assert html =~ "Read only (needs characters.manage_bank)"
      refute html =~ "bank-grant"
      refute html =~ "Move to bags"

      {view, html} = open(conn, character, "Durability")
      assert html =~ "Read only (needs characters.manage_durability)"
      refute has_element?(view, "#repair-all")

      {view, html} = open(conn, character, "Bind point")
      assert html =~ "Read only (needs characters.manage_bindpoint)"
      refute has_element?(view, "#bind-set")

      assert audit_actions(admin) == []
    end

    @tag permissions: ["characters.view"]
    test "a forged event without the permission changes nothing", %{conn: conn, admin: admin} do
      character = character()
      {view, _} = open(conn, character, "Bank")

      html = view |> with_target("#services-bank") |> render_hook("bank_slots", %{"slots" => "3"})
      assert html =~ "You may not change this"
      assert CharacterServices.get(character.id).bank_slots_bought == 0
      assert audit_actions(admin) == []
    end
  end

  describe "the player's own page" do
    test "the Services tab shows the bank, durability and bind point read-only", %{
      conn: conn,
      admin: admin
    } do
      mine = character(admin)
      put_item(mine, @stackable, :bank, 0, quantity: 3, max_stack: 20)
      put_item(mine, @chest, :equipped, 0, durability: 40)
      CharacterServices.set_bind_point(mine.id, 6)

      {:ok, view, _html} = live(conn, ~p"/characters/#{mine.id}")
      html = view |> element("button[phx-value-tab='services']") |> render_click()

      assert has_element?(view, "#services-tab")
      assert html =~ "bank-items"
      assert html =~ "40%"
      assert has_element?(view, "#bind-current", "Gallow")
      refute html =~ "Read only"
      refute has_element?(view, "#repair-all")
      refute has_element?(view, "#bank-grant")
      refute has_element?(view, "#bind-set")
    end
  end
end
