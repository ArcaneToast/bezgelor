defmodule BezgelorPortalWeb.Admin.AccountLayerTest do
  @moduledoc """
  The account page's currencies, entitlements and account items: what they show,
  what an admin with the permissions can change, that every change is audited and
  trailed, that an online player's client is told, and the player's read-only view.
  """
  use BezgelorPortalWeb.AdminLiveCase, async: false

  alias BezgelorDb.{AccountCurrencies, AccountItems, Accounts, Authorization, Characters, Entitlements, Realms}

  @moduletag permissions: ["users.view", "economy.grant_currency", "economy.grant_items", "characters.view"]

  defp owner do
    {:ok, owner} = Accounts.create_account("owner#{System.unique_integer([:positive])}@test.local", "password")
    owner
  end

  defp character(owner) do
    realm =
      List.first(Realms.list_realms()) ||
        elem(Realms.create_realm(%{name: "Portal", address: "127.0.0.1", port: 24000, type: :pve}), 1)

    {:ok, character} =
      Characters.create_character(owner.id, %{
        realm_id: realm.id,
        name: "Acc#{System.unique_integer([:positive])}",
        sex: 0,
        race: 1,
        class: 1,
        level: 3,
        faction_id: 167,
        world_id: 426,
        world_zone_id: 647
      })

    character
  end

  defp open(conn, owner) do
    {:ok, view, html} = live(conn, ~p"/admin/users/#{owner.id}")
    {view, html}
  end

  # (sorted: entries made in the same second have no defined order)
  defp audit_actions(admin), do: Authorization.list_audit_log(admin_id: admin.id) |> Enum.map(& &1.action) |> Enum.sort()

  describe "currencies" do
    test "lists all 17 account currencies with the balances", %{conn: conn} do
      owner = owner()
      {:ok, _} = AccountCurrencies.add(owner.id, 9, 12, "test")
      {view, html} = open(conn, owner)

      assert html =~ "Account currencies"
      assert has_element?(view, "#currency-9")
      assert render(view) =~ "Service Token"
      assert has_element?(view, "#currency-balance-9", "12")
      assert has_element?(view, "#currency-18")
    end

    test "grant, revoke and set change the balance, leave a trail and are audited", %{conn: conn, admin: admin} do
      owner = owner()
      {view, _} = open(conn, owner)

      view |> form("#currency-9 form", %{"amount" => "25"}) |> render_submit(%{"op" => "grant"})
      assert has_element?(view, "#currency-balance-9", "25")
      assert AccountCurrencies.balance(owner.id, 9) == 25

      view |> form("#currency-9 form", %{"amount" => "5"}) |> render_submit(%{"op" => "revoke"})
      assert AccountCurrencies.balance(owner.id, 9) == 20

      view |> form("#currency-9 form", %{"amount" => "7"}) |> render_submit(%{"op" => "set"})
      assert AccountCurrencies.balance(owner.id, 9) == 7

      assert ["account.currency_grant", "account.currency_revoke", "account.currency_set"] = audit_actions(admin)

      [set, revoke, grant] = AccountCurrencies.transactions(owner.id)
      assert grant.actor =~ admin.email
      assert {grant.delta, revoke.delta, set.delta} == {25, -5, -13}
      assert grant.reason == "admin_portal"
      assert has_element?(view, "#currency-log")
    end

    test "revoking more than the balance is refused and not audited", %{conn: conn, admin: admin} do
      owner = owner()
      {view, _} = open(conn, owner)
      html = view |> form("#currency-9 form", %{"amount" => "5"}) |> render_submit(%{"op" => "revoke"})

      assert html =~ "insufficient_funds"
      assert AccountCurrencies.balance(owner.id, 9) == 0
      assert audit_actions(admin) == []
    end

    test "an online player's client is told at once", %{conn: conn} do
      owner = owner()
      character = character(owner)
      BezgelorWorld.WorldManager.register_session(owner.id, character.id, character.name, self())
      on_exit(fn -> BezgelorWorld.WorldManager.unregister_session(owner.id, self()) end)

      {view, _} = open(conn, owner)
      view |> form("#currency-9 form", %{"amount" => "3"}) |> render_submit(%{"op" => "grant"})

      assert_receive {:"$gen_cast", {:send_packet, :server_account_currency_grant, data}}, 1_000
      assert {:ok, 9, _} = BezgelorProtocol.PacketReader.read_bits(BezgelorProtocol.PacketReader.new(data), 5)
    end

    @tag permissions: ["users.view"]
    test "without economy.grant_currency the balances are read only", %{conn: conn, admin: admin} do
      owner = owner()
      {view, html} = open(conn, owner)

      assert html =~ "Read only (needs economy.grant_currency)"
      refute has_element?(view, "#currency-9 form")
      assert audit_actions(admin) == []

      # a forged event is refused too
      html = view |> with_target("#account-layer") |> render_click("currency", %{"currency_id" => "9", "amount" => "5", "op" => "grant"})
      assert html =~ "You may not change currencies"
      assert AccountCurrencies.balance(owner.id, 9) == 0
      assert audit_actions(admin) == []
    end
  end

  describe "entitlements" do
    test "an account entitlement is added and shown", %{conn: conn, admin: admin} do
      owner = owner()
      {view, _} = open(conn, owner)

      view
      |> form("#entitlement-form", %{"id" => "36", "character_id" => "", "count" => "100"})
      |> render_submit(%{"op" => "set"})

      assert has_element?(view, "#entitlement-36", "100 / 2000")
      assert Entitlements.list_account(owner.id) == %{36 => 100}
      assert "account.entitlement_set" in audit_actions(admin)
    end

    test "a character entitlement goes to the chosen character", %{conn: conn} do
      owner = owner()
      character = character(owner)
      {view, _} = open(conn, owner)

      view
      |> form("#entitlement-form", %{"id" => "3", "character_id" => "#{character.id}", "count" => "2"})
      |> render_submit(%{"op" => "add"})

      assert Entitlements.list_character(character.id) == %{3 => 2}
    end

    test "a count over the maximum is refused", %{conn: conn, admin: admin} do
      owner = owner()
      {view, _} = open(conn, owner)

      html =
        view
        |> form("#entitlement-form", %{"id" => "36", "character_id" => "", "count" => "9999"})
        |> render_submit(%{"op" => "set"})

      assert html =~ "over_max"
      assert Entitlements.list_account(owner.id) == %{}
      assert audit_actions(admin) == []
    end
  end

  describe "account items" do
    test "give an item to the inventory or the pending list, then remove it", %{conn: conn, admin: admin} do
      owner = owner()
      {view, _} = open(conn, owner)

      view |> form("#item-form", %{"account_item_id" => "85", "kind" => "inventory"}) |> render_submit()
      assert [%{account_item_id: 85} = row] = AccountItems.list(owner.id)
      assert has_element?(view, "#account-item-#{row.id}")

      view |> form("#item-form", %{"account_item_id" => "85", "kind" => "pending"}) |> render_submit()
      assert [%{transaction_id: transaction}] = AccountItems.pending(owner.id)
      assert has_element?(view, "#pending-item-#{hd(AccountItems.pending(owner.id)).id}")

      view |> element("#account-item-#{row.id} button", "Remove") |> render_click()
      assert AccountItems.list(owner.id) == []
      assert transaction != nil

      assert audit_actions(admin) == ["account.item_grant", "account.item_grant", "account.item_remove"]
    end

    test "an online player gets the item at once", %{conn: conn} do
      owner = owner()
      character = character(owner)
      BezgelorWorld.WorldManager.register_session(owner.id, character.id, character.name, self())
      on_exit(fn -> BezgelorWorld.WorldManager.unregister_session(owner.id, self()) end)

      {view, _} = open(conn, owner)
      view |> form("#item-form", %{"account_item_id" => "85", "kind" => "inventory"}) |> render_submit()
      assert_receive {:"$gen_cast", {:send_packet, :server_account_item_add, _}}, 1_000
    end

    @tag permissions: ["users.view", "economy.grant_currency"]
    test "without economy.grant_items there is no form", %{conn: conn} do
      owner = owner()
      {view, _} = open(conn, owner)
      refute has_element?(view, "#item-form")
    end
  end

  describe "the player's own page" do
    test "the Account tab shows currencies, entitlements and items without any controls", %{conn: conn, admin: admin} do
      {:ok, _} = AccountCurrencies.add(admin.id, 6, 40, "test")
      {:ok, _} = AccountItems.add(admin.id, 85)
      character = character(admin)

      {:ok, view, _html} = live(conn, ~p"/characters/#{character.id}")
      html = view |> element(".tab", "Account") |> render_click()

      assert html =~ "Account currencies"
      assert has_element?(view, "#currency-balance-6", "40")
      assert has_element?(view, "#account-items", "AccountItem 85")
      refute has_element?(view, "#currency-6 form")
      refute has_element?(view, "#item-form")
      refute html =~ "Read only"
    end

    test "the Account tab lists the player's store purchases", %{conn: conn, admin: admin} do
      character = character(admin)
      offer = Enum.find(BezgelorWorld.Storefront.Catalog.offers(), &(&1.kind == :mount and &1.premium_price == 18))
      {:ok, _, _} = BezgelorWorld.Account.Currencies.grant(admin.id, 11, 50, "gm")

      {_, _} =
        BezgelorWorld.Storefront.purchase(%{account_id: admin.id, character_id: character.id}, %{
          offer_id: offer.id,
          currency_id: 11,
          price: 18.0,
          category_id: offer.category_id,
          quantity: 1,
          character_id: 0,
          friend_id: 0,
          gift_name: ""
        })

      {:ok, view, _html} = live(conn, ~p"/characters/#{character.id}")
      view |> element(".tab", "Account") |> render_click()

      assert has_element?(view, "#store-purchases", offer.name)
      refute has_element?(view, "#store-purchases", admin.email)
    end
  end
end
