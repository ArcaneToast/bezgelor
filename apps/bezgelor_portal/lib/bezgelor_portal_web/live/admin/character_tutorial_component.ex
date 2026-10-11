defmodule BezgelorPortalWeb.Admin.CharacterTutorialComponent do
  @moduledoc """
  The New Player Experience tab of a character's page
  (`BezgelorWorld.Tutorial.Admin`): the tutorial chain's quests for the
  character's faction with their state and objectives, where the character is.

  **Admin** (`viewer: :admin`, permission `characters.manage_tutorial`):
  **Skip** (the race's Veteran start, level 3, the tutorial quests completed)
  and **Reset** (the tutorial quests forgotten, back to the cryo bay). Both
  kick an online character first. Audited as `character.npe_skip` and
  `character.npe_reset`.

  **Player** (`viewer: :player`): the progress, read only.
  """
  use BezgelorPortalWeb, :live_component

  alias BezgelorDb.Authorization
  alias BezgelorWorld.Portal

  @permission "characters.manage_tutorial"

  @impl true
  def update(assigns, socket) do
    socket =
      socket
      |> assign(assigns)
      |> assign_new(:viewer, fn -> :admin end)
      |> assign_new(:permissions, fn -> [] end)
      |> assign_new(:notice, fn -> nil end)

    {:ok, assign(socket, progress: Portal.tutorial_progress(socket.assigns.character))}
  end

  @impl true
  def render(assigns) do
    assigns = assign(assigns, can_manage: assigns.viewer == :admin and @permission in assigns.permissions, permission: @permission)

    ~H"""
    <div id="character-npe" class="space-y-4">
      <div :if={@notice} id="npe-notice" class="alert alert-info py-2">{@notice}</div>

      <div class="text-sm space-y-1">
        <p id="npe-summary">
          <span :if={@progress.finished?} class="badge badge-success">Finished</span>
          <span :if={!@progress.finished? and @progress.current} class="badge badge-info">
            Current step: {@progress.current.title}
          </span>
          <span :if={@progress.steps == []} class="text-base-content/50">No tutorial data</span>
          <span class="ml-2 text-base-content/70">{String.capitalize(@progress.faction)} chain</span>
          <span :if={@progress.in_tutorial?} class="badge badge-ghost ml-2">In the tutorial (world 3460)</span>
          <span :if={@progress.online?} class="badge badge-warning ml-2">Online</span>
        </p>
      </div>

      <table id="npe-steps" class="table table-sm">
        <thead>
          <tr>
            <th>#</th>
            <th>Quest</th>
            <th>State</th>
            <th>Objectives</th>
          </tr>
        </thead>
        <tbody>
          <tr :for={{step, i} <- Enum.with_index(@progress.steps, 1)} id={"npe-step-#{step.quest_id}"}>
            <td>{i}</td>
            <td>{step.title} <span class="text-base-content/50">({step.quest_id})</span></td>
            <td>{state_label(step.state)}</td>
            <td>{step.done} / {step.total}</td>
          </tr>
        </tbody>
      </table>

      <div :if={@can_manage} class="flex gap-2">
        <button
          id="npe-skip"
          type="button"
          class="btn btn-sm btn-primary"
          phx-click="skip"
          phx-target={@myself}
          data-confirm="Skip the tutorial? The character goes to its Veteran start at level 3 (kicked if online)."
        >
          Skip tutorial
        </button>
        <button
          id="npe-reset"
          type="button"
          class="btn btn-sm btn-outline btn-error"
          phx-click="reset"
          phx-target={@myself}
          data-confirm="Reset the tutorial? Its quests are forgotten and the character goes back to the cryo bay (kicked if online)."
        >
          Reset tutorial
        </button>
      </div>
      <p :if={@viewer == :admin and not @can_manage} class="text-sm text-base-content/50">
        Read only (needs {@permission})
      </p>
    </div>
    """
  end

  @impl true
  def handle_event(action, _params, socket) when action in ["skip", "reset"] do
    character = socket.assigns.character

    if socket.assigns.viewer == :admin and @permission in socket.assigns.permissions do
      result = if action == "skip", do: Portal.skip_tutorial(character.id), else: Portal.reset_tutorial(character.id)

      case result do
        {:ok, details} ->
          Authorization.log_action(socket.assigns.admin, "character.npe_#{action}", "character", character.id, details)
          character = BezgelorDb.Characters.get_character(character.id) || character
          notice = if action == "skip", do: "Tutorial skipped", else: "Tutorial reset"

          {:noreply, assign(socket, character: character, notice: notice, progress: Portal.tutorial_progress(character))}

        {:error, reason} ->
          {:noreply, assign(socket, notice: "Not done: #{inspect(reason)}")}
      end
    else
      {:noreply, assign(socket, notice: "Not allowed")}
    end
  end

  defp state_label(nil), do: "-"
  defp state_label(:accepted), do: "In progress"
  defp state_label(:achieved), do: "Ready to turn in"
  defp state_label(:completed), do: "Completed"
  defp state_label(other), do: to_string(other)
end
