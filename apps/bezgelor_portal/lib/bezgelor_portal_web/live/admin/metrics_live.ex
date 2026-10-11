defmodule BezgelorPortalWeb.Admin.MetricsLive do
  @moduledoc """
  Live server metrics without LiveDashboard (foundation F9, `/admin/metrics`).

  Polls the ETS ring buffer of `BezgelorWorld.Telemetry.Store` (a sample every
  5 s, the last 10 minutes shown) every 2 s, so it never calls into a zone.
  Shows: active alerts (`BezgelorWorld.Telemetry.Alerts`), players online, the
  per-zone tick time (p95 with the alert threshold), zone population and
  message queues, gameplay counters as rates, connection send queues, packet
  rate and the VM. The full metric list is in LiveDashboard
  (`/admin/dashboard`).

  Needs `server.view_metrics`.
  """
  use BezgelorPortalWeb, :live_view

  on_mount {BezgelorPortalWeb.Live.Hooks, {:require_permission, "server.view_metrics"}}

  alias BezgelorPortalWeb.Admin.MetricsData
  alias BezgelorWorld.Telemetry.{Alerts, Store}

  # Samples shown (5 s each).
  @window 120

  @counters [
    {:logins, "Logins"},
    {:casts, "Casts"},
    {:damage, "Damage dealt"},
    {:kills, "Kills"},
    {:deaths, "Deaths"},
    {:quests_completed, "Quests completed"},
    {:loot_drops, "Loot drops"},
    {:mail_sent, "Mail sent"},
    {:chat_lines, "Chat lines"},
    {:duels, "Duels started"},
    {:script_errors, "Script errors"},
    {:unhandled_effects, "Unhandled spell effects"}
  ]

  @colors ~w(text-primary text-secondary text-accent text-info text-success text-warning)

  @impl true
  def mount(_params, _session, socket) do
    if connected?(socket) do
      poll_ms = Application.get_env(:bezgelor_portal, :metrics_poll_ms, 2_000)
      :timer.send_interval(poll_ms, self(), :refresh)
    end

    if Store.latest() == nil, do: Store.sample_now()

    {:ok, refresh(assign(socket, page_title: "Metrics")), layout: {BezgelorPortalWeb.Layouts, :admin}}
  end

  @impl true
  def handle_info(:refresh, socket), do: {:noreply, refresh(socket)}

  defp refresh(socket) do
    history = Store.history(@window)
    latest = List.last(history)
    settings = Alerts.settings()

    assign(socket,
      history: history,
      latest: latest,
      zones: Store.zone_stats(),
      alerts: Alerts.active(),
      settings: settings,
      counters: counter_rows(history, latest),
      charts: charts(history, settings)
    )
  end

  defp counter_rows(history, latest) do
    for {name, label} <- @counters do
      %{
        name: name,
        label: label,
        total: latest && Map.get(latest.counters, name, 0),
        per_minute: Store.rate_per_minute(history, name, 60)
      }
    end
  end

  defp charts(history, settings) do
    [
      %{
        id: "tick-p95",
        title: "Zone tick p95 (ms)",
        note: "Alert above #{settings[:zone_tick_p95_ms]} ms; the tick budget is 250 ms",
        series: MetricsData.tick_p95(history),
        threshold: settings[:zone_tick_p95_ms],
        floor: settings[:zone_tick_p95_ms]
      },
      %{
        id: "online",
        title: "Players online",
        series: MetricsData.online(history) ++ MetricsData.zone_players(history)
      },
      %{id: "zone-queue", title: "Zone message queue", series: MetricsData.zone_queues(history)},
      %{
        id: "rate-combat",
        title: "Combat per minute",
        series: [
          MetricsData.rate(history, :casts, "Casts"),
          MetricsData.rate(history, :kills, "Kills"),
          MetricsData.rate(history, :deaths, "Deaths")
        ]
      },
      %{
        id: "rate-economy",
        title: "Loot, mail, chat per minute",
        series: [
          MetricsData.rate(history, :loot_drops, "Loot drops"),
          MetricsData.rate(history, :mail_sent, "Mail"),
          MetricsData.rate(history, :chat_lines, "Chat lines")
        ]
      },
      %{
        id: "rate-errors",
        title: "Errors per minute",
        note: "Alert above #{settings[:script_errors_per_min]} script errors per minute",
        series: [
          MetricsData.rate(history, :script_errors, "Script errors"),
          MetricsData.rate(history, :unhandled_effects, "Unhandled effects")
        ],
        threshold: settings[:script_errors_per_min],
        floor: settings[:script_errors_per_min]
      },
      %{
        id: "connections",
        title: "Connection send queue",
        note: "Packets waiting in connection mailboxes",
        series: [
          MetricsData.gauge(history, [:connections, :max], "Longest"),
          MetricsData.gauge(history, [:connections, :total], "Total")
        ]
      },
      %{id: "packets", title: "Packets sent per second", series: [MetricsData.packets_per_second(history)]},
      %{id: "memory", title: "VM memory (MB)", series: [MetricsData.gauge(history, [:vm, :memory_mb], "Total")]},
      %{
        id: "vm",
        title: "VM load",
        series: [
          MetricsData.gauge(history, [:vm, :run_queue], "Run queue"),
          MetricsData.gauge(history, [:vm, :schedulers], "Schedulers")
        ]
      }
    ]
  end

  @impl true
  def render(assigns) do
    ~H"""
    <div class="space-y-6">
      <div class="flex items-start justify-between gap-4 flex-wrap">
        <div>
          <h1 class="text-2xl font-bold">Server Metrics</h1>
          <p class="text-base-content/70">
            Live from the in-memory ring buffer (a sample every 5 s, the last {length(@history)} shown).
          </p>
        </div>
        <div class="flex gap-2">
          <.link href="/admin/dashboard" class="btn btn-sm btn-outline" id="open-live-dashboard">
            LiveDashboard
          </.link>
          <.link navigate="/admin/logging" class="btn btn-sm btn-outline">Log levels</.link>
        </div>
      </div>

      <.alert_banner alerts={@alerts} />

      <div :if={@latest} class="stats shadow bg-base-100 w-full overflow-x-auto" id="metric-stats">
        <div class="stat">
          <div class="stat-title">Players online</div>
          <div class="stat-value" id="stat-online">{@latest.online}</div>
        </div>
        <div class="stat">
          <div class="stat-title">Zone instances</div>
          <div class="stat-value" id="stat-zones">{length(@zones)}</div>
        </div>
        <div class="stat">
          <div class="stat-title">Worst tick p95</div>
          <div class="stat-value">{MetricsData.short(worst(@zones, :p95_ms))}<span class="text-base"> ms</span></div>
        </div>
        <div class="stat">
          <div class="stat-title">Connection queue</div>
          <div class="stat-value">{@latest.connections.max}</div>
          <div class="stat-desc">{@latest.connections.count} connections</div>
        </div>
        <div class="stat">
          <div class="stat-title">Memory</div>
          <div class="stat-value">{MetricsData.short(@latest.vm.memory_mb)}<span class="text-base"> MB</span></div>
          <div class="stat-desc">{@latest.vm.processes} processes</div>
        </div>
        <div class="stat">
          <div class="stat-title">Run queue</div>
          <div class="stat-value">{@latest.vm.run_queue}</div>
          <div class="stat-desc">{@latest.vm.schedulers} schedulers</div>
        </div>
      </div>

      <div class="grid grid-cols-1 xl:grid-cols-2 gap-4" id="metric-charts">
        <.chart :for={chart <- @charts} chart={chart} count={length(@history)} />
      </div>

      <div class="card bg-base-100 shadow">
        <div class="card-body">
          <h2 class="card-title">Zones</h2>
          <p :if={@zones == []} class="text-base-content/50" id="no-zones">No zone instance has ticked yet</p>
          <div :if={@zones != []} class="overflow-x-auto">
            <table class="table table-sm" id="zones-table">
              <thead>
                <tr>
                  <th>Zone / instance</th>
                  <th class="text-right">Players</th>
                  <th class="text-right">Creatures</th>
                  <th class="text-right">Queue</th>
                  <th class="text-right">Tick p50</th>
                  <th class="text-right">p95</th>
                  <th class="text-right">Max</th>
                  <th class="text-right">Last</th>
                  <th class="text-right">Since tick</th>
                </tr>
              </thead>
              <tbody>
                <tr :for={z <- @zones} id={"zone-#{z.zone_id}-#{z.instance_id}"}>
                  <td>{z.zone_id} / {z.instance_id}</td>
                  <td class="text-right">{z.players}</td>
                  <td class="text-right">{z.creatures}</td>
                  <td class="text-right">{z.queue_len}</td>
                  <td class="text-right">{MetricsData.short(z.p50_ms)} ms</td>
                  <td class={["text-right", z.p95_ms > @settings[:zone_tick_p95_ms] && "text-error font-semibold"]}>
                    {MetricsData.short(z.p95_ms)} ms
                  </td>
                  <td class="text-right">{MetricsData.short(z.max_ms)} ms</td>
                  <td class="text-right">{MetricsData.short(z.last_ms)} ms</td>
                  <td class="text-right">{z.age_ms} ms</td>
                </tr>
              </tbody>
            </table>
          </div>
        </div>
      </div>

      <div class="card bg-base-100 shadow">
        <div class="card-body">
          <h2 class="card-title">Counters</h2>
          <div class="overflow-x-auto">
            <table class="table table-sm" id="counters-table">
              <thead>
                <tr>
                  <th>Counter</th>
                  <th class="text-right">Since start</th>
                  <th class="text-right">Per minute (last minute)</th>
                </tr>
              </thead>
              <tbody>
                <tr :for={c <- @counters} id={"counter-#{c.name}"}>
                  <td>{c.label}</td>
                  <td class="text-right">{MetricsData.short(c.total)}</td>
                  <td class="text-right">{MetricsData.short(c.per_minute)}</td>
                </tr>
              </tbody>
            </table>
          </div>
        </div>
      </div>
    </div>
    """
  end

  defp worst(zones, key), do: zones |> Enum.map(&Map.fetch!(&1, key)) |> Enum.max(fn -> nil end)

  @doc "The active alerts as banners (also used by the admin dashboard)."
  attr :alerts, :list, required: true

  def alert_banner(assigns) do
    ~H"""
    <div :if={@alerts != []} id="alert-banner" class="space-y-2" role="alert">
      <div
        :for={alert <- @alerts}
        class={["alert", if(alert.severity == :critical, do: "alert-error", else: "alert-warning")]}
      >
        <.icon name="hero-exclamation-triangle" class="size-5" />
        <span>{alert.message}</span>
      </div>
    </div>
    """
  end

  attr :chart, :map, required: true
  attr :count, :integer, required: true

  defp chart(assigns) do
    series = assigns.chart.series
    floor = Map.get(assigns.chart, :floor, 1)
    y_max = MetricsData.y_max(series, floor) * 1.1
    threshold = Map.get(assigns.chart, :threshold)

    assigns =
      assign(assigns,
        box: MetricsData.box(),
        y_max: y_max,
        lines:
          series
          |> Enum.with_index()
          |> Enum.map(fn {s, i} ->
            %{
              label: s.label,
              last: s.last,
              color: Enum.at(@colors, rem(i, length(@colors))),
              polylines: MetricsData.polylines(s, assigns.count, y_max)
            }
          end),
        threshold_y: threshold && MetricsData.y(threshold, y_max)
      )

    ~H"""
    <div class="card bg-base-100 shadow" id={"chart-#{@chart.id}"}>
      <div class="card-body p-4 gap-2">
        <div class="flex items-baseline justify-between gap-2">
          <h3 class="font-semibold">{@chart.title}</h3>
          <span class="text-xs text-base-content/50">max {MetricsData.short(@y_max / 1.1)}</span>
        </div>
        <svg
          viewBox={"0 0 #{@box.width} #{@box.height}"}
          class="w-full h-auto"
          role="img"
          aria-label={"#{@chart.title}: " <> Enum.map_join(@lines, ", ", &"#{&1.label} #{MetricsData.short(&1.last)}")}
        >
          <line
            x1="0"
            y1={@box.height - 6}
            x2={@box.width}
            y2={@box.height - 6}
            class="stroke-base-content/20"
            stroke-width="1"
          />
          <line
            :if={@threshold_y}
            x1="0"
            y1={@threshold_y}
            x2={@box.width}
            y2={@threshold_y}
            class="stroke-error"
            stroke-width="1"
            stroke-dasharray="4 3"
          />
          <g :for={line <- @lines} class={line.color}>
            <polyline
              :for={points <- line.polylines}
              points={points}
              fill="none"
              stroke="currentColor"
              stroke-width="2"
              stroke-linejoin="round"
              stroke-linecap="round"
              vector-effect="non-scaling-stroke"
            />
          </g>
        </svg>
        <ul class="flex flex-wrap gap-x-4 gap-y-1 text-xs">
          <li :for={line <- @lines} class="flex items-center gap-1">
            <span class={["inline-block size-2 rounded-full bg-current", line.color]}></span>
            {line.label}: <span class="font-mono">{MetricsData.short(line.last)}</span>
          </li>
          <li :if={@lines == []} class="text-base-content/50">no data yet</li>
        </ul>
        <p :if={Map.get(@chart, :note)} class="text-xs text-base-content/50">{@chart.note}</p>
      </div>
    </div>
    """
  end
end
