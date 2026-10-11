defmodule Bezgelor.Events.PostgresTest do
  use BezgelorDb.DataCase, async: false

  alias BezgelorDb.Repo
  alias Bezgelor.Events.{Debug, Event, Partitions, Retention, Rollups, Settings, Taxonomy}
  alias Bezgelor.Events.Schema.{DebugEvent, GameEvent, Rollup}
  alias Bezgelor.Events.Sink.Postgres

  import Ecto.Query

  defp row(name, attrs, at \\ DateTime.utc_now()) do
    Event.to_row(Taxonomy.fetch(name), attrs, DateTime.to_unix(at, :microsecond))
  end

  test "writes tier-1 rows with every column" do
    rows = [
      row(:session_login, %{account_id: 7, ip: "10.0.0.1", server: :auth}),
      row(:combat_kill, %{character_id: 1, creature_id: 500, participant_character_ids: [2, 3], level: 4})
    ]

    assert :ok = Postgres.write_events(rows)

    [login] = Repo.all(from(e in GameEvent, where: e.type == "session.login" and e.account_id == 7))
    assert %Postgrex.INET{address: {10, 0, 0, 1}} = login.ip
    assert login.ip_hash == hd(rows).ip_hash
    assert login.data == %{"server" => "auth"}
    assert is_integer(login.id)

    [kill] = Repo.all(from(e in GameEvent, where: e.type == "combat.kill" and e.character_id == 1))
    assert kill.participant_character_ids == [2, 3]
    assert kill.subject_type == "creature" and kill.subject_id == 500

    # The participant query of the player view.
    assert [_] = Repo.all(from(e in GameEvent, where: e.type == "combat.kill" and fragment("? = ANY(?)", 3, e.participant_character_ids)))
  end

  test "rollups upsert: counts and sums add, min and max are kept" do
    k = {div(System.os_time(:second), 60) * 60, "world.online", :global, "", "players"}
    assert :ok = Postgres.write_rollups(Rollups.rows([{k, 2, 6.0, 2.0, 4.0}]))
    assert :ok = Postgres.write_rollups(Rollups.rows([{k, 1, 9.0, 9.0, 9.0}]))

    assert [%{count: 3, sum: 15.0, min: 2.0, max: 9.0}] =
             Repo.all(from(r in Rollup, where: r.type == "world.online" and r.field == "players"))

    c = {elem(k, 0), "combat.cast", :character, "5", "count"}
    :ok = Postgres.write_rollups(Rollups.rows([{c, 2, 0}]))
    :ok = Postgres.write_rollups(Rollups.rows([{c, 3, 0}]))
    assert [%{count: 5, min: nil}] = Repo.all(from(r in Rollup, where: r.type == "combat.cast"))
  end

  test "writes debug rows" do
    r = Event.to_debug_row(Taxonomy.fetch(:debug_position), %{character_id: 9, x: 1.5}, System.os_time(:microsecond))
    assert :ok = Postgres.write_debug([r])
    assert [%{character_id: 9, data: %{"x" => 1.5}}] = Repo.all(DebugEvent)
  end

  describe "partitions" do
    test "creates this month and the months ahead, once" do
      created = Partitions.ensure(:game_events, 2, ~D[2031-05-17])
      assert created == ~w(game_events_p2031_05 game_events_p2031_06 game_events_p2031_07)
      assert Partitions.ensure(:game_events, 2, ~D[2031-05-17]) == []
      assert "game_events_p2031_06" in Partitions.list(:game_events)

      # A row of that month lands in its partition.
      :ok = Postgres.write_events([row(:server_started, %{server: :world}, ~U[2031-06-02 10:00:00Z])])

      %{rows: [[part]]} =
        Repo.query!("SELECT tableoid::regclass::text FROM game_events WHERE occurred_at = '2031-06-02 10:00:00+00'")

      assert part == "game_events_p2031_06"
    end

    test "moves strays from the default partition when the month is created" do
      :ok = Postgres.write_events([row(:server_started, %{server: :world}, ~U[2033-02-10 00:00:00Z])])

      %{rows: [[part]]} =
        Repo.query!("SELECT tableoid::regclass::text FROM game_events WHERE occurred_at = '2033-02-10 00:00:00+00'")

      assert part == "game_events_default"

      assert ["game_events_p2033_02"] = Partitions.ensure(:game_events, 0, ~D[2033-02-01])

      %{rows: [[part]]} =
        Repo.query!("SELECT tableoid::regclass::text FROM game_events WHERE occurred_at = '2033-02-10 00:00:00+00'")

      assert part == "game_events_p2033_02"
      # Indexes of the parent exist on the attached partition.
      %{rows: [[n]]} = Repo.query!("SELECT count(*) FROM pg_indexes WHERE tablename = 'game_events_p2033_02'")
      assert n >= 6
    end

    test "rollups are partitioned too" do
      assert ["event_rollups_p2032_01"] = Partitions.ensure(:event_rollups, 0, ~D[2032-01-09])
    end
  end

  describe "retention" do
    test "debug rows older than the retention are deleted" do
      old = System.os_time(:microsecond) - 15 * 86_400_000_000
      new = System.os_time(:microsecond)
      e = Taxonomy.fetch(:debug_position)
      :ok = Postgres.write_debug([Event.to_debug_row(e, %{character_id: 1}, old), Event.to_debug_row(e, %{character_id: 2}, new)])

      assert Retention.purge_debug(14, 1) == 1
      assert [%{character_id: 2}] = Repo.all(DebugEvent)
    end

    test "raw IPs older than 30 days are cleared; the hash stays" do
      old = DateTime.add(DateTime.utc_now(), -31 * 86_400, :second)
      :ok = Postgres.write_events([row(:session_login, %{account_id: 70, ip: "10.9.9.9"}, old), row(:session_login, %{account_id: 71, ip: "10.9.9.8"})])

      assert Retention.scrub_ips(30) == 1
      [a] = Repo.all(from(e in GameEvent, where: e.account_id == 70))
      [b] = Repo.all(from(e in GameEvent, where: e.account_id == 71))
      assert a.ip == nil and is_binary(a.ip_hash)
      assert b.ip != nil
    end
  end

  describe "persistence" do
    setup do
      Application.put_env(:bezgelor_events, :persist, true)
      on_exit(fn -> Application.put_env(:bezgelor_events, :persist, false) end)
    end

    test "debug toggles are stored and reloaded, and expired ones purged" do
      {:ok, _} = Debug.enable({:character, 4242}, hours: 2, by: 1, reason: "test")
      assert Repo.aggregate(Bezgelor.Events.Schema.DebugTarget, :count) == 1
      Debug.reload()
      assert Bezgelor.Events.debug?(4242)

      Debug.disable({:character, 4242})
      assert Repo.aggregate(Bezgelor.Events.Schema.DebugTarget, :count) == 0

      {:ok, _} = Debug.enable({:character, 4343}, hours: -1)
      assert Retention.purge_debug_targets() == 1
      Debug.reload()
      refute Bezgelor.Events.debug?(4343)
    end

    test "the IP salt is generated once" do
      a = Settings.get_or_create("ip_salt_test", fn -> "first" end)
      b = Settings.get_or_create("ip_salt_test", fn -> "second" end)
      assert a == "first" and b == "first"
    end
  end
end
