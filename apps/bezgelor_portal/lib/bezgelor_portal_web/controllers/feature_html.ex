defmodule BezgelorPortalWeb.FeatureHTML do
  @moduledoc """
  This module contains pages rendered by FeatureController.
  """
  use BezgelorPortalWeb, :html

  embed_templates "feature_html/*"

  @doc "One race: its blurb and the classes the game's creation table allows."
  attr :race, :map, required: true

  def race_card(assigns) do
    assigns = assign(assigns, :shown, if(assigns.race.all_classes?, do: ["All Classes"], else: assigns.race.classes))

    ~H"""
    <div class="card-gaming p-6" id={"race-#{String.downcase(@race.name)}"}>
      <div class="flex items-start gap-4">
        <div
          class={["w-20 h-20 rounded-lg flex items-center justify-center text-4xl shrink-0", @race.box_class]}
          aria-hidden="true"
        >
          {@race.emoji}
        </div>
        <div>
          <h3 class={["text-xl font-bold mb-2", @race.text_class]}>{@race.name}</h3>
          <p class="text-white/70 text-sm mb-3">{@race.blurb}</p>
          <ul class="flex flex-wrap gap-2" aria-label={"Classes for #{@race.name}"}>
            <li :for={class <- @shown} class="race-class text-xs px-2 py-1 rounded bg-white/10 text-white/70">
              {class}
            </li>
          </ul>
        </div>
      </div>
    </div>
    """
  end

  @doc "A grid of built instances, each with its fidelity level linking to the Workshop."
  attr :instances, :list, required: true

  def instance_grid(assigns) do
    ~H"""
    <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
      <div :for={inst <- @instances} id={"instance-#{inst.slug}"} class="p-4 rounded bg-white/5">
        <h3 class="font-bold text-[var(--gaming-cyan)] mb-1">{inst.name}</h3>
        <p class="text-white/50 text-sm">
          <a href="/community/docs/instance-testing" class="underline">Level {inst.level}</a>
          <span :if={inst.entry_level}> • for level {inst.entry_level}</span>
          <span :if={inst.encounters}> • {inst.encounters} {if inst.encounters == 1, do: "encounter", else: "encounters"}</span>
        </p>
        <p class="text-white/50 text-sm mt-1">{inst.notes}</p>
      </div>
    </div>
    """
  end
end
