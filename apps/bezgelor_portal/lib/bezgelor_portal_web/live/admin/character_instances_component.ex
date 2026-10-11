defmodule BezgelorPortalWeb.Admin.CharacterInstancesComponent do
  @moduledoc """
  The instances tab of a character's page (instanced maps, F4,
  `BezgelorWorld.Instances`): the instance it is in (or logged out in), its
  return location, and its lockouts (saved instances until the reset, with
  the encounters defeated), as `/raidinfo` shows them.

  **Admin** (`viewer: :admin`): remove a lockout (`instances.reset_lockouts`,
  audited as `character.lockout_reset`).

  **Player** (`viewer: :player`): the same, read only.
  """
  use BezgelorPortalWeb, :live_component

  alias BezgelorDb.Authorization
  alias BezgelorWorld.Portal

  @permission "instances.reset_lockouts"

  @impl true
  def update(assigns, socket) do
    socket =
      socket
      |> assign(assigns)
      |> assign_new(:viewer, fn -> :admin end)
      |> assign_new(:notice, fn -> nil end)

    {:ok, assign(socket, data: Portal.character_instances(socket.assigns.character.id))}
  end

  @impl true
  def render(assigns) do
    assigns =
      assign(assigns,
        can_reset: assigns.viewer == :admin and @permission in assigns.permissions,
        permission: @permission
      )

    ~H"""
    <div id="character-instances" class="space-y-4">
      <div :if={@notice} id="instances-notice" class="alert alert-info py-2">{@notice}</div>

      <div class="text-sm space-y-1">
        <p :if={@data.current}>
          In <span class="font-semibold">{@data.current.world_name}</span>
          instance {elem(@data.current.key, 1)} ({@data.current.kind}).
        </p>
        <p :if={!@data.current}>Not in an instance.</p>
        <p :if={@data.return}>
          Returns to world {@data.return.world_id} at {Enum.map_join(@data.return.position, ", ", &Float.round(&1, 1))}
          <span :if={@data.return.logged_out_in}>
            (logged out in instance {elem(@data.return.logged_out_in, 0)}/{elem(@data.return.logged_out_in, 1)})
          </span>
        </p>
      </div>

      <h3 class="font-semibold">Lockouts</h3>
      <p :if={@data.lockouts == []} class="text-base-content/50">No lockouts</p>
      <table :if={@data.lockouts != []} id="lockouts" class="table table-sm">
        <thead>
          <tr>
            <th>World</th>
            <th>Difficulty</th>
            <th>Saved instance</th>
            <th>Encounters defeated</th>
            <th>Resets</th>
            <th :if={@can_reset}></th>
          </tr>
        </thead>
        <tbody>
          <tr :for={l <- @data.lockouts} id={"lockout-#{l.world_id}-#{l.difficulty}"}>
            <td>{l.world_name} <span class="text-base-content/50">({l.world_id})</span></td>
            <td>{if l.difficulty == 1, do: "Veteran", else: "Normal"}{if l.prime_level > 0, do: " (prime #{l.prime_level})"}</td>
            <td>{l.instance_id}</td>
            <td>{Enum.join(l.encounters, ", ")}</td>
            <td>{Calendar.strftime(l.expires_at, "%Y-%m-%d %H:%M UTC")}</td>
            <td :if={@can_reset}>
              <button
                type="button"
                class="btn btn-ghost btn-xs text-error"
                phx-click="reset_lockout"
                phx-target={@myself}
                phx-value-world={l.world_id}
                phx-value-difficulty={l.difficulty}
                data-confirm="Remove this lockout?"
              >
                Reset
              </button>
            </td>
          </tr>
        </tbody>
      </table>
      <p :if={@viewer == :admin and not @can_reset and @data.lockouts != []} class="text-sm text-base-content/50">
        Read only (needs {@permission})
      </p>
    </div>
    """
  end

  @impl true
  def handle_event("reset_lockout", %{"world" => world, "difficulty" => difficulty}, socket) do
    cid = socket.assigns.character.id

    with true <- socket.assigns.viewer == :admin and @permission in socket.assigns.permissions,
         {world_id, ""} <- Integer.parse(world),
         {diff, ""} <- Integer.parse(difficulty),
         {:ok, n} <- Portal.reset_lockout(cid, world_id, diff) do
      Authorization.log_action(socket.assigns.admin, "character.lockout_reset", "character", cid, %{
        world_id: world_id,
        difficulty: diff
      })

      {:noreply, assign(socket, notice: "#{n} lockout(s) removed", data: Portal.character_instances(cid))}
    else
      _ -> {:noreply, assign(socket, notice: "Lockout not removed")}
    end
  end
end
