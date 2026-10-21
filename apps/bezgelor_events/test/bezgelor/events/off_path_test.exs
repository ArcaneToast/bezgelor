defmodule Bezgelor.Events.OffPathTest do
  @moduledoc """
  bez-7pn: the stream's writes (`game_events`, `event_rollups`) never sit on the
  emitting process or inside its transaction. `emit/2` only sends to the
  buffer and bumps ETS counters; the buffer and the rollup aggregator write
  through the Postgres sink from their own processes, so a slow insert delays
  telemetry, not gameplay, and a gameplay transaction that rolls back keeps
  the events it emitted.
  """
  use BezgelorDb.DataCase, async: false

  import Ecto.Query

  alias BezgelorDb.Repo
  alias Bezgelor.Events
  alias Bezgelor.Events.Schema.{GameEvent, Rollup}

  setup do
    sink = Application.get_env(:bezgelor_events, :sink)
    Application.put_env(:bezgelor_events, :sink, Bezgelor.Events.Sink.Postgres)
    Events.flush()

    test = self()
    handler = "events-off-path-#{inspect(self())}"

    :telemetry.attach(
      handler,
      [:bezgelor_db, :repo, :query],
      fn _, _, meta, _ -> send(test, {:query, self(), meta.source}) end,
      nil
    )

    on_exit(fn ->
      :telemetry.detach(handler)
      Application.put_env(:bezgelor_events, :sink, sink)
    end)

    :ok
  end

  # The queries run so far, as `[{pid, source}]` (taken out of the mailbox).
  defp queries do
    receive do
      {:query, pid, source} -> [{pid, source} | queries()]
    after
      0 -> []
    end
  end

  defp by(queries, pid), do: for({^pid, source} <- queries, do: source)

  test "emitting runs no query in the emitting process; the buffer and the rollups write" do
    cid = 9_000_000 + System.unique_integer([:positive])

    for i <- 1..50 do
      Events.emit(:item_acquired, %{character_id: cid, item_id: 100 + i, amount: 1, source: :loot})

      Events.emit(:combat_damage_dealt, %{character_id: cid, amount: 10})
    end

    assert by(queries(), self()) == []

    Events.flush()
    # The writes came from the stream's processes, not this one.
    ran = queries()
    assert by(ran, self()) == []
    assert "game_events" in by(ran, Process.whereis(Bezgelor.Events.Buffer))
    assert "event_rollups" in by(ran, Process.whereis(Bezgelor.Events.Rollups))

    assert Repo.aggregate(from(e in GameEvent, where: e.character_id == ^cid), :count) == 50

    assert Repo.exists?(
             from(r in Rollup,
               where: r.scope == "character" and r.scope_key == ^Integer.to_string(cid)
             )
           )
  end

  test "an event emitted inside a transaction that rolls back is still written, outside it" do
    cid = 9_000_000 + System.unique_integer([:positive])

    {:error, :rolled_back} =
      Repo.transaction(fn ->
        Events.emit(:item_acquired, %{character_id: cid, item_id: 7, amount: 1, source: :loot})
        Repo.rollback(:rolled_back)
      end)

    Events.flush()
    assert [%{subject_id: 7}] = Repo.all(from(e in GameEvent, where: e.character_id == ^cid))
  end
end
