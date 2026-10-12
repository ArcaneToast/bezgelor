defmodule BezgelorWorld.Telemetry.Alerts do
  @moduledoc """
  A tiny alert rule system (foundation F9).

  Every `check_ms` (10 s) the rules look at the metrics store:

  | Rule | Fires when | Default |
  |---|---|---|
  | `:zone_tick_p95` | a zone's tick p95 over its last 256 ticks exceeds the threshold (needs `zone_tick_min_samples` ticks) | 125 ms, half the 250 ms tick |
  | `:zone_stalled` | a zone that was ticking has not ticked for `zone_stalled_ms` | 5 s |
  | `:script_errors` | zone script hook errors in the last minute exceed the threshold | 5 per minute |

  | `:events_dropped` | the event stream dropped events (buffer overflow) since the last check | any |
  | `:events_lost` | the event stream's sink failed and lost rows since the last check | any |
  | `:abuse_*` | a gross abuse detector is over its threshold (`BezgelorWorld.Telemetry.Abuse`) | per detector |

  A rule that starts firing is *raised*: a `[Alert]` warning in the log, an
  `alert.raised` stream event (`Bezgelor.Events`, which fires
  `[:bezgelor, :alert, :raised]`), and an entry in `active/0`,
  which the portal's admin dashboard shows as a banner. When it stops firing it
  is cleared (info log, `[:bezgelor, :alert, :cleared]`). Raising happens once
  per episode, not every check.

  Thresholds: `config :bezgelor_world, :alerts, zone_tick_p95_ms: 100,
  script_errors_per_min: 10, ...`. `evaluate/3` is pure and unit-tested.
  """

  use GenServer

  require Logger

  alias Bezgelor.Events
  alias BezgelorWorld.Telemetry.{Abuse, Store}

  @table :bezgelor_alerts

  @defaults [
    check_ms: 10_000,
    zone_tick_p95_ms: 125,
    zone_tick_min_samples: 20,
    zone_stalled_ms: 5_000,
    script_errors_per_min: 5
  ]

  # -- API --------------------------------------------------------------------------

  def start_link(opts \\ []), do: GenServer.start_link(__MODULE__, opts, name: __MODULE__)

  @doc "The effective rule settings (defaults merged with the application config)."
  @spec settings() :: keyword()
  def settings, do: Keyword.merge(@defaults, Application.get_env(:bezgelor_world, :alerts, []))

  @doc "The alerts firing now, most severe and oldest first."
  @spec active() :: [map()]
  def active do
    case :ets.lookup(@table, :active) do
      [{:active, alerts}] -> alerts
      [] -> []
    end
  rescue
    ArgumentError -> []
  end

  @doc "Evaluate the rules now (the timer does this every `check_ms`)."
  @spec check_now() :: [map()]
  def check_now, do: GenServer.call(__MODULE__, :check)

  @doc """
  The pure rule evaluation: zone statistics (`Store.zone_stats/0`), sample
  history (`Store.history/1`) and settings in, the alerts that fire out.
  """
  @spec evaluate([map()], [map()], keyword()) :: [map()]
  def evaluate(zones, history, settings) do
    zone_alerts(zones, settings) ++ script_alerts(history, settings)
  end

  defp zone_alerts(zones, settings) do
    p95 = Keyword.fetch!(settings, :zone_tick_p95_ms)
    min_samples = Keyword.fetch!(settings, :zone_tick_min_samples)
    stalled = Keyword.fetch!(settings, :zone_stalled_ms)

    Enum.flat_map(zones, fn z ->
      name = "zone #{z.zone_id}/#{z.instance_id}"

      slow =
        if z.samples >= min_samples and z.p95_ms > p95 do
          [
            %{
              id: {:zone_tick_p95, z.zone_id, z.instance_id},
              rule: :zone_tick_p95,
              severity: :warning,
              message: "#{name}: tick p95 #{fmt(z.p95_ms)} ms exceeds #{p95} ms (max #{fmt(z.max_ms)} ms)",
              value: z.p95_ms,
              threshold: p95
            }
          ]
        else
          []
        end

      stuck =
        if z.age_ms > stalled do
          [
            %{
              id: {:zone_stalled, z.zone_id, z.instance_id},
              rule: :zone_stalled,
              severity: :critical,
              message: "#{name}: no tick for #{div(round(z.age_ms), 1000)} s",
              value: z.age_ms,
              threshold: stalled
            }
          ]
        else
          []
        end

      slow ++ stuck
    end)
  end

  defp script_alerts(history, settings) do
    threshold = Keyword.fetch!(settings, :script_errors_per_min)

    case Store.rate_per_minute(history, :script_errors, 60) do
      rate when is_number(rate) and rate > threshold ->
        [
          %{
            id: :script_errors,
            rule: :script_errors,
            severity: :warning,
            message: "script errors: #{fmt(rate)} per minute exceeds #{threshold}",
            value: rate,
            threshold: threshold
          }
        ]

      _ ->
        []
    end
  end

  @doc """
  The event stream's own health (pure): stream stats at the previous and this
  check in, alerts out. Drops mean the buffer overflowed; lost rows mean the
  sink failed.
  """
  @spec stream_alerts(map() | nil, map()) :: [map()]
  def stream_alerts(nil, _stats), do: []

  def stream_alerts(prev, stats) do
    dropped = stats.dropped - prev.dropped
    failed = stats.failed - prev.failed

    drop =
      if dropped > 0,
        do: [
          %{
            id: :events_dropped,
            rule: :events_dropped,
            severity: :critical,
            message: "event stream: #{dropped} events dropped (buffer full, #{stats.pending} pending)",
            value: dropped,
            threshold: 0
          }
        ],
        else: []

    lost =
      if failed > 0,
        do: [
          %{
            id: :events_lost,
            rule: :events_lost,
            severity: :critical,
            message: "event stream: the sink failed and lost #{failed} rows",
            value: failed,
            threshold: 0
          }
        ],
        else: []

    drop ++ lost
  end

  defp fmt(n) when is_float(n), do: :erlang.float_to_binary(n, decimals: 1)
  defp fmt(n), do: to_string(n)

  # -- GenServer ------------------------------------------------------------------------

  @impl true
  def init(opts) do
    :ets.new(@table, [:set, :public, :named_table, read_concurrency: true])
    :ets.insert(@table, {:active, []})
    Logger.metadata(service: :alerts)
    interval = Keyword.get(opts, :check_ms) || settings()[:check_ms]
    Process.send_after(self(), :check, interval)
    {:ok, %{interval: interval, active: %{}, stream: nil}}
  end

  @impl true
  def handle_call(:check, _from, state) do
    state = run_check(state)
    {:reply, Map.values(state.active), state}
  end

  @impl true
  def handle_info(:check, state) do
    Process.send_after(self(), :check, state.interval)
    {:noreply, run_check(state)}
  end

  def handle_info(_msg, state), do: {:noreply, state}

  defp run_check(state) do
    stream = Events.stats()

    firing =
      (evaluate(Enum.filter(Store.zone_stats(), &Store.zone_running?/1), Store.history(14), settings()) ++
         stream_alerts(state.stream, stream) ++ abuse())
      |> Map.new(&{&1.id, &1})

    raised = Map.drop(firing, Map.keys(state.active))
    cleared = Map.drop(state.active, Map.keys(firing))

    Enum.each(raised, fn {_id, alert} ->
      Logger.warning("[Alert] #{alert.message}")
      Events.emit(:alert_raised, alert_attrs(alert, %{severity: alert.severity, message: alert.message}))
    end)

    Enum.each(cleared, fn {_id, alert} ->
      Logger.info("[Alert] cleared: #{alert.message}")
      Events.emit(:alert_cleared, alert_attrs(alert, %{}))
    end)

    now = System.system_time(:millisecond)

    active =
      Map.new(firing, fn {id, alert} ->
        since = state.active |> Map.get(id, %{}) |> Map.get(:since, now)
        {id, Map.put(alert, :since, since)}
      end)

    :ets.insert(@table, {:active, active |> Map.values() |> Enum.sort_by(&{&1.severity != :critical, &1.since})})
    %{state | active: active, stream: stream}
  end

  defp abuse do
    Abuse.firing()
  catch
    _, _ -> []
  end

  # An abuse alert's key (account, character or IP hash) is the stream row's actor.
  defp alert_attrs(alert, extra) do
    subject =
      case Map.get(alert, :subject, %{}) do
        %{ip_hash: h} -> %{key: h}
        other -> other
      end

    %{rule: alert.rule, value: alert[:value], threshold: alert[:threshold], character_id: nil}
    |> Map.merge(subject)
    |> Map.merge(extra)
  end
end
