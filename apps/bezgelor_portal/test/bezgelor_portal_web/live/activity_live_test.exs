defmodule BezgelorPortalWeb.ActivityLiveTest do
  @moduledoc "A player's own event stream data (F12): dashboard, timeline, export, privacy, authorisation."
  use BezgelorPortalWeb.AdminLiveCase, async: false
  @moduletag no_client_data: :database

  alias Bezgelor.Events.{Event, Taxonomy}
  alias Bezgelor.Events.Sink.Postgres

  defp write(name, attrs) do
    :ok = Postgres.write_events([Event.to_row(Taxonomy.fetch(name), attrs, System.os_time(:microsecond))])
  end

  defp name(prefix), do: prefix <> (System.unique_integer([:positive]) |> Integer.to_string() |> String.to_charlist() |> Enum.map(&(&1 + 49)) |> to_string())

  setup %{admin: me} do
    {:ok, other} = BezgelorDb.Accounts.create_account("other#{System.unique_integer([:positive])}@test.local", "password")
    mine = BezgelorDb.DataCase.create_character!(me.id, %{name: name("Mine")})
    theirs = BezgelorDb.DataCase.create_character!(other.id, %{name: name("Theirs")})

    write(:quest_completed, %{character_id: mine.id, quest_id: 3480})
    write(:combat_kill, %{character_id: theirs.id, creature_id: 77, participant_character_ids: [mine.id]})
    write(:session_login, %{account_id: me.id, ip: "10.9.8.7", server: :auth})
    write(:currency_changed, %{character_id: mine.id, currency_id: 1, amount: 40, source: :loot})
    write(:quest_completed, %{character_id: theirs.id, quest_id: 9999})
    write(:social_mute, %{character_id: mine.id, by_account_id: 1})
    write(:alert_raised, %{account_id: me.id, character_id: nil, rule: :abuse_login_account})

    {:ok, mine: mine, theirs: theirs}
  end

  test "shows the player's own and participated events, nothing of others, no staff-only types", %{conn: conn, mine: mine, theirs: theirs} do
    {:ok, view, html} = live(conn, ~p"/activity")
    assert html =~ "My Activity"
    rows = view |> element("#activity-rows") |> render()
    assert rows =~ "quest.completed"
    assert rows =~ "combat.kill"
    # The kill's killer appears by character name only.
    assert rows =~ theirs.name
    assert rows =~ "session.login"
    refute rows =~ "9999"
    refute rows =~ "social.mute"
    refute rows =~ "alert.raised"
    refute rows =~ "10.9.8.7"
    assert has_element?(view, "#credits-in", "loot")
    assert has_element?(view, "#activity-counts", "Quests completed")

    view |> form("#activity-filter", %{"character" => mine.id, "days" => "90"}) |> render_change()
    assert_patch(view, ~p"/activity?#{%{character: mine.id, days: "90"}}")
  end

  test "exports everything about the player as JSON and CSV, and nothing else", %{conn: conn, mine: mine, theirs: theirs} do
    json = conn |> get(~p"/activity/export/json") |> json_response(200)
    types = json["events"] |> Enum.map(& &1["type"]) |> Enum.sort()
    assert types == Enum.sort(~w(quest.completed combat.kill session.login currency.changed))
    assert mine.name in json["account_characters"]
    refute Jason.encode!(json) =~ "10.9.8.7"
    refute Enum.any?(json["events"], &(&1["subject_id"] == 9999))

    csv = conn |> get(~p"/activity/export/csv") |> response(200)
    assert length(String.split(String.trim(csv), "\r\n")) == 5
    assert csv =~ theirs.name
    refute csv =~ "9999"
  end

  test "needs a login" do
    conn = Phoenix.ConnTest.build_conn()
    assert {:error, {:redirect, %{to: "/login"}}} = live(conn, ~p"/activity")
    assert redirected_to(get(conn, ~p"/activity/export/json")) == "/login"
  end
end
