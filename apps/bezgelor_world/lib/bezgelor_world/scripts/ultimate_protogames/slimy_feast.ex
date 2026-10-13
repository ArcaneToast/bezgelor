defmodule BezgelorWorld.Scripts.UltimateProtogames.SlimyFeast do
  @moduledoc """
  Slimy Feast (objective 2671; Creature2 61468): the encounter block in `ultimate-protogames.json` (Acid Reflux, Heat
  Wave, Sputter, Splattered Parts, Devour) plus the **food**. Research: `docs/dungeons/ultimate-protogames.md`,
  `docs/research/2026-10-12-ultimate-protogames.md`.

  Food units (Creature2 61537-61541, `extra.food`) land near him every 24 / 18 / 14 s (by phase). Nine seconds later he
  eats the nearest one that is still alive:

    * a **crystal** (Loftite, Accelerite, power cell, explosive barrel) gives him its buff for 40 s (the buff spells
      71189-71192 carry their own effects: knock-ups, a dash, radioactive puddles, missiles);
    * a **bomb** (Sludgeon Bomb) makes him purge: **Gastric Rupture** (74681, a 7 s cast with interrupt armor 0; an
      interrupt gives the 10 s Moment of Opportunity 72392);
    * a unit the group destroyed first is food denied.

  The client's objectives become events for the map script: `no_soup` (30 s without eating, 3148), `binge` (ten
  crystals in a row, 3149), `purge_quick` (a bomb eaten, 3150), `one_of_each` (three different buffs at once, 3152).
  """
  use BezgelorWorld.Scripts.UltimateProtogames.Boss

  alias BezgelorWorld.Script.{Context, Encounter}
  alias BezgelorWorld.Scripts.UltimateProtogames.Boss

  # the client's numbers (objectives 3148 and 3149); `extra.food` may override them
  @soup_ms 30_000
  @binge 10

  @impl true
  def on_load(ctx), do: Encounter.chain(Boss.on_load(ctx), ctx, fn ctx -> {[], Map.merge(state(ctx), fresh())} end)

  defp fresh, do: %{drops: 0, buffs: %{}, streak: 0, last_ate: nil, fired: MapSet.new(), purges: 0}

  @impl true
  def on_enter_combat(target, ctx) do
    Encounter.chain(Boss.on_enter_combat(target, ctx), ctx, fn ctx ->
      {[{:timer, :food_drop, food(ctx)["first_ms"] || 8_000}], %{state(ctx) | last_ate: now(ctx)}}
    end)
  end

  @impl true
  def on_timer(:food_drop, _data, ctx) do
    s = state(ctx)
    f = food(ctx)

    case {s.phase, owner(ctx)} do
      {phase, %{position: {x, y, z}}} when phase != nil ->
        bomb? = rem(s.drops, f["bomb_one_in"] || 5) == f["bomb_one_in"] - 1
        kinds = f["crystals"] |> Map.keys() |> Enum.sort()
        kind = Enum.at(kinds, rem(s.drops, length(kinds)))
        creature = if bomb?, do: f["bomb"], else: f["crystals"][kind]
        angle = :rand.uniform() * 2 * :math.pi()
        radius = 6.0 + :rand.uniform() * ((f["spawn_radius"] || 22.0) - 6.0)
        position = {x + radius * :math.cos(angle), y, z + radius * :math.sin(angle)}
        every = Enum.at(f["drop_every_ms"], min(phase - 1, length(f["drop_every_ms"]) - 1))

        {[
           {:spawn, creature, position, [tag: "food", level: 50, faction: 1322]},
           {:set_flags, {:spawned, "food"}, %{passive: true, stationary: true}},
           {:timer, {:eat, s.drops}, f["eat_after_ms"] || 9_000},
           {:timer, :food_drop, every}
         ], %{s | drops: s.drops + 1}}

      _ ->
        :ok
    end
  end

  # He eats the nearest unit that is still there.
  def on_timer({:eat, _n}, _data, ctx) do
    s = state(ctx)

    case {s.phase, owner(ctx)} do
      {phase, %{position: position}} when phase != nil ->
        alive =
          for guid <- Context.spawned(ctx, "food"), c = Context.creature(ctx, guid), c != nil and c.alive?, do: c

        case Enum.min_by(alive, &Context.distance(&1.position, position), fn -> nil end) do
          nil -> denied(ctx, s)
          item -> eat(ctx, s, item)
        end

      _ ->
        :ok
    end
  end

  def on_timer({:buff_end, kind}, _data, ctx), do: {[], %{state(ctx) | buffs: Map.delete(state(ctx).buffs, kind)}}

  def on_timer(:gastric, _data, ctx) do
    if state(ctx).phase, do: Boss.cast_armored(ctx, 74_681), else: :ok
  end

  def on_timer(name, data, ctx), do: Boss.on_timer(name, data, ctx)

  defp eat(ctx, s, item) do
    f = food(ctx)
    t = now(ctx)
    bomb? = item.creature_id == f["bomb"]
    kind = Enum.find_value(f["crystals"], fn {k, id} -> id == item.creature_id && k end)

    if bomb? do
      Bezgelor.Events.emit(:encounter_mechanic, %{character_id: nil, name: args(ctx).name, mechanic: "food", outcome: "bomb"})
      s = %{s | streak: 0, last_ate: t, purges: s.purges + 1}
      {actions, s} = fire(ctx, s, "purge_quick")
      {[{:despawn, item.guid}, {:timer, :gastric, f["gastric_after_bomb_ms"] || 1_500}] ++ actions, s}
    else
      ms = f["buff_for_ms"] || 40_000
      buffs = Map.put(s.buffs, kind, t + ms)
      s = %{s | buffs: buffs, streak: s.streak + 1, last_ate: t}
      Bezgelor.Events.emit(:encounter_mechanic, %{character_id: nil, name: args(ctx).name, mechanic: "food", outcome: kind})
      {a1, s} = if s.streak >= (f["binge"] || @binge), do: fire(ctx, s, "binge"), else: {[], s}
      {a2, s} = if map_size(s.buffs) >= 3, do: fire(ctx, s, "one_of_each"), else: {[], s}

      {[{:despawn, item.guid}, {:cast, :self, f["buff_spells"][kind], :self}, {:timer, {:buff_end, kind}, ms}] ++ a1 ++ a2, s}
    end
  end

  defp denied(ctx, s) do
    Bezgelor.Events.emit(:encounter_mechanic, %{character_id: nil, name: args(ctx).name, mechanic: "food", outcome: "denied"})

    if now(ctx) - (s.last_ate || now(ctx)) >= (food(ctx)["no_soup_ms"] || @soup_ms), do: fire(ctx, s, "no_soup"), else: :ok
  end

  # Tell the map script once per fight.
  defp fire(ctx, s, name) do
    if MapSet.member?(s.fired, name),
      do: {[], s},
      else: {[Boss.map_event(ctx, name)], %{s | fired: MapSet.put(s.fired, name)}}
  end

  @impl true
  def on_evade(ctx), do: Encounter.chain(Boss.on_evade(ctx), ctx, fn ctx -> {[], Map.merge(state(ctx), fresh())} end)

  @impl true
  def on_death(killer, ctx), do: Encounter.chain(Boss.on_death(killer, ctx), ctx, fn ctx -> {[], Map.merge(state(ctx), fresh())} end)

  defp food(ctx), do: Map.get(args(ctx).extra || %{}, "food", %{})
end
