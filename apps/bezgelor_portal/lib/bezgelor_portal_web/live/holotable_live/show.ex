defmodule BezgelorPortalWeb.HolotableLive.Show do
  @moduledoc """
  One instance on its maps: a level at a time, the server's spawns, doors and
  objectives as layers, and the details of the one selected. The `Holotable`
  JavaScript hook pans and zooms; everything else is rendered here.
  """
  use BezgelorPortalWeb, :live_view

  alias BezgelorPortal.Holotable

  @layers [spawn: "Spawns", door: "Doors", objective: "Objectives"]

  @impl true
  def mount(%{"slug" => slug}, _session, socket) do
    case Holotable.page(slug) do
      {:ok, page} ->
        {:ok,
         assign(socket,
           page_title: "Holotable: #{page.name}",
           page: page,
           layers: MapSet.new(Keyword.keys(@layers)),
           selected: nil,
           level: nil
         )}

      :error ->
        {:ok,
         socket
         |> put_flash(:error, "Holotable has no map for that.")
         |> push_navigate(to: ~p"/holotable")}
    end
  end

  @impl true
  def handle_params(params, _uri, %{assigns: %{page: page}} = socket) do
    level =
      Enum.find(page.levels, &(to_string(&1.id) == params["level"])) || List.first(page.levels)

    {:noreply, assign(socket, level: level)}
  end

  def handle_params(_params, _uri, socket), do: {:noreply, socket}

  @impl true
  def handle_event("layer", %{"layer" => name}, socket) do
    case Enum.find(Keyword.keys(@layers), &(Atom.to_string(&1) == name)) do
      nil ->
        {:noreply, socket}

      layer ->
        layers = socket.assigns.layers

        layers =
          if layer in layers, do: MapSet.delete(layers, layer), else: MapSet.put(layers, layer)

        {:noreply, assign(socket, layers: layers)}
    end
  end

  def handle_event("select", %{"key" => key}, socket) do
    %{page: page, level: level} = socket.assigns

    case Enum.find(page.items, &(&1.key == key)) do
      nil ->
        {:noreply, socket}

      item ->
        socket = assign(socket, selected: item)

        # An objective chosen from the list may be on another level: go there.
        if item.level_id && level && item.level_id != level.id,
          do:
            {:noreply,
             push_patch(socket, to: ~p"/holotable/#{page.slug}?#{%{level: item.level_id}}")},
          else: {:noreply, socket}
    end
  end

  def handle_event("close", _params, socket), do: {:noreply, assign(socket, selected: nil)}

  @impl true
  def render(assigns) do
    assigns =
      assign(assigns,
        layer_names: @layers,
        shown: shown(assigns.page, assigns.level, assigns.layers),
        unknown: unknown(assigns.page, assigns.level)
      )

    ~H"""
    <div class="ht-page space-y-3">
      <div class="flex flex-wrap items-baseline justify-between gap-2">
        <h1 class="text-2xl font-bold">{@page.name}</h1>
        <.link navigate={~p"/holotable"} class="link">All instances</.link>
      </div>

      <nav
        :if={length(@page.levels) > 1}
        id="ht-levels"
        aria-label="Map levels"
        class="flex flex-wrap gap-1"
      >
        <.link
          :for={level <- @page.levels}
          patch={~p"/holotable/#{@page.slug}?#{%{level: level.id}}"}
          class={["btn btn-xs", if(@level.id == level.id, do: "btn-primary", else: "btn-ghost")]}
          aria-current={if @level.id == level.id, do: "true"}
        >
          {level.name}
        </.link>
      </nav>

      <div class="flex flex-wrap items-center gap-x-4 gap-y-2 text-sm">
        <label :for={{layer, label} <- @layer_names} class="flex items-center gap-1">
          <input
            type="checkbox"
            class="checkbox checkbox-xs"
            id={"ht-layer-#{layer}"}
            checked={layer in @layers}
            phx-click="layer"
            phx-value-layer={layer}
          />
          {label}
        </label>
        <ul id="ht-legend" class="flex flex-wrap gap-x-3 gap-y-1 text-base-content/70">
          <li><span class="ht-key ht-boss"></span> boss</li>
          <li><span class="ht-key ht-miniboss"></span> miniboss</li>
          <li><span class="ht-key ht-spawn"></span> other creature</li>
          <li><span class="ht-key ht-door"></span> door</li>
          <li><span class="ht-key ht-objective"></span> objective</li>
          <li>dashed edge: our guess</li>
          <li>faded: level unknown</li>
        </ul>
      </div>

      <div class="grid gap-4 lg:grid-cols-[minmax(0,1fr)_22rem]">
        <div class="space-y-2">
          <p :if={@level && !@level.image?} id="ht-no-image" class="alert alert-warning text-sm">
            This level's map image has not been extracted on this server
            (<code>tools/extract/extract_maps.py</code>). Positions are drawn on a plain grid.
          </p>
          <p :if={!@level} id="ht-no-level" class="alert alert-warning text-sm">
            The client has no map for this instance.
          </p>

          <div :if={@level} id="ht-map" class="ht-map" phx-hook="Holotable" data-level={@level.id}>
            <div class={["ht-stage", !@level.image? && "ht-grid"]} data-ht-stage>
              <img
                :if={@level.image?}
                src={~p"/holotable/maps/#{@level.folder <> ".png"}"}
                alt={"Map of #{@level.name}"}
                draggable="false"
              />
              <button
                :for={item <- @shown}
                type="button"
                class={[
                  "ht-item",
                  marker_class(item),
                  item.provenance == "guess" && "ht-guess",
                  item.unknown_level && "ht-unknown",
                  @selected && @selected.key == item.key && "ht-selected"
                ]}
                style={"left:#{percent(item.u)}%;top:#{percent(item.v)}%"}
                title={item.name}
                aria-label={item.name}
                phx-click="select"
                phx-value-key={item.key}
              >
              </button>
            </div>
            <button type="button" class="btn btn-xs ht-reset" data-ht-reset>Reset view</button>
          </div>

          <p :if={@level} id="ht-count" class="text-sm text-base-content/70">
            {length(@shown)} shown on {@level.name}<span :if={@unknown > 0}>; {@unknown} of this map's are here
              because their level is unknown</span>. Scroll or pinch to zoom, drag to move.
          </p>
        </div>

        <aside class="space-y-4">
          <section id="ht-detail" class="card card-border bg-base-200">
            <div class="card-body p-4 text-sm">
              <p :if={!@selected} class="text-base-content/70">
                Select something on the map to see what it is.
              </p>
              <div :if={@selected} class="space-y-2">
                <div class="flex justify-between gap-2">
                  <h2 class="font-semibold">{@selected.name}</h2>
                  <button
                    type="button"
                    class="btn btn-ghost btn-xs"
                    phx-click="close"
                    aria-label="Close details"
                  >
                    ✕
                  </button>
                </div>
                <dl class="grid grid-cols-[auto_1fr] gap-x-3 gap-y-0.5">
                  <dt class="text-base-content/70">What</dt>
                  <dd>{what(@selected)}</dd>
                  <%= for {label, id} <- @selected.creature_ids do %>
                    <dt class="text-base-content/70">{label}</dt>
                    <dd>{id}</dd>
                  <% end %>
                  <dt class="text-base-content/70">Position</dt>
                  <dd class="tabular-nums">{Enum.join(@selected.position, ", ")}</dd>
                  <%= for {label, value} <- @selected.facts do %>
                    <dt class="text-base-content/70">{label}</dt>
                    <dd class="break-words">{value}</dd>
                  <% end %>
                  <dt class="text-base-content/70">How sure</dt>
                  <dd>{sure(@selected.provenance)}</dd>
                </dl>
                <p :if={@selected.unknown_level} class="text-warning">Its map level is unknown.</p>
                <p :if={@selected.basis} class="break-words text-base-content/70">
                  {@selected.basis}
                </p>
              </div>
            </div>
          </section>

          <section :if={@page.objectives != []} id="ht-objectives">
            <h2 class="font-semibold">Objectives</h2>
            <ul class="max-h-96 overflow-y-auto text-sm">
              <li :for={objective <- @page.objectives} class="border-b border-base-300 py-1">
                <button
                  :if={objective.position}
                  type="button"
                  class="link text-left"
                  phx-click="select"
                  phx-value-key={objective.key}
                >
                  {objective.text}
                </button>
                <span :if={!objective.position}>
                  {objective.text} <span class="text-base-content/50">(no position)</span>
                </span>
              </li>
            </ul>
          </section>
        </aside>
      </div>
    </div>
    """
  end

  defp shown(_page, nil, _layers), do: []

  defp shown(page, level, layers),
    do: Enum.filter(page.items, &(&1.level_id == level.id and &1.kind in layers))

  defp unknown(_page, nil), do: 0

  defp unknown(page, level),
    do: Enum.count(page.items, &(&1.level_id == level.id and &1.unknown_level))

  defp marker_class(%{kind: :spawn, role: role}) when role in ["boss", "miniboss"],
    do: "ht-#{role}"

  defp marker_class(%{kind: kind}), do: "ht-#{kind}"

  # Three decimals of a percent is 2 mm on the widest map.
  defp percent(fraction), do: Float.round(fraction * 100, 3)

  defp what(%{kind: :spawn, role: nil}), do: "Spawn"
  defp what(%{kind: :spawn, role: role}), do: "Spawn (#{role})"
  defp what(%{kind: :door}), do: "Door"
  defp what(%{kind: :objective}), do: "Objective"

  defp sure("reference"), do: "reference: taken from a retail source"
  defp sure("derived"), do: "derived: worked out from client data"
  defp sure("guess"), do: "guess: our own placement"
  defp sure(_), do: "not stated"
end
