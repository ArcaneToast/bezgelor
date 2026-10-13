defmodule BezgelorWorld.Scripts.ProtogamesAcademy.Invulnotron do
  @moduledoc """
  Invulnotron (objective 4342; Creature2 67475 / 71082): the encounter block in
  `protogames-academy.json` (health, phases, veteran extras) plus the Shield and Destroy cycle
  (`Scripts.ProtogamesAcademy.Cycle`). Research: `docs/dungeons/protogames-academy.md`,
  `docs/research/2026-10-12-protogames-academy.md`.

    * every health phase (100, 75, 50, 25%) starts a cycle: he shields himself (untouchable) and
      casts Shield and Destroy (30 s; veteran 25 s) with 3 points of interrupt armor, so the
      fourth interrupt gets through (4 interrupts since the 2016-03-30 patch; the cycle's
      variant follows the guide: knockdown, then tether, then disarm, then the basic cast);
    * the tether and the disarm are put on every player when the cast begins and end after
      4 / 5 s (the client's "destroy your tether" and "collect your weapon" actions are not
      modelled);
    * an interrupt that gets through cancels the cast, drops the shield and gives the
      10 s Moment of Opportunity (76107); a cast that completes hurts everyone (60%, then
      all of it) and he casts again 5 s later (the patch: "more than one chance").

  Signals to the map script: `boss_engaged` / `boss_reset` / `boss_down` (the JSON's) and
  `shield_failed` (challenge 4437).
  """
  use BezgelorWorld.Script.Encounter

  alias BezgelorWorld.Script.Encounter
  alias BezgelorWorld.Scripts.ProtogamesAcademy.Cycle

  @impl true
  def on_load(ctx), do: Encounter.chain(super(ctx), ctx, fn ctx -> {[], Map.merge(state(ctx), Cycle.fresh())} end)

  @impl true
  def on_enter_combat(target, ctx), do: Encounter.chain(super(target, ctx), ctx, &Cycle.schedule(&1, :first))

  @impl true
  def on_damaged(attacker, amount, ctx), do: Encounter.chain(super(attacker, amount, ctx), ctx, &Cycle.schedule(&1, :phase))

  @impl true
  def on_timer(:cycle_begin, _data, ctx), do: Cycle.begin(ctx)
  def on_timer(:cycle_end, _data, ctx), do: Cycle.finish(ctx)
  def on_timer(:cycle_release, _data, ctx), do: Cycle.release(ctx)
  def on_timer(name, data, ctx), do: super(name, data, ctx)

  @impl true
  def on_interrupted(spell4_ids, ctx), do: Cycle.interrupted(ctx, spell4_ids)

  @impl true
  def on_evade(ctx), do: Encounter.chain(super(ctx), ctx, &Cycle.reset/1)

  @impl true
  def on_death(killer, ctx), do: Encounter.chain(super(killer, ctx), ctx, &Cycle.reset/1)
end
