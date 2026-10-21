defmodule BezgelorPortalWeb.Admin.EventsLiveTest do
  use BezgelorPortalWeb.AdminLiveCase, async: false

  @moduletag permissions: ["server.view_logs", "events.manage", "characters.view"]

  import Ecto.Query

  alias BezgelorDb.{Characters, Realms, Repo}
  alias BezgelorDb.Schema.AdminAuditLog
  alias BezgelorWorld.PublicEvent.Definitions
  alias BezgelorWorld.Zone.{Instance, InstanceSupervisor}

  @world_id 59_996

  setup do
    defs =
      Definitions.parse(%{
        "events" => [
          %{"id" => 154, "start" => %{"kind" => "script"}, "anchor" => [0.0, 0.0, 0.0], "radius" => 40}
        ]
      })
      |> Map.values()

    {:ok, _pid} =
      InstanceSupervisor.start_instance(@world_id, 1, %{id: @world_id, name: "Events Portal Zone", public_events: defs})

    on_exit(fn -> InstanceSupervisor.stop_instance(@world_id, 1) end)
    _ = Instance.info({@world_id, 1})
    :ok
  end

  defp audit(action), do: Repo.all(from(l in AdminAuditLog, where: l.action == ^action))

  defp character(account_id) do
    realm =
      List.first(Realms.list_realms()) ||
        elem(Realms.create_realm(%{name: "Test", address: "127.0.0.1", port: 24000, type: :pve}), 1)

    suffix = System.unique_integer([:positive]) |> Integer.to_string() |> String.to_charlist() |> Enum.map(&(&1 + 49)) |> to_string()

    {:ok, c} =
      Characters.create_character(account_id, %{
        name: "Eventer" <> suffix,
        sex: 0,
        race: 1,
        class: 1,
        level: 9,
        realm_id: realm.id,
        faction_id: 166,
        world_id: 1,
        world_zone_id: 100
      })

    c
  end

  test "lists a zone's defined events; start, advance and end are audited", %{conn: conn} do
    {:ok, view, html} = live(conn, ~p"/admin/events")
    assert html =~ "Public Events"
    assert html =~ "World #{@world_id} / instance 1"
    assert html =~ "Dominion Ultrabot"

    html = view |> element("#start-#{@world_id}-154") |> render_click()
    assert html =~ "public_events.start: done"
    assert html =~ "started by portal"
    assert [_] = audit("public_events.start")

    view |> element("#advance-#{@world_id}-154-371") |> render_click()
    assert [_] = audit("public_events.advance")
    # The kill objective completes the event: it is finished now.
    assert %{154 => %{status: :success}} = Instance.scripts({@world_id, 1}, :public_events)

    view |> element("#start-#{@world_id}-154") |> render_click()
    html = view |> element("#stop-#{@world_id}-154-reset") |> render_click()
    assert html =~ "public_events.stop: done"
    assert [_] = audit("public_events.stop")
  end

  test "history, per-event totals and challenge totals from the database", %{conn: conn, admin: admin} do
    c = character(admin.id)
    now = DateTime.utc_now()

    {:ok, _} =
      BezgelorDb.PublicEvents.record_run(
        %{event_id: 252, world_id: 990, result: "success", started_by: "proximity", started_at: now, finished_at: now, duration_ms: 95_000, participants: 1},
        [%{character_id: c.id, result: "success", tier: 3, contribution: 110, stats: %{"kills" => 1}}]
      )

    {:ok, _} = BezgelorDb.Challenges.upsert(c.id, 77, %{unlocked_at: now, completion_count: 2, best_tier: 3})

    {:ok, _view, html} = live(conn, ~p"/admin/events")
    assert html =~ "Firestorm" and html =~ "95 s"
    assert html =~ "Grinding Up Gronyx"
  end

  test "clear a challenge cooldown (offline character), audited", %{conn: conn, admin: admin} do
    c = character(admin.id)
    later = DateTime.add(DateTime.utc_now(), 3600, :second)
    {:ok, _} = BezgelorDb.Challenges.upsert(c.id, 77, %{unlocked_at: DateTime.utc_now(), cooldown_until: later})

    {:ok, view, _html} = live(conn, ~p"/admin/events")
    html = view |> form("#clear-cooldown", %{"character_id" => c.id, "challenge_id" => 77}) |> render_submit()
    assert html =~ "challenges.clear_cooldown: done"
    assert BezgelorDb.Challenges.load(c.id)[77].cooldown_until == nil
    assert [_] = audit("challenges.clear_cooldown")
  end

  @tag permissions: ["server.view_logs"]
  test "without events.manage: no actions", %{conn: conn} do
    {:ok, _view, html} = live(conn, ~p"/admin/events")
    refute html =~ "start-#{@world_id}-154"
  end

  test "the player's character page shows medals, events and challenges", %{conn: conn, admin: admin} do
    c = character(admin.id)
    now = DateTime.utc_now()

    {:ok, _} =
      BezgelorDb.PublicEvents.record_run(
        %{event_id: 154, world_id: 426, result: "success", started_at: now, finished_at: now},
        [%{character_id: c.id, result: "success", tier: 2, contribution: 60}]
      )

    {:ok, _} = BezgelorDb.Challenges.upsert(c.id, 77, %{unlocked_at: now, completion_count: 1, best_tier: 1})

    {:ok, view, _html} = live(conn, ~p"/characters/#{c.id}")
    html = view |> element("button", "Events & Challenges") |> render_click()
    assert html =~ "Dominion Ultrabot"
    assert html =~ "Silver"
    assert html =~ "Grinding Up Gronyx"
    assert html =~ "Bronze"

    {:ok, view, _html} = live(conn, ~p"/admin/characters/#{c.id}")
    html = view |> element("button", "Events & Challenges") |> render_click()
    assert html =~ "Dominion Ultrabot"
  end
end
