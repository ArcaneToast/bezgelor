defmodule BezgelorPortalWeb.Admin.CharacterHousingComponent do
  @moduledoc """
  The Housing tab of a character's page (`BezgelorWorld.Housing`): the
  character's residence, its privacy, decor counts, plugs and neighbours.
  Admins (`viewer: :admin`) get a link to the residence's admin page; players
  (`viewer: :player`) see their own summary, read only.
  """
  use BezgelorPortalWeb, :live_component

  alias BezgelorWorld.Portal

  @impl true
  def update(assigns, socket) do
    socket = socket |> assign(assigns) |> assign_new(:viewer, fn -> :admin end)
    {:ok, assign(socket, residence: Portal.character_residence(socket.assigns.character.id))}
  end

  @impl true
  def render(assigns) do
    ~H"""
    <div id="character-housing" class="space-y-3">
      <p :if={!@residence} class="text-base-content/50">
        No residence yet (characters get one at level 14).
      </p>
      <div :if={@residence} class="space-y-2 text-sm">
        <p>
          <span class="font-semibold" id="housing-name">{@residence.name}</span>
          <span class="badge badge-sm">{@residence.privacy}</span>
          <.link
            :if={@viewer == :admin}
            navigate={~p"/admin/housing/#{@residence.id}"}
            class="link ml-2"
          >
            Manage
          </.link>
        </p>
        <p id="housing-decor">{@residence.placed} decor placed, {@residence.crated} in the crate</p>
        <p>
          Plugs: {@residence.plots
          |> Enum.filter(&(&1.plug_item_id > 0))
          |> Enum.map_join(", ", &"plot #{&1.index}: #{&1.plug_name}")}
        </p>
        <p :if={@residence.neighbours != []} id="housing-neighbours">
          Neighbours: {Enum.map_join(
            @residence.neighbours,
            ", ",
            &"#{&1.name}#{if &1.permission == 1, do: " (roommate)"}"
          )}
        </p>
        <p :if={@residence.neighbours == []}>No neighbours</p>
      </div>
    </div>
    """
  end
end
