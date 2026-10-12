defmodule BezgelorPortalWeb.Admin.StoreLiveTest do
  @moduledoc """
  The store page: the catalog (search, change a price, switch an offer off, reset it), the
  purchase log and the reward lookup; the permissions (view, manage), the audit log, and the
  purchase history on the account page.
  """
  use BezgelorPortalWeb.AdminLiveCase, async: false

  alias BezgelorDb.{Accounts, Authorization, Storefront}
  alias BezgelorWorld.Account.Currencies
  alias BezgelorWorld.Storefront, as: Shop
  alias BezgelorWorld.Storefront.Catalog

  @moduletag permissions: ["users.view", "store.view", "store.manage"]

  defp offer, do: Enum.find(Catalog.offers(), &(&1.kind == :mount and &1.premium_price == 18))

  defp buyer do
    {:ok, buyer} = Accounts.create_account("buyer#{System.unique_integer([:positive])}@test.local", "password")
    buyer
  end

  defp purchase(buyer, offer) do
    {:ok, _, _} = Currencies.grant(buyer.id, 11, 100, "gm")

    {_, _} =
      Shop.purchase(%{account_id: buyer.id, character_id: nil}, %{
        offer_id: offer.id,
        currency_id: 11,
        price: offer.premium_price / 1,
        category_id: offer.category_id,
        quantity: 1,
        character_id: 0,
        friend_id: 0,
        gift_name: ""
      })
  end

  test "the catalog lists the designed offers and the mode", %{conn: conn} do
    {:ok, view, html} = live(conn, ~p"/admin/store")

    assert html =~ "Store"
    assert has_element?(view, "#store-mode", "paid")
    assert has_element?(view, "#offer-rows")
    assert render(view) =~ " offers"
    assert has_element?(view, "#offer-#{offer().id}") or has_element?(view, "#next-page")
  end

  test "search finds an offer by name and by id", %{conn: conn} do
    offer = offer()
    {:ok, view, _} = live(conn, ~p"/admin/store")

    view |> form("#catalog-filter", %{"filters" => %{"query" => offer.name}}) |> render_change()
    assert has_element?(view, "#offer-#{offer.id}")

    view |> form("#catalog-filter", %{"filters" => %{"query" => "#{offer.id}"}}) |> render_change()
    assert has_element?(view, "#offer-#{offer.id}")
  end

  test "an admin can change a price, switch an offer off and reset it; each change is audited", %{conn: conn, admin: admin} do
    offer = offer()
    {:ok, view, _} = live(conn, ~p"/admin/store")
    view |> form("#catalog-filter", %{"filters" => %{"query" => "#{offer.id}"}}) |> render_change()

    view
    |> form("#offer-form-#{offer.id}", %{"offer_id" => "#{offer.id}", "premium_price" => "7", "alternative_price" => "700", "active" => "on"})
    |> render_submit()

    assert %{premium_price: 7, alternative_price: 700, active: true} = Storefront.setting(offer.id)
    assert Shop.offer(offer.id).premium_price == 7
    assert has_element?(view, "#offer-#{offer.id} .badge", "changed")

    # an unchecked box submits no "active": the offer goes off sale
    view
    |> form("#offer-form-#{offer.id}", %{"offer_id" => "#{offer.id}", "premium_price" => "7", "alternative_price" => "700"})
    |> render_submit(%{"active" => "off"})
    assert %{active: false} = Storefront.setting(offer.id)
    refute Shop.offer(offer.id).active

    view |> element("#offer-#{offer.id} button", "Reset") |> render_click()
    assert Storefront.setting(offer.id) == nil
    assert Shop.offer(offer.id).premium_price == offer.premium_price

    actions = Authorization.list_audit_log(admin_id: admin.id) |> Enum.map(& &1.action) |> Enum.sort()
    assert actions == ["store.offer_reset", "store.offer_update", "store.offer_update"]
  end

  test "a bad price is refused and changes nothing", %{conn: conn} do
    offer = offer()
    {:ok, view, _} = live(conn, ~p"/admin/store")
    view |> form("#catalog-filter", %{"filters" => %{"query" => "#{offer.id}"}}) |> render_change()

    html =
      view
      |> form("#offer-form-#{offer.id}", %{"offer_id" => "#{offer.id}", "premium_price" => "cheap", "alternative_price" => "", "active" => "on"})
      |> render_submit()

    assert html =~ "Not a valid premium_price"
    assert Storefront.setting(offer.id) == nil
  end

  test "the purchase log shows what was bought, by whom and what it cost", %{conn: conn} do
    offer = offer()
    buyer = buyer()
    purchase(buyer, offer)

    {:ok, view, _} = live(conn, ~p"/admin/store?tab=purchases")

    assert has_element?(view, "#purchase-rows", offer.name)
    assert has_element?(view, "#purchase-rows", buyer.email)
    assert has_element?(view, "#store-totals", "paid")

    view |> form("#purchase-filter", %{"pf" => %{"mode" => "free"}}) |> render_change()
    refute has_element?(view, "#purchase-rows", offer.name)
  end

  test "the reward lookup shows Cosmic Reward Points and the daily login", %{conn: conn} do
    buyer = buyer()
    {:ok, _, _} = Currencies.grant(buyer.id, 8, 4_500, "gm")
    BezgelorWorld.Rewards.DailyLogin.world_entry(buyer.id)

    {:ok, view, _} = live(conn, ~p"/admin/store?tab=rewards")
    view |> form("#reward-lookup", %{"account" => buyer.email}) |> render_submit()

    assert has_element?(view, "#cosmic-points", "4500")
    assert has_element?(view, "#account-rewards", "track 10")
    assert has_element?(view, "#daily-login", "day 1")
  end

  test "the account page lists the account's store purchases", %{conn: conn} do
    offer = offer()
    buyer = buyer()
    purchase(buyer, offer)

    {:ok, view, _} = live(conn, ~p"/admin/users/#{buyer.id}")
    assert has_element?(view, "#store-purchases", offer.name)
  end

  describe "without store.manage" do
    @describetag permissions: ["users.view", "store.view"]

    test "the page is read only", %{conn: conn} do
      offer = offer()
      {:ok, view, _} = live(conn, ~p"/admin/store")
      view |> form("#catalog-filter", %{"filters" => %{"query" => "#{offer.id}"}}) |> render_change()

      refute has_element?(view, "#offer-#{offer.id} button", "Save")

      html = render_click(view, "reset_offer", %{"id" => "#{offer.id}"})
      assert html =~ "store.manage"
    end
  end

  describe "without store.view" do
    @describetag permissions: ["users.view"]

    test "the page is not for you", %{conn: conn} do
      assert {:error, {:redirect, _}} = live(conn, ~p"/admin/store")
    end
  end
end
