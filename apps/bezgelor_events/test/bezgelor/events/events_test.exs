defmodule Bezgelor.Events.EmitTest do
  # Not async: the buffer, rollup table and debug toggles are node-wide.
  use ExUnit.Case, async: false

  import Bezgelor.Events.TestHelpers

  alias Bezgelor.Events
  alias Bezgelor.Events.{Buffer, Debug, Rollups}
  alias Bezgelor.Events.Sink.Memory

  setup do
    Events.flush()
    Memory.clear()
    on_exit(fn -> Debug.disable(:global) end)
    :ok
  end

  test "emit fires telemetry under the same name and writes a row through the buffer" do
    subscribe([:quest_completed])
    cid = System.unique_integer([:positive])
    assert :ok = Events.emit(:quest_completed, %{character_id: cid, quest_id: 3480, xp: 152, world_id: 426})

    assert_receive {:event, :quest_completed, %{character_id: ^cid, quest_id: 3480, xp: 152, zone_id: 426}}

    Events.flush()
    assert [%{type: "quest.completed", subject_id: 3480, data: %{"xp" => 152}}] = Memory.events(character_id: cid)
  end

  test "telemetry measurements are count plus the numeric attributes" do
    ref = make_ref()
    test = self()

    :telemetry.attach("m-#{inspect(ref)}", [:bezgelor, :mail, :sent], fn _, m, _, _ -> send(test, {ref, m}) end, nil)
    on_exit(fn -> :telemetry.detach("m-#{inspect(ref)}") end)

    Events.emit(:mail_sent, %{character_id: 1, mail_id: 9, credits: 50, items: 2, kind: :player})
    assert_receive {^ref, %{count: 1, credits: 50, items: 2} = m}
    refute Map.has_key?(m, :mail_id)
  end

  test "actor and location come from Logger metadata when not given" do
    cid = System.unique_integer([:positive])
    Logger.metadata(character_id: cid, conn_id: "conn-9", zone_id: 22, instance_id: 3)

    try do
      Events.emit(:chat_message, %{channel: :say, length: 12, recipient_kind: :channel})
      Events.emit(:chat_message, %{character_id: nil, channel: :system, length: 1})
    after
      Logger.reset_metadata()
    end

    Events.flush()
    assert [%{character_id: ^cid, conn_id: "conn-9", world_id: 22, instance_id: 3}] = Memory.events(character_id: cid)
    # An explicit nil is kept.
    assert [_] = Memory.events(type: "chat.message", character_id: nil, conn_id: "conn-9")
  end

  test "an unknown name is dropped without raising" do
    assert :ok = Events.emit(:no_such_event, %{character_id: 1})
    assert :ok = Events.emit("not an atom", %{})
  end

  test "rollup events are summed per minute, not written as rows" do
    cid = System.unique_integer([:positive])

    for amount <- [10, 20, 30],
        do: Events.emit(:combat_damage_dealt, %{character_id: cid, amount: amount, world_id: 22, instance_id: 1})

    Events.emit(:combat_cast, %{character_id: cid, spell4_id: 1, world_id: 22, instance_id: 1})
    Events.flush()

    assert Memory.events(character_id: cid) == []
    key = Integer.to_string(cid)
    assert [%{count: 3, sum: 60.0, field: "amount"}] = Memory.rollups(type: "combat.damage_dealt", scope: "character", scope_key: key)
    assert [%{count: 1, field: "count"}] = Memory.rollups(type: "combat.cast", scope: "character", scope_key: key)
    assert Enum.any?(Memory.rollups(type: "combat.damage_dealt", scope: "zone", scope_key: "22/1"))
    assert Memory.debug(character_id: cid) == []
  end

  test "with the debug toggle on, casts and hits and debug events are recorded for that character only" do
    cid = System.unique_integer([:positive])
    other = cid + 1
    {:ok, _} = Debug.enable({:character, cid}, hours: 1)

    try do
      assert Events.debug?(cid)
      refute Events.debug?(other)
      Events.emit(:combat_cast, %{character_id: cid, spell4_id: 777, target: 5})
      Events.emit(:combat_cast, %{character_id: other, spell4_id: 777})
      Events.emit(:debug_position, %{character_id: cid, x: 1.0, y: 2.0, z: 3.0})
      Events.emit(:debug_position, %{character_id: other, x: 1.0, y: 2.0, z: 3.0})
      Events.flush()

      assert [%{type: "combat.cast", data: %{"spell4_id" => 777}}, %{type: "debug.position"}] =
               Memory.debug(character_id: cid)

      assert Memory.debug(character_id: other) == []
    after
      Debug.disable({:character, cid})
    end

    refute Events.debug?(cid)
  end

  test "the global toggle records everyone; an expired toggle records nobody" do
    {:ok, _} = Debug.enable(:global, hours: 1)
    assert Events.debug?(123)
    assert Debug.list().global
    Debug.disable(:global)
    refute Events.debug?(123)

    {:ok, _} = Debug.enable({:character, 99}, hours: -1)
    refute Events.debug?(99)
    Debug.disable({:character, 99})
  end

  describe "overflow" do
    test "past max_pending, events are dropped and counted, never queued" do
      before = Buffer.stats()
      :sys.suspend(Buffer)
      :persistent_term.put({Buffer, :max_pending}, before.pending + 5)

      try do
        for _ <- 1..20, do: Events.emit(:chat_message, %{character_id: 1, channel: :say, length: 1})
        stats = Buffer.stats()
        assert stats.pending == before.pending + 5
        assert stats.dropped == before.dropped + 15
      after
        :persistent_term.put({Buffer, :max_pending}, Buffer.settings()[:max_pending])
        :sys.resume(Buffer)
      end

      Events.flush()
      assert Buffer.stats().pending == 0
    end

    test "a failing sink loses the batch and counts it" do
      Application.put_env(:bezgelor_events, :sink, __MODULE__.FailingSink)

      try do
        before = Buffer.stats().failed
        Events.emit(:chat_message, %{character_id: 1, channel: :say, length: 1})
        Events.flush()
        assert Buffer.stats().failed == before + 1
      after
        Application.put_env(:bezgelor_events, :sink, Memory)
      end
    end
  end

  test "rows/1 merges duplicate keys (counter and gauge)" do
    k = {60, "zone.population", :zone, "1/1", "players"}

    assert [%{count: 3, sum: 9.0, min: 2.0, max: 4.0, minute: ~U[1970-01-01 00:01:00Z], scope: "zone"}] =
             Rollups.rows([{k, 2, 5.0, 2.0, 3.0}, {k, 1, 4.0, 4.0, 4.0}])

    c = {60, "combat.cast", :global, "", "count"}
    assert [%{count: 5, sum: +0.0, min: nil}] = Rollups.rows([{c, 2, 0}, {c, 3, 0}])
  end

  test "gauges keep count, sum, min and max per minute" do
    for players <- [1, 5, 3], do: Events.emit(:world_online, %{players: players, zones: 2})
    Events.flush()
    assert [%{count: 3, sum: 9.0, min: 1.0, max: 5.0}] = Memory.rollups(type: "world.online", field: "players")
  end

  defmodule FailingSink do
    @behaviour Bezgelor.Events.Sink
    def write_events(_), do: {:error, :down}
    def write_debug(_), do: {:error, :down}
    def write_rollups(_), do: {:error, :down}
  end
end
