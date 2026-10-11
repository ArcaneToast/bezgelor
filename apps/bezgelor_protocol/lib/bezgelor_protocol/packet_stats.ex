defmodule BezgelorProtocol.PacketStats do
  @moduledoc """
  Cheap counters for the world connection's send path (foundation F9).

  Every packet sent costs two `:counters.add/3` calls (packets, bytes) and a
  process-dictionary increment. One packet in 64 is also timed (the
  framing and encryption in `BezgelorProtocol.Connection`), and that sample is
  emitted as `[:bezgelor, :packet, :encode]` with the measurements
  `%{duration: native_time, bytes: n}` and the metadata `%{opcode: integer}`.
  Timing every packet would be per-packet overhead; sampling keeps the
  distribution without it.

  The totals are read by `BezgelorWorld.Telemetry.Store` (`totals/0`).
  """

  @key {__MODULE__, :counters}
  @pd_key :packet_stats_n
  @sample_every 64

  @packets 1
  @bytes 2

  @doc "Create the counters (idempotent). Called when the world application starts."
  @spec init() :: :ok
  def init do
    if :persistent_term.get(@key, nil) == nil do
      :persistent_term.put(@key, :counters.new(2, [:write_concurrency]))
    end

    :ok
  end

  @doc "Called before a packet is framed and encrypted; returns a start time for the sampled packets, `nil` otherwise."
  @spec sent_start() :: integer() | nil
  def sent_start do
    n = Process.get(@pd_key, 0) + 1
    Process.put(@pd_key, n)
    if rem(n, @sample_every) == 0, do: System.monotonic_time(), else: nil
  end

  @doc "Called once the packet is framed (`bytes` is the size on the wire)."
  @spec sent_stop(integer() | nil, integer(), non_neg_integer()) :: :ok
  def sent_stop(started, opcode, bytes) do
    counters = counters()
    :counters.add(counters, @packets, 1)
    :counters.add(counters, @bytes, bytes)

    if started do
      :telemetry.execute(
        [:bezgelor, :packet, :encode],
        %{duration: System.monotonic_time() - started, bytes: bytes},
        %{opcode: opcode}
      )
    end

    :ok
  end

  @doc "Packets and bytes sent since the node started."
  @spec totals() :: %{packets: non_neg_integer(), bytes: non_neg_integer()}
  def totals do
    counters = counters()
    %{packets: :counters.get(counters, @packets), bytes: :counters.get(counters, @bytes)}
  end

  defp counters do
    case :persistent_term.get(@key, nil) do
      nil ->
        init()
        :persistent_term.get(@key)

      counters ->
        counters
    end
  end
end
