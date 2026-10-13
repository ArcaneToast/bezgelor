defmodule BezgelorWorld.Scripts.UltimateProtogames.HutHut do
  @moduledoc """
  Hut-Hut (objective 2675; Creature2 61417): the encounter block in `ultimate-protogames.json` (Swipe, Tackle, the
  linemen and special teams) plus **Going All The Way**, the football simplified. Research:
  `docs/dungeons/ultimate-protogames.md`, `docs/research/2026-10-12-ultimate-protogames.md`.

  Every 45 s (32 s in the last phase) he charges (Spell4 71261, a line that knocks down) behind an absorb shield
  (72695, 35 s). In the client the group carries the Protostar Intern to an endzone and the shield falls when they
  score; here (guess) the shield is a share of his health (`extra.charge.shield_share`) that the group has to take
  off him within the 35 s:

    * the shield broken: **Fumble** - Butterfingers (72698, he is stunned) and the 15 s Touchdown Vulnerability
      (71612); the map script hears `fumble` (and `fumble_30` within 30 s of the pull: challenge 2878);
    * the shield held: **he scores** and dances (Celebration Dance 71709, Lowered Morale 71710); the map script hears
      `hut_scored` (the optional "Shut Out", 2882, is lost).
  """
  use BezgelorWorld.Scripts.UltimateProtogames.Boss

  alias BezgelorWorld.Script.Encounter
  alias BezgelorWorld.Scripts.UltimateProtogames.Boss

  @fumble_window_ms 30_000

  @impl true
  def on_load(ctx), do: Encounter.chain(Boss.on_load(ctx), ctx, fn ctx -> {[], Map.merge(state(ctx), %{charge: nil, scored: 0, fumbles: 0})} end)

  @impl true
  def on_enter_combat(target, ctx) do
    Encounter.chain(Boss.on_enter_combat(target, ctx), ctx, fn ctx ->
      {[{:timer, :charge_begin, cfg(ctx)["first_ms"] || 20_000}], state(ctx)}
    end)
  end

  @impl true
  def on_damaged(attacker, amount, ctx) do
    Encounter.chain(Boss.on_damaged(attacker, amount, ctx), ctx, fn ctx -> absorb(ctx, amount) end)
  end

  @impl true
  def on_timer(:charge_begin, _data, ctx) do
    s = state(ctx)
    c = cfg(ctx)

    case {s.phase, s.charge, owner(ctx)} do
      {phase, nil, %{max_health: max}} when phase != nil and is_integer(max) ->
        shield = trunc(max * (c["shield_share"] || 0.035))

        {[{:cast, :self, c["spell"], :target}, {:timer, :charge_end, c["shield_ms"] || 35_000}], %{s | charge: %{left: shield, at: now(ctx)}}}

      _ ->
        :ok
    end
  end

  # The shield held: he scores.
  def on_timer(:charge_end, _data, ctx) do
    s = state(ctx)
    c = cfg(ctx)

    if s.charge do
      Bezgelor.Events.emit(:encounter_mechanic, %{character_id: nil, name: args(ctx).name, mechanic: "going all the way", outcome: "scored"})

      {[{:cast, :self, c["dance_spell"], :self}, Boss.map_event(ctx, "hut_scored"), {:timer, :charge_begin, every(ctx) + (c["dance_ms"] || 5_000)}],
       %{s | charge: nil, scored: s.scored + 1}}
    else
      :ok
    end
  end

  def on_timer(name, data, ctx), do: Boss.on_timer(name, data, ctx)

  @impl true
  def on_evade(ctx), do: Encounter.chain(Boss.on_evade(ctx), ctx, &reset/1)

  @impl true
  def on_death(killer, ctx), do: Encounter.chain(Boss.on_death(killer, ctx), ctx, &reset/1)

  defp reset(ctx), do: {[], %{state(ctx) | charge: nil}}

  # Damage taken breaks the shield; the last point is the Fumble.
  defp absorb(ctx, amount) do
    s = state(ctx)

    case s.charge do
      %{left: left} = charge ->
        left = left - amount

        if left > 0 do
          {[], %{s | charge: %{charge | left: left}}}
        else
          c = cfg(ctx)
          since = now(ctx) - (s.engaged_at || now(ctx))
          Bezgelor.Events.emit(:encounter_mechanic, %{character_id: nil, name: args(ctx).name, mechanic: "going all the way", outcome: "fumble"})
          fast = if since <= @fumble_window_ms, do: [Boss.map_event(ctx, "fumble_30")], else: []

          {[{:cancel_timer, :charge_end}, {:cast, :self, c["fumble_spell"], :self}, {:cast, :self, c["moo_spell"], :self}, Boss.map_event(ctx, "fumble")] ++ fast ++
             [{:timer, :charge_begin, every(ctx)}], %{s | charge: nil, fumbles: s.fumbles + 1}}
        end

      _ ->
        :ok
    end
  end

  defp cfg(ctx), do: Map.get(args(ctx).extra || %{}, "charge", %{})

  defp every(ctx) do
    list = cfg(ctx)["every_ms"] || [45_000]
    Enum.at(list, min(max((state(ctx).phase || 1) - 1, 0), length(list) - 1))
  end
end
