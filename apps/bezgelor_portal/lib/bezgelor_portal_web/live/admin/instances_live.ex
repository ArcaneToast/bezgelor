defmodule BezgelorPortalWeb.Admin.InstancesLive do
  @moduledoc """
  Admin LiveView for the running zone instances (`BezgelorWorld.Zone.Instance`,
  one process per world): players and creatures per instance, the players in
  one, and kicking a player.

  Dungeon/raid instances, lockouts and "teleport out" were removed in the F1
  cleanup: they were backed by invented code the client never reached. When
  instanced maps (foundation F4) land, their instances and map locks belong on
  this page (docs/research/2026-10-10-portal-audit.md).
  """
  use BezgelorPortalWeb, :live_view

  alias BezgelorDb.Authorization
  alias BezgelorWorld.Portal

  @impl true
  def mount(_params, _session, socket) do
    if connected?(socket), do: :timer.send_interval(5_000, self(), :refresh)

    {:ok,
     socket
     |> assign(page_title: "Zone Instances", selected: nil)
     |> refresh(), layout: {BezgelorPortalWeb.Layouts, :admin}}
  end

  @impl true
  def handle_info(:refresh, socket), do: {:noreply, refresh(socket)}

  defp refresh(socket) do
    instances = Portal.list_zone_instances()

    players =
      case socket.assigns[:selected] do
        {zone_id, instance_id} -> Portal.zone_instance_players(zone_id, instance_id)
        nil -> []
      end

    assign(socket, instances: instances, players: players)
  end

  @impl true
  def render(assigns) do
    ~H"""
    <div class="space-y-6">
      <div>
        <h1 class="text-2xl font-bold">Zone Instances</h1>
        <p class="text-base-content/70">
          One process per running world; each owns its players and creatures.
        </p>
      </div>

      <div class="stats shadow bg-base-100">
        <div class="stat">
          <div class="stat-title">Zone instances</div>
          <div class="stat-value">{length(@instances)}</div>
        </div>
        <div class="stat">
          <div class="stat-title">Players in zones</div>
          <div class="stat-value">{Enum.sum(Enum.map(@instances, & &1.player_count))}</div>
        </div>
        <div class="stat">
          <div class="stat-title">Creatures</div>
          <div class="stat-value">{Enum.sum(Enum.map(@instances, & &1.creature_count))}</div>
        </div>
      </div>

      <div class="card bg-base-100 shadow">
        <div class="card-body">
          <h2 class="card-title">Running instances</h2>
          <p :if={@instances == []} class="text-base-content/50">No zone instances running</p>
          <div :if={@instances != []} class="overflow-x-auto">
            <table id="zone-instances" class="table">
              <thead>
                <tr>
                  <th>Zone</th>
                  <th>World</th>
                  <th>Instance</th>
                  <th>Players</th>
                  <th>Creatures</th>
                  <th></th>
                </tr>
              </thead>
              <tbody>
                <tr
                  :for={i <- @instances}
                  class={"hover #{if @selected == {i.zone_id, i.instance_id}, do: "bg-base-200"}"}
                >
                  <td class="font-semibold">{i.zone_name}</td>
                  <td>{i.zone_id}</td>
                  <td>{i.instance_id}</td>
                  <td>{i.player_count}</td>
                  <td>{i.creature_count}</td>
                  <td>
                    <button
                      type="button"
                      class="btn btn-ghost btn-xs"
                      phx-click="select"
                      phx-value-zone={i.zone_id}
                      phx-value-instance={i.instance_id}
                    >
                      Players
                    </button>
                  </td>
                </tr>
              </tbody>
            </table>
          </div>
        </div>
      </div>

      <div :if={@selected} class="card bg-base-100 shadow">
        <div class="card-body">
          <div class="flex items-center justify-between">
            <h2 class="card-title">
              Players in world {elem(@selected, 0)}, instance {elem(@selected, 1)}
            </h2>
            <button class="btn btn-ghost btn-sm" phx-click="deselect">
              <.icon name="hero-x-mark" class="size-4" />
            </button>
          </div>
          <p :if={@players == []} class="text-base-content/50">No players</p>
          <table :if={@players != []} class="table table-sm">
            <thead>
              <tr>
                <th>Character</th>
                <th>Account</th>
                <th></th>
              </tr>
            </thead>
            <tbody>
              <tr :for={p <- @players}>
                <td>
                  <a href={"/admin/characters/#{p.character_id}"} class="link link-hover">
                    {p.character_name}
                  </a>
                </td>
                <td>{p.account_id}</td>
                <td>
                  <button
                    class="btn btn-ghost btn-xs text-error"
                    phx-click="kick"
                    phx-value-account={p.account_id}
                    data-confirm={"Kick #{p.character_name}?"}
                  >
                    Kick
                  </button>
                </td>
              </tr>
            </tbody>
          </table>
        </div>
      </div>
    </div>
    """
  end

  @impl true
  def handle_event("select", %{"zone" => zone, "instance" => instance}, socket) do
    with {zone_id, ""} <- Integer.parse(zone), {instance_id, ""} <- Integer.parse(instance) do
      {:noreply, socket |> assign(selected: {zone_id, instance_id}) |> refresh()}
    else
      _ -> {:noreply, socket}
    end
  end

  def handle_event("deselect", _, socket), do: {:noreply, assign(socket, selected: nil, players: [])}

  def handle_event("kick", %{"account" => account}, socket) do
    with {account_id, ""} <- Integer.parse(account),
         :ok <- Portal.kick_player(account_id, "Kicked by administrator") do
      Authorization.log_action(socket.assigns.current_account, "server.kick_player", "account", account_id, %{})
      {:noreply, socket |> put_flash(:info, "Player kicked") |> refresh()}
    else
      {:error, :not_online} -> {:noreply, put_flash(socket, :error, "Player is not online")}
      _ -> {:noreply, socket}
    end
  end
end
