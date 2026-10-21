defmodule BezgelorPortalWeb.Admin.MarketplaceLiveTest do
  @moduledoc """
  The marketplace admin page: what is open, the volume and price charts from the
  event stream, the switches, and the audited GM cancels with their refunds.
  """
  use BezgelorPortalWeb.AdminLiveCase, async: false
  @moduletag no_client_data: :database

  import Ecto.Query

  alias Bezgelor.Events.{Event, Taxonomy}
  alias Bezgelor.Events.Sink.Postgres
  alias BezgelorDb.Repo
  alias BezgelorDb.Marketplace, as: Db
  alias BezgelorDb.MarketLedger
  alias BezgelorDb.Schema.AdminAuditLog

  @all ["market.view", "market.manage"]
  @item 15_891

  setup do
    on_exit(fn -> Application.delete_env(:bezgelor_world, :marketplace_disabled) end)
    :ok
  end

  defp audit(action), do: Repo.all(from(l in AdminAuditLog, where: l.action == ^action))

  defp trade_event(attrs) do
    row =
      Event.to_row(
        Taxonomy.fetch(:market_trade),
        Map.merge(%{character_id: 1, item_id: @item, quantity: 10, unit_price: 100, amount: 1_000, fee: 120}, attrs),
        System.os_time(:microsecond)
      )

    :ok = Postgres.write_events([row])
  end

  defp sell(player, qty, price) do
    {:ok, r} =
      Db.place_order(%{character_id: player.id, item_id: @item, side: :sell, quantity: qty, unit_price: price}, escrow: fn -> :ok end)

    r.order
  end

  defp list(seller, min_bid) do
    {:ok, r} =
      Db.post_auction(
        %{seller_id: seller.id, item: %{item_id: 13_176, quantity: 1, max_stack: 1}, min_bid: min_bid, buyout: 0, fee: 0},
        escrow: fn -> :ok end
      )

    r.auction
  end

  describe "the page" do
    @tag permissions: ["characters.view"]
    test "needs market.view", %{conn: conn} do
      assert {:error, {:redirect, %{to: "/admin", flash: %{"error" => message}}}} =
               live(conn, ~p"/admin/marketplace")

      assert message =~ "market.view"
    end

    @tag permissions: @all
    test "overview: what is held, the busiest commodities, the fees", %{conn: conn} do
      seller = MarketLedger.player()
      buyer = MarketLedger.player(50_000)
      sell(seller, 5, 1_000)
      {:ok, _} = Db.place_order(%{character_id: buyer.id, item_id: @item, side: :buy, quantity: 10, unit_price: 100})
      trade_event(%{})
      trade_event(%{quantity: 5, amount: 500})
      Postgres.write_events([Event.to_row(Taxonomy.fetch(:market_fee), %{character_id: 1, item_id: @item, kind: :commodity_cut, amount: 120}, System.os_time(:microsecond))])

      {:ok, view, html} = live(conn, ~p"/admin/marketplace")
      assert html =~ "Marketplace"
      assert has_element?(view, "#stat-orders", "2")
      assert has_element?(view, "#stat-escrow", "1000")
      assert has_element?(view, "#top-items", "15891")
      assert has_element?(view, "#fees", "commodity_cut")
      assert has_element?(view, "#switch-commodities", "on")
    end

    @tag permissions: @all
    test "orders: listed, filtered by item", %{conn: conn} do
      seller = MarketLedger.player()
      order = sell(seller, 5, 1_000)

      {:ok, view, _} = live(conn, ~p"/admin/marketplace?tab=orders")
      assert has_element?(view, "#order-#{order.id}", "sell")
      assert has_element?(view, "#order-#{order.id}", seller.name)

      {:ok, view, _} = live(conn, ~p"/admin/marketplace?#{%{tab: "orders", item: "1"}}")
      refute has_element?(view, "#order-#{order.id}")
    end

    @tag permissions: @all
    test "cancelling an order refunds its owner by mail and is audited", %{conn: conn, admin: admin} do
      seller = MarketLedger.player()
      order = sell(seller, 5, 1_000)

      {:ok, view, _} = live(conn, ~p"/admin/marketplace?tab=orders")
      html = view |> element("#order-#{order.id} button", "Cancel") |> render_click()

      assert html =~ "cancelled"
      refute has_element?(view, "#order-#{order.id}")
      assert %{items: 5} = MarketLedger.mailbox(seller.id)
      assert Db.get_order(order.id).status == :cancelled

      assert [entry] = audit("market.cancel_order")
      assert entry.admin_account_id == admin.id
      assert entry.target_id == order.id
      assert entry.details["refund_items"] == 5
    end

    @tag permissions: @all
    test "cancelling an auction returns the item and the leading bid", %{conn: conn} do
      seller = MarketLedger.player()
      bidder = MarketLedger.player(10_000)
      auction = list(seller, 500)
      {:ok, _} = Db.bid(auction.id, bidder.id, 700)

      {:ok, view, html} = live(conn, ~p"/admin/marketplace?tab=auctions")
      assert html =~ bidder.name
      view |> element("#auction-#{auction.id} button", "Cancel") |> render_click()

      assert %{items: 1} = MarketLedger.mailbox(seller.id)
      assert %{credits: 700} = MarketLedger.mailbox(bidder.id)
      assert Db.get_auction(auction.id).status == :cancelled
      assert [_] = audit("market.cancel_auction")
    end

    @tag permissions: ["market.view"]
    test "viewing without market.manage shows no cancel buttons and refuses the event", %{conn: conn} do
      seller = MarketLedger.player()
      order = sell(seller, 5, 1_000)

      {:ok, view, _} = live(conn, ~p"/admin/marketplace?tab=orders")
      assert has_element?(view, "#order-#{order.id}")
      refute has_element?(view, "#order-#{order.id} button")

      html = render_hook(view, "cancel_order", %{"id" => Integer.to_string(order.id)})
      assert html =~ "market.manage"
      assert Db.get_order(order.id).status == :open
      assert audit("market.cancel_order") == []
    end

    @tag permissions: @all
    test "charts: volume and price from the event stream", %{conn: conn} do
      trade_event(%{quantity: 10, unit_price: 100, amount: 1_000})
      trade_event(%{quantity: 10, unit_price: 200, amount: 2_000})

      {:ok, view, _} = live(conn, ~p"/admin/marketplace?tab=charts")
      assert has_element?(view, "#price-chart")
      assert has_element?(view, "#units-chart")
      assert has_element?(view, "#volume-chart")
      html = render(view)
      # one hour bucket: 20 units for 3000 credits, an average of 150
      assert html =~ "150"
      assert html =~ "3000"

      {:ok, view, _} = live(conn, ~p"/admin/marketplace?#{%{tab: "charts", item: "999"}}")
      assert render(view) =~ "No data in this range yet"
    end

    @tag permissions: @all
    test "the player's own page has a read-only Marketplace tab", %{conn: conn, admin: admin} do
      mine = BezgelorDb.DataCase.create_character!(admin.id)
      {:ok, _} = BezgelorDb.Inventory.modify_currency(mine.id, :gold, 10_000)
      other = MarketLedger.player()
      {:ok, _} = Db.place_order(%{character_id: mine.id, item_id: @item, side: :buy, quantity: 3, unit_price: 100})
      {:ok, _} = Db.place_order(%{character_id: other.id, item_id: @item, side: :sell, quantity: 1, unit_price: 100}, escrow: fn -> :ok end)
      auction = list(other, 500)
      {:ok, _} = Db.bid(auction.id, mine.id, 600)

      {:ok, view, _html} = live(conn, ~p"/characters/#{mine.id}")
      html = view |> element("button[phx-value-tab='market']") |> render_click()

      assert has_element?(view, "#market-orders")
      assert has_element?(view, "#market-auctions", "leading bidder")
      assert has_element?(view, "#market-trades", "bought")
      assert html =~ "read-only"
      refute html =~ "phx-click=\"cancel"
    end

    @tag permissions: @all
    test "the switches turn an exchange off and on, audited", %{conn: conn} do
      {:ok, view, _} = live(conn, ~p"/admin/marketplace")
      view |> element("#switch-auctions button") |> render_click()
      assert BezgelorWorld.Marketplace.disabled() == [:auctions]
      assert has_element?(view, "#switch-auctions", "off")

      view |> element("#switch-auctions button") |> render_click()
      assert BezgelorWorld.Marketplace.disabled() == []
      assert length(audit("market.switch")) == 2
    end
  end
end
