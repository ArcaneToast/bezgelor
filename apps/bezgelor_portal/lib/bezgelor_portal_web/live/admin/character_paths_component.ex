defmodule BezgelorPortalWeb.Admin.CharacterPathsComponent do
  @moduledoc """
  The Paths tab of a character's page (`BezgelorWorld.Path.Admin`): the
  active path, each path's level and XP, and every mission of the active
  path's episodes with its state and progress (`x/needed`), type and
  `/c teleport location` target.

  **Admin** (`characters.manage_paths`): complete or reset a mission. An
  online character is changed in its zone (its client is told at once), an
  offline one's stored progress is edited. Both are audited
  (`character.path_mission_complete`, `character.path_mission_reset`).
  """
  use BezgelorPortalWeb, :live_component

  alias BezgelorDb.Authorization
  alias BezgelorWorld.Path.Admin

  @permission "characters.manage_paths"

  @impl true
  def update(assigns, socket) do
    socket =
      socket
      |> assign(assigns)
      |> assign_new(:viewer, fn -> :admin end)
      |> assign_new(:notice, fn -> nil end)

    {:ok, load(socket)}
  end

  defp load(socket) do
    case Admin.view(socket.assigns.character.id) do
      {:ok, view} -> assign(socket, view: view)
      {:error, _} -> assign(socket, view: nil)
    end
  end

  defp can_modify?(assigns), do: assigns.viewer == :admin and @permission in assigns.permissions

  @impl true
  def render(assigns) do
    assigns = assign(assigns, :can_modify, can_modify?(assigns))

    ~H"""
    <div id="paths" class="space-y-4">
      <p :if={@view == nil} class="text-base-content/50">No path data.</p>

      <div :if={@view} class="space-y-4">
        <div :if={@viewer == :admin} class="flex flex-wrap items-center gap-3 text-sm">
          <span :if={@view.online?} class="badge badge-success">
            Online: changes reach the client now
          </span>
          <span :if={not @view.online?} class="badge badge-ghost">
            Offline: stored progress is edited
          </span>
          <span :if={not @can_modify} class="badge badge-warning">
            Read only (needs characters.manage_paths)
          </span>
        </div>

        <div
          :if={@notice}
          id="paths-notice"
          class={"alert #{if elem(@notice, 0) == :info, do: "alert-success", else: "alert-error"} py-2"}
        >
          {elem(@notice, 1)}
        </div>

        <div class="stats shadow">
          <div :for={l <- @view.levels} class="stat" id={"path-level-#{l.path}"}>
            <div class="stat-title">
              {l.name}
              <span :if={l.path == @view.active} class="badge badge-primary badge-sm">active</span>
              <span :if={not l.unlocked} class="badge badge-ghost badge-sm">locked</span>
            </div>
            <div class="stat-value text-2xl">Level {l.level}</div>
            <div class="stat-desc">{l.xp} XP</div>
          </div>
        </div>

        <p :if={@view.missions == []} class="text-base-content/50" id="paths-no-missions">
          No missions yet: the character has no episode or progress for its active path.
        </p>

        <div :if={@view.missions != []} class="overflow-x-auto">
          <table class="table table-sm" id="path-missions">
            <thead>
              <tr>
                <th>Mission</th>
                <th>Type</th>
                <th>Episode</th>
                <th>State</th>
                <th>Teleport</th>
                <th :if={@can_modify}></th>
              </tr>
            </thead>
            <tbody>
              <tr :for={m <- @view.missions} id={"path-mission-#{m.id}"}>
                <td>{m.name} <span class="text-base-content/50">#{m.id}</span></td>
                <td>{m.type_name}</td>
                <td>{m.episode_name}</td>
                <td>
                  <span :if={m.completed} class="badge badge-success badge-sm">complete</span>
                  <span :if={not m.completed}>{state_text(m)}</span>
                </td>
                <td class="font-mono text-xs">
                  {if m.location > 0, do: "/c teleport location #{m.location}", else: "-"}
                </td>
                <td :if={@can_modify} class="text-right whitespace-nowrap">
                  <button
                    :if={not m.completed}
                    type="button"
                    class="btn btn-outline btn-xs"
                    phx-click="complete"
                    phx-value-id={m.id}
                    phx-target={@myself}
                  >
                    Complete
                  </button>
                  <button
                    type="button"
                    class="btn btn-ghost btn-xs"
                    phx-click="reset"
                    phx-value-id={m.id}
                    phx-target={@myself}
                    data-confirm="Reset this mission's progress?"
                  >
                    Reset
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

  defp state_text(%{style: :flag}), do: "open"
  defp state_text(%{progress: p, needed: n}), do: "#{p}/#{n}"

  @impl true
  def handle_event(op, %{"id" => id}, socket) when op in ["complete", "reset"] do
    with true <- can_modify?(socket.assigns),
         {mission, ""} <- Integer.parse(id) do
      character = socket.assigns.character
      fun = if op == "complete", do: &Admin.complete/2, else: &Admin.reset/2

      case fun.(character.id, mission) do
        :ok ->
          Authorization.log_action(
            socket.assigns.admin,
            "character.path_mission_" <> op,
            "character",
            character.id,
            %{
              mission_id: mission,
              online: socket.assigns.view && socket.assigns.view.online?
            }
          )

          done =
            if op == "complete",
              do: "Mission #{mission} completed",
              else: "Mission #{mission} reset"

          {:noreply, socket |> load() |> assign(notice: {:info, done})}

        {:error, reason} ->
          {:noreply, assign(socket, notice: {:error, "Refused: #{inspect(reason)}"})}
      end
    else
      false -> {:noreply, assign(socket, notice: {:error, "You may not change this"})}
      _ -> {:noreply, assign(socket, notice: {:error, "Invalid mission"})}
    end
  end
end
