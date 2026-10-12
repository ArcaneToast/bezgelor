defmodule BezgelorPortalWeb.Admin.TradesLiveTest do
  @moduledoc "The trade log (`/admin/trades`, `trades.view`): events of the stream and trades in progress."
  use BezgelorPortalWeb.AdminLiveCase, async: false

  @moduletag permissions: ["trades.view"]

  alias Bezgelor.Events.{Event, Taxonomy}
  alias Bezgelor.Events.Sink.Postgres
  alias BezgelorDb.{Accounts, Characters, Realms}
  alias BezgelorWorld.Trade.Server

  defp write(name, attrs) do
    :ok = Postgres.write_events([Event.to_row(Taxonomy.fetch(name), attrs, System.os_time(:microsecond))])
  end

  defp character(prefix) do
    {:ok, account} = Accounts.create_account("#{prefix}#{System.unique_integer([:positive])}@test.local", "password")

    realm =
      List.first(Realms.list_realms()) ||
        elem(Realms.create_realm(%{name: "Trade", address: "127.0.0.1", port: 24000, type: :pve}), 1)

    suffix =
      System.unique_integer([:positive]) |> Integer.to_string() |> String.to_charlist() |> Enum.map(&(&1 + 49)) |> to_string()

    {:ok, c} =
      Characters.create_character(account.id, %{
        realm_id: realm.id,
        name: prefix <> suffix,
        sex: 0,
        race: 1,
        class: 1,
        faction_id: 167,
        world_id: 426,
        world_zone_id: 647
      })

    c
  end

  setup do
    {:ok, a: character("Alma"), b: character("Boran")}
  end

  test "needs trades.view", %{conn: conn} do
    conn = Phoenix.ConnTest.init_test_session(conn, %{current_account_id: admin_account(["server.view_logs"]).id})
    assert {:error, {:redirect, %{to: "/admin"}}} = live(conn, ~p"/admin/trades")
  end

  test "lists completed, cancelled and refused trades with names and what moved", %{conn: conn, a: a, b: b} do
    {:ok, item} = {:ok, BezgelorData.Store.list(:items) |> Enum.find(&(&1.max_stack_count > 1))}

    write(:trade_completed, %{
      character_id: a.id,
      participant_character_ids: [b.id],
      target_character_id: b.id,
      trade_id: 1001,
      items_out: [[item.id, 3]],
      items_in: [],
      credits_out: 0,
      credits_in: 250,
      duration_s: 41,
      amount: 250
    })

    write(:trade_cancelled, %{
      character_id: a.id,
      participant_character_ids: [b.id],
      target_character_id: b.id,
      trade_id: 1002,
      reason: :range,
      phase: :open
    })

    write(:trade_refused, %{
      character_id: a.id,
      participant_character_ids: [b.id],
      target_character_id: b.id,
      trade_id: 1003,
      reason: :inventory_full,
      blame_character_id: b.id,
      phase: :open
    })

    {:ok, view, html} = live(conn, ~p"/admin/trades")
    assert html =~ "Trades"
    rows = view |> element("#trade-rows") |> render()
    assert rows =~ a.name
    assert rows =~ b.name
    assert rows =~ "Completed"
    assert rows =~ "gave 3 x"
    assert rows =~ "got 250 credits"
    assert rows =~ "41 s open"
    assert rows =~ "range in phase open"
    assert rows =~ "inventory_full (#{b.name})"
    assert has_element?(view, "#no-active")
  end

  test "filters by character, outcome and trade id", %{conn: conn, a: a, b: b} do
    c = character("Cyra")
    write(:trade_completed, %{character_id: a.id, participant_character_ids: [b.id], trade_id: 2001, credits_out: 5, credits_in: 0, items_out: [], items_in: [], duration_s: 1})
    write(:trade_cancelled, %{character_id: c.id, participant_character_ids: [b.id], trade_id: 2002, reason: :death, phase: :open})

    {:ok, view, _} = live(conn, ~p"/admin/trades?#{%{character: c.name}}")
    rows = view |> element("#trade-rows") |> render()
    assert rows =~ "death in phase open"
    refute rows =~ "gave 5 credits"

    {:ok, view, _} = live(conn, ~p"/admin/trades?#{%{outcome: "completed"}}")
    rows = view |> element("#trade-rows") |> render()
    assert rows =~ "gave 5 credits"
    refute rows =~ "death in phase"

    {:ok, view, _} = live(conn, ~p"/admin/trades?#{%{trade: "2002"}}")
    rows = view |> element("#trade-rows") |> render()
    assert rows =~ "death in phase open"
    refute rows =~ "gave 5 credits"

    # B was in both: participant matches
    {:ok, view, _} = live(conn, ~p"/admin/trades?#{%{character: b.id}}")
    rows = view |> element("#trade-rows") |> render()
    assert rows =~ "gave 5 credits" and rows =~ "death in phase open"

    view |> form("#trade-filter", %{"character" => "", "outcome" => "cancelled", "trade" => ""}) |> render_submit()
    assert_patch(view, ~p"/admin/trades?#{%{outcome: "cancelled"}}")
  end

  test "bad filters explain themselves", %{conn: conn} do
    {:ok, view, _} = live(conn, ~p"/admin/trades?#{%{character: "NoSuchName"}}")
    assert has_element?(view, "#trade-notice", "No character named NoSuchName")
    {:ok, view, _} = live(conn, ~p"/admin/trades?#{%{trade: "abc"}}")
    assert has_element?(view, "#trade-notice", "Not a number")
    {:ok, view, _} = live(conn, ~p"/admin/trades?#{%{outcome: "weird"}}")
    assert has_element?(view, "#trade-notice", "Not an outcome")
  end

  test "pages the log", %{conn: conn, a: a, b: b} do
    for n <- 1..55 do
      write(:trade_cancelled, %{character_id: a.id, participant_character_ids: [b.id], trade_id: 3000 + n, reason: :cancelled, phase: :open})
    end

    {:ok, view, _} = live(conn, ~p"/admin/trades")
    assert has_element?(view, "#older")
    view |> element("#older") |> render_click()
    assert has_element?(view, "#newest")
  end

  test "shows the trades in progress", %{conn: conn, a: a, b: b} do
    {:ok, a_conn} = Agent.start_link(fn -> nil end)
    {:ok, b_conn} = Agent.start_link(fn -> nil end)
    test = self()

    probes = %{
      11 => %{character_id: a.id, name: a.name, faction: 167, level: 3, position: {0.0, 0.0, 0.0}, alive?: true, in_combat?: false, connection: a_conn},
      22 => %{character_id: b.id, name: b.name, faction: 167, level: 3, position: {1.0, 0.0, 0.0}, alive?: true, in_combat?: false, connection: b_conn}
    }

    {:ok, pid} =
      Server.start_link(%{
        trade_id: 4004,
        initiator: %{character_id: a.id, guid: 11, name: a.name, connection: a_conn},
        target_guid: 22,
        world: {1, 1},
        probe: fn guids -> Map.take(probes, guids) end,
        deliver: fn _, p -> send(test, {:packet, p}) end
      })

    assert_receive {:packet, %{inviter_unit_id: 11}}, 2_000
    Server.request(b.id, :accept_invite)
    assert_receive {:packet, %{result: :player_accepted_invite}}, 2_000
    Server.request(a.id, {:set_money, 0})

    {:ok, view, _} = live(conn, ~p"/admin/trades")
    assert has_element?(view, "#active-4004")
    assert render(view) =~ a.name
    refute has_element?(view, "#no-active")

    Server.request(a.id, :cancel)
    ref = Process.monitor(pid)
    assert_receive {:DOWN, ^ref, _, _, _}, 2_000
  end
end
