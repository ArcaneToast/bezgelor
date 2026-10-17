defmodule BezgelorProtocol.PacketStatsTest do
  use ExUnit.Case, async: false
  @moduletag :no_client_data

  alias BezgelorProtocol.PacketStats

  test "counts every packet and times one in 64" do
    test = self()
    id = "packet-stats-#{System.unique_integer([:positive])}"

    :telemetry.attach(
      id,
      [:bezgelor, :packet, :encode],
      fn _event, measurements, meta, _ -> send(test, {:encode, measurements, meta}) end,
      nil
    )

    on_exit(fn -> :telemetry.detach(id) end)

    before = PacketStats.totals()

    # A fresh process starts its own count, so exactly one of 128 is sampled twice.
    Task.async(fn ->
      for _ <- 1..128 do
        started = PacketStats.sent_start()
        PacketStats.sent_stop(started, 0x0123, 10)
      end
    end)
    |> Task.await()

    after_totals = PacketStats.totals()
    assert after_totals.packets - before.packets == 128
    assert after_totals.bytes - before.bytes == 1280

    assert_received {:encode, %{duration: d, bytes: 10}, %{opcode: 0x0123}}
    assert d >= 0
    assert_received {:encode, _, _}
    refute_received {:encode, _, _}
  end
end
