defmodule BezgelorWorld.Telemetry.Poller do
  @moduledoc """
  Periodic measurements (`:telemetry_poller`, every 10 s) that turn the
  metrics store's state into events LiveDashboard and any `Telemetry.Metrics`
  reporter can chart. They read the store's ETS tables and process info; they
  never call into a zone.

  Events:

  - `[:bezgelor, :zone, :population]` per zone instance: `players`,
    `creatures`, `queue_len`, `tick_p50_ms`, `tick_p95_ms`, `tick_max_ms`;
    metadata `zone_id`, `instance_id`.
  - `[:bezgelor, :world, :online]`: `players` (sessions), `zones`.
  - `[:bezgelor, :connection, :queues]`: `count`, `total`, `max` (mailbox
    lengths of the world connections, their send queues).
  - `[:bezgelor, :packet, :totals]`: `packets`, `bytes` sent since start.
  - `[:bezgelor, :vm, :system]`: `process_count`, `port_count`,
    `schedulers_online`, `ets_tables`, `atom_count`.
  """

  alias BezgelorProtocol.PacketStats
  alias BezgelorWorld.Telemetry.Store
  alias BezgelorWorld.WorldManager

  @doc false
  def zones do
    stats = Store.zone_stats()

    for z <- stats do
      :telemetry.execute(
        [:bezgelor, :zone, :population],
        %{
          players: z.players,
          creatures: z.creatures,
          queue_len: z.queue_len,
          tick_p50_ms: z.p50_ms,
          tick_p95_ms: z.p95_ms,
          tick_max_ms: z.max_ms
        },
        %{zone_id: z.zone_id, instance_id: z.instance_id}
      )
    end

    :telemetry.execute(
      [:bezgelor, :world, :online],
      %{players: online(), zones: length(stats)},
      %{}
    )
  end

  @doc false
  def connections do
    case Store.latest() do
      %{connections: conn} -> :telemetry.execute([:bezgelor, :connection, :queues], conn, %{})
      _ -> :ok
    end
  end

  @doc false
  def packets do
    :telemetry.execute([:bezgelor, :packet, :totals], PacketStats.totals(), %{})
  end

  @doc false
  def vm do
    :telemetry.execute(
      [:bezgelor, :vm, :system],
      %{
        process_count: :erlang.system_info(:process_count),
        port_count: :erlang.system_info(:port_count),
        schedulers_online: :erlang.system_info(:schedulers_online),
        ets_tables: :erlang.system_info(:ets_count),
        atom_count: :erlang.system_info(:atom_count)
      },
      %{}
    )
  end

  defp online do
    WorldManager.session_count()
  catch
    _, _ -> 0
  end
end
