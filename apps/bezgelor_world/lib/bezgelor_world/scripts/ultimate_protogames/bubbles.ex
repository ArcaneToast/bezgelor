defmodule BezgelorWorld.Scripts.UltimateProtogames.Bubbles do
  @moduledoc """
  Bubbles (Creature2 62010, the Squirg Gorganoth of the Squirgnasium): the encounter block in `ultimate-protogames.json`
  (Squirg Toss, Pulverize) plus the **Ink Shield** and the ground pounds. Research: `docs/dungeons/ultimate-protogames.md`,
  `docs/research/2026-10-12-ultimate-protogames.md`.

    * **Pulverize** (72140) is a 15 s cast with one point of interrupt armor (`Boss`, `extra.armored`); an interrupt
      gives the 4 s Moment of Opportunity (76675); a cast that completes starts the **pounds** (72142, one every 0.9 s
      for 15, each on a random player: the ability "Pound" of the data, started by the module);
    * the **Ink Shield** at 66% and 33% (`extra.ink`): he is untouchable while his squirglings (Squirg Bombers, 62371)
      live or the shield's time runs out; killing the last gives him the Moment of Opportunity. The retail Call of the
      Squirg (72196, a 55 s channel) is not cast: a script cannot cancel a cast, and the channel would hold him.
  """
  use BezgelorWorld.Scripts.UltimateProtogames.Boss

  alias BezgelorWorld.Script.{Context, Encounter}
  alias BezgelorWorld.Scripts.UltimateProtogames.Boss

  @moo 76_675

  @impl true
  def on_load(ctx), do: Encounter.chain(Boss.on_load(ctx), ctx, fn ctx -> {[], Map.merge(state(ctx), %{ink: nil})} end)

  @impl true
  def on_damaged(attacker, amount, ctx) do
    before = state(ctx).phase
    result = Boss.on_damaged(attacker, amount, ctx)

    Encounter.chain(result, ctx, fn ctx ->
      s = state(ctx)
      ink = ink(ctx)

      if s.phase != before and s.phase in (ink["phases"] || []) and s.ink == nil, do: begin_ink(ctx, s, ink), else: :ok
    end)
  end

  defp begin_ink(ctx, s, ink) do
    Bezgelor.Events.emit(:encounter_mechanic, %{character_id: nil, name: args(ctx).name, mechanic: "ink shield", outcome: "up"})

    {[
       {:set_flags, :self, %{invulnerable: true}},
       {:spawn, ink["squirglings"], {:around, :self, 12.0}, [tag: "squirglings", count: ink["count"] || 4, faction: 1322, level: 50, aggro: true]},
       {:yell, :self, "Squirglings, to me!"},
       {:timer, :ink_end, ink["shield_ms"] || 40_000}
     ], %{s | ink: %{since: now(ctx)}}}
  end

  @impl true
  def on_timer(:ink_end, _data, ctx), do: end_ink(ctx, state(ctx), nil, "timeout")
  def on_timer(name, data, ctx), do: Boss.on_timer(name, data, ctx)

  # A squirgling died: the last one drops the shield.
  @impl true
  def on_signal(:squirgling_down, data, ctx) do
    s = state(ctx)
    gone = if is_map(data), do: data[:guid] || data["guid"]

    if s.ink do
      alive =
        for guid <- Context.spawned(ctx, "squirglings"), guid != gone, c = Context.creature(ctx, guid), c != nil and c.alive?, do: c

      if alive == [], do: end_ink(ctx, s, @moo, "broken"), else: :ok
    else
      :ok
    end
  end

  def on_signal(name, data, ctx), do: Boss.on_signal(name, data, ctx)

  defp end_ink(_ctx, %{ink: nil}, _moo, _how), do: :ok

  defp end_ink(ctx, s, moo, how) do
    Bezgelor.Events.emit(:encounter_mechanic, %{character_id: nil, name: args(ctx).name, mechanic: "ink shield", outcome: how})

    {[{:cancel_timer, :ink_end}, {:set_flags, :self, %{invulnerable: false}}, {:despawn, {:spawned, "squirglings"}}] ++
       if(moo, do: [{:cast, :self, moo, :self}], else: []), %{s | ink: nil}}
  end

  @impl true
  def on_evade(ctx), do: Encounter.chain(Boss.on_evade(ctx), ctx, fn ctx -> {[], %{state(ctx) | ink: nil}} end)

  @impl true
  def on_death(killer, ctx), do: Encounter.chain(Boss.on_death(killer, ctx), ctx, fn ctx -> {[], %{state(ctx) | ink: nil}} end)

  defp ink(ctx), do: Map.get(args(ctx).extra || %{}, "ink", %{})
end
