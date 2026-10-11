defmodule BezgelorPortalWeb.Admin.AbuseLive do
  @moduledoc """
  Gross abuse alerts (F12, `stream.view`): the detectors firing now
  (`BezgelorWorld.Telemetry.Abuse` through F9's alerts), the busiest keys
  in each detector's window, and the history of abuse alerts from the
  stream (`alert.raised`). Fine-grained abuse management is #86.
  """
  use BezgelorPortalWeb, :live_view

  import Ecto.Query

  alias BezgelorDb.Repo
  alias Bezgelor.Events.Schema.GameEvent
  alias BezgelorWorld.Telemetry.{Abuse, Alerts}

  @impl true
  def mount(_params, _session, socket) do
    if connected?(socket), do: :timer.send_interval(10_000, self(), :refresh)
    {:ok, socket |> assign(page_title: "Abuse") |> load(), layout: {BezgelorPortalWeb.Layouts, :admin}}
  end

  @impl true
  def handle_info(:refresh, socket), do: {:noreply, load(socket)}

  defp load(socket) do
    active = Enum.filter(Alerts.active(), &abuse?(&1.rule))

    history =
      from(e in GameEvent,
        where: e.type == "alert.raised" and like(fragment("?->>'rule'", e.data), "abuse_%"),
        order_by: [desc: e.occurred_at, desc: e.id],
        limit: 50
      )
      |> Repo.all()

    assign(socket, active: active, top: Abuse.top(20), settings: Abuse.settings(), history: history)
  end

  defp abuse?(rule), do: rule |> to_string() |> String.starts_with?("abuse_")

  @impl true
  def render(assigns) do
    ~H"""
    <div class="space-y-6">
      <div>
        <h1 class="text-2xl font-bold">Abuse</h1>
        <p class="text-base-content/70">
          Gross detectors on the event stream: login storms, connection floods, character churn, mail and chat volume.
          They only raise alerts; nothing is blocked automatically.
        </p>
      </div>

      <div class="card bg-base-100 shadow">
        <div class="card-body p-4">
          <h3 class="font-semibold">Firing now</h3>
          <p :if={@active == []} id="no-abuse" class="text-sm text-base-content/50">No abuse detector is firing.</p>
          <div :for={a <- @active} id={"abuse-#{a.rule}"} class="alert alert-warning py-2 text-sm">
            <span>{a.message}</span>
            <.link :if={a[:subject][:account_id]} navigate={~p"/admin/event-stream?#{%{account: a.subject.account_id}}"} class="link">events</.link>
            <.link :if={a[:subject][:character_id]} navigate={~p"/admin/characters/#{a.subject.character_id}"} class="link">character</.link>
            <.link :if={a[:subject][:ip_hash]} navigate={~p"/admin/event-stream?#{%{ip_hash: a.subject.ip_hash}}"} class="link">events from this IP hash</.link>
          </div>
        </div>
      </div>

      <div class="card bg-base-100 shadow">
        <div class="card-body p-4">
          <h3 class="font-semibold">Busiest keys (current windows)</h3>
          <table id="abuse-top" class="table table-xs">
            <thead><tr><th>Detector</th><th>Key</th><th>Count</th><th>Threshold</th><th>Window</th></tr></thead>
            <tbody>
              <tr :if={@top == []}><td colspan="5" class="text-base-content/50">Nothing counted yet.</td></tr>
              <tr :for={t <- @top}>
                <td>{t.detector}</td>
                <td class="font-mono">{t.key}</td>
                <td class={if t.count > t.threshold, do: "text-error font-bold"}>{t.count}</td>
                <td>{t.threshold}</td>
                <td>{t.minutes} min</td>
              </tr>
            </tbody>
          </table>
          <p class="text-xs opacity-60">
            Thresholds: {Enum.map_join(@settings, ", ", fn {k, {n, m}} -> "#{k} #{n}/#{m} min" end)}
            (config :bezgelor_world, :abuse).
          </p>
        </div>
      </div>

      <div class="card bg-base-100 shadow">
        <div class="card-body p-4">
          <h3 class="font-semibold">History</h3>
          <table id="abuse-history" class="table table-xs">
            <thead><tr><th>Time</th><th>Rule</th><th>Message</th><th>Account</th><th>Character</th></tr></thead>
            <tbody>
              <tr :if={@history == []}><td colspan="5" class="text-base-content/50">No abuse alerts recorded.</td></tr>
              <tr :for={e <- @history}>
                <td class="font-mono">{Calendar.strftime(e.occurred_at, "%Y-%m-%d %H:%M")}</td>
                <td>{e.data["rule"]}</td>
                <td>{e.data["message"]}</td>
                <td>{e.account_id}</td>
                <td>{e.character_id}</td>
              </tr>
            </tbody>
          </table>
        </div>
      </div>
    </div>
    """
  end
end
