defmodule BezgelorPortalWeb.HolotableLive.Index do
  @moduledoc "Holotable's front page: the instances with a map (`docs/design/holotable.md`)."
  use BezgelorPortalWeb, :live_view

  alias BezgelorPortal.Holotable

  @headings [
    dungeon: "Dungeons",
    raid: "Raids",
    adventure: "Adventures",
    expedition: "Expeditions"
  ]

  @impl true
  def mount(_params, _session, socket) do
    instances = Enum.group_by(Holotable.instances(), & &1.kind)
    groups = for {kind, heading} <- @headings, list = instances[kind], do: {heading, list}
    {:ok, assign(socket, page_title: "Holotable", groups: groups)}
  end

  @impl true
  def render(assigns) do
    ~H"""
    <div id="ht-index" class="ht-page space-y-6" phx-hook="HolotableDrafts">
      <div>
        <h1 class="text-2xl font-bold">Holotable</h1>
        <p class="italic text-base-content/70">
          Little thing called cartography, people. Look into it.
        </p>
        <p class="mt-2">
          Every instance on the game's own maps, with what this server places there: creatures, doors and
          objectives, and how sure we are of each. Change what is wrong, say how you know, and propose it as a
          pull request.
        </p>
      </div>

      <section :for={{heading, instances} <- @groups} class="space-y-2">
        <h2 class="text-lg font-semibold">{heading}</h2>
        <ul class="grid gap-3 sm:grid-cols-2 lg:grid-cols-3">
          <li :for={instance <- instances}>
            <.link
              navigate={~p"/holotable/#{instance.slug}"}
              class="card card-border bg-base-200 hover:bg-base-300"
            >
              <div class="card-body p-4">
                <span class="font-medium">
                  {instance.name}
                  <span class="badge badge-sm badge-success" data-ht-draft={instance.slug} hidden>
                    draft here
                  </span>
                </span>
                <span class="text-sm text-base-content/70">
                  {count(instance.levels, "map level")}, {count(instance.spawns, "spawn")}
                </span>
              </div>
            </.link>
          </li>
        </ul>
      </section>
    </div>
    """
  end

  defp count(1, noun), do: "1 #{noun}"
  defp count(n, noun), do: "#{n} #{noun}s"
end
