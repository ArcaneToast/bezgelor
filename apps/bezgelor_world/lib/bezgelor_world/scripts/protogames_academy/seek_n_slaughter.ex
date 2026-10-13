defmodule BezgelorWorld.Scripts.ProtogamesAcademy.SeekNSlaughter do
  @moduledoc """
  Seek-N-Slaughter (objective 4497; Creature2 67668 / 71203): the encounter block in
  `protogames-academy.json` (Barrage, the Homing Missile circle, the Bomb-O-Tron spawns) plus the
  interrupt armor of Barrage. Research: `docs/dungeons/protogames-academy.md`,
  `docs/research/2026-10-12-protogames-academy.md`.

    * **Barrage** (8 s cast aimed at the tank; veteran 4.5 s channel): the walkthrough gives him interrupt
      armor 2 and says he "is only interruptable during Barrage". The module opens 2 points of armor when
      the cast begins and closes them when it ends or is interrupted (the same shape as Octog's Shred in
      Skullcano); an interrupt that gets through cancels it.
    * **Bomb-O-Tron** (`protogames-academy.json`, trash kit): explodes 20 s after it appears unless it is
      killed (a 200 m circle, knockdown); challenge 4517 is lost when one does.
  """
  use BezgelorWorld.Script.Encounter

  alias BezgelorWorld.Script.Encounter

  @barrage [76_262, 81_647]

  @impl true
  def on_load(ctx), do: Encounter.chain(super(ctx), ctx, fn ctx -> {[], Map.put(state(ctx), :barrage, false)} end)

  @impl true
  def on_timer({:ability, index} = name, data, ctx) do
    ability = Enum.at(args(ctx).abilities, index)
    result = super(name, data, ctx)

    if ability && ability.name == "Barrage" && Enum.any?(actions_of(result), &match?({:cast, :self, id, _} when id in @barrage, &1)) do
      armor = args(ctx).extra["barrage_armor"] || 2
      ms = args(ctx).extra["barrage_ms"] || 8_200

      Encounter.chain(result, ctx, fn ctx ->
        {[{:set_interrupt_armor, :self, armor}, {:timer, :barrage_end, ms}], %{state(ctx) | barrage: true}}
      end)
    else
      result
    end
  end

  def on_timer(:barrage_end, _data, ctx), do: {[{:set_interrupt_armor, :self, -1}], %{state(ctx) | barrage: false}}
  def on_timer(name, data, ctx), do: super(name, data, ctx)

  @impl true
  def on_interrupted(spell4_ids, ctx) do
    if state(ctx).barrage and Enum.any?(spell4_ids, &(&1 in @barrage)) do
      Bezgelor.Events.emit(:encounter_mechanic, %{character_id: nil, name: args(ctx).name, mechanic: "barrage", outcome: "interrupted"})
      {[{:cancel_timer, :barrage_end}, {:set_interrupt_armor, :self, -1}], %{state(ctx) | barrage: false}}
    else
      :ok
    end
  end

  @impl true
  def on_evade(ctx), do: Encounter.chain(super(ctx), ctx, fn ctx -> {[], %{state(ctx) | barrage: false}} end)

  @impl true
  def on_death(killer, ctx), do: Encounter.chain(super(killer, ctx), ctx, fn ctx -> {[], %{state(ctx) | barrage: false}} end)

  defp actions_of({actions, _state}) when is_list(actions), do: actions
  defp actions_of(actions) when is_list(actions), do: actions
  defp actions_of(_), do: []
end
