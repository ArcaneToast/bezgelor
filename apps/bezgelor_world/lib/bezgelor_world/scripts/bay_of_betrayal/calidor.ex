defmodule BezgelorWorld.Scripts.BayOfBetrayal.Calidor do
  @moduledoc """
  Calidor Antevian (Creature2 67701), the last boss of the Bay of Betrayal: the encounter block of `bay-of-betrayal.json` (Variance Protocol, Point of
  Division, Fractured Symmetry on the generic runner) plus what the walkthrough describes and the generic runner cannot do (research:
  `docs/research/2026-10-13-bay-of-betrayal.md`, `docs/dungeons/bay-of-betrayal.md`, the data `extra.calidor`):

    * **Point of Division** (Spell4 78677, a 6.25 s cast): his interrupt armor is 6 for the length of the cast, so six interrupts break it and a Moment of
      Opportunity follows; unanswered the cast lands its lines. Outside the cast his armor is infinite ([QT]: "six interrupts for a specific spell").
    * **Fractured Symmetry** (the cast of 9.75 / 8.85 / 6.75 s by the **tier** the group's earlier medals set, strikes 78263 / 79402 / 79403): six beats, three
      strikes in the middle of the room and then three on its sides, each a 16 m square cast by an invisible caster ([QT]: "run towards the side ramps for
      three beats, then back in for three beats").
    * **Siphoning Power** (78141, a 20 s cast) at 75, 50 and 25 percent: the four batteries of the room heal him, half a percent of his health a second each,
      behind a shield (5 percent of his health that damage must go through first); a player who drains a battery (Technopathy) takes its share away; when the
      cast ends he blasts (**Terminus Blast**: the five rows 79529-79532 and 78230 are the five states by the number of batteries left undrained, from
      0.12 to 2.0, and take a share of every player's health), and the batteries come back.
    * **Stronger by the rivals killed** ([QT]): the map script tells him how many teams were killed; each adds to his health and damage.

  Signals (to the creature): `"tier"`, `"stronger"`, `"fracture"` (the ability's), `"siphon"` (the phases'), `"battery_drained"` (the map script).
  """
  use BezgelorWorld.Script.Encounter

  require Logger

  alias BezgelorWorld.Script.{Context, Encounter}

  defp cfg(ctx), do: Map.fetch!(args(ctx).extra, "calidor")

  @impl true
  def on_load(ctx) do
    Encounter.chain(super(ctx), ctx, fn ctx ->
      {[{:set_interrupt_armor, :self, -1}], Map.merge(state(ctx), fresh())}
    end)
  end

  defp fresh, do: %{tier: 1, teams: 0, siphon: nil, point: false, beats: 0}

  # -- signals ----------------------------------------------------------------------------------------------------------------------

  @impl true
  def on_signal("tier", data, ctx) do
    tier = tier_of(data)
    {[], %{state(ctx) | tier: tier}}
  end

  def on_signal("stronger", data, ctx) do
    teams = count_of(data, "teams")
    c = cfg(ctx)["stronger"]
    spec = args(ctx)
    base = get_in(spec.tuning, [Encounter.difficulty(ctx), :health]) || (Context.owner(ctx) || %{})[:max_health]
    scale = (get_in(spec.tuning, [Encounter.difficulty(ctx), :damage_scale]) || 1.0) * (1 + c["damage_pct"] * teams / 100)
    Logger.info("[Dungeon] Bay of Betrayal: Calidor is stronger by #{teams} killed team(s)", zone_id: ctx.world_id)
    mechanic("stronger", teams)

    health = if is_integer(base), do: [{:set_max_health, :self, trunc(base * (1 + c["health_pct"] * teams / 100))}], else: []
    {health ++ [{:set_damage_scale, :self, scale}], %{state(ctx) | teams: teams}}
  end

  # Fractured Symmetry: the cast of the group's tier, then the six beats.
  def on_signal("fracture", _data, ctx) do
    s = state(ctx)
    c = cfg(ctx)
    tier = c["fracture"][to_string(s.tier)] || c["fracture"]["1"]
    lead = c["beat_lead_ms"]
    interval = div(tier["cast_ms"] - lead, c["beats"])
    beats = for i <- 1..c["beats"], do: {:timer, {:beat, i}, lead + (i - 1) * interval}
    mechanic("fractured symmetry", "tier #{s.tier}")
    {[{:cast, :self, tier["cast"], :self} | beats], s}
  end

  def on_signal("siphon", _data, ctx), do: siphon(ctx)

  def on_signal("battery_drained", data, ctx) do
    guid = if is_map(data), do: data[:guid] || data["guid"], else: data
    s = state(ctx)

    if s.siphon && is_integer(guid) do
      Logger.info("[Dungeon] Bay of Betrayal: a battery was drained during Siphoning Power", zone_id: ctx.world_id)
      mechanic("battery", "drained")
    end

    {[{:despawn, guid}], s}
  end

  def on_signal(name, data, ctx), do: super(name, data, ctx)

  defp tier_of(%{} = data), do: data[:tier] || data["tier"] || 1
  defp tier_of(n) when is_integer(n), do: n
  defp tier_of(_), do: 1

  defp count_of(%{} = data, key), do: data[String.to_atom(key)] || data[key] || 0
  defp count_of(n, _key) when is_integer(n), do: n
  defp count_of(_, _), do: 0

  # -- Siphoning Power -----------------------------------------------------------------------------------------------------------------

  # He drains the batteries to heal: the batteries are made whole, the shield goes up, and the cast starts as soon as he is free.
  defp siphon(ctx) do
    s = state(ctx)

    cond do
      s.siphon != nil ->
        :ok

      busy?(ctx) ->
        {[{:timer, :siphon_retry, 500}], s}

      true ->
        start_siphon(ctx)
    end
  end

  defp start_siphon(ctx) do
    s = state(ctx)
    c = cfg(ctx)
    sc = c["siphon"]
    owner = Context.owner(ctx)
    shield = trunc(((owner && owner.max_health) || 0) * sc["shield_pct"] / 100)
    Logger.info("[Dungeon] Bay of Betrayal: Calidor siphons the batteries (shield #{shield})", zone_id: ctx.world_id)
    mechanic("siphoning power", "started")

    ticks = for n <- 1..div(sc["cast_ms"], 1000), do: {:timer, {:siphon_tick, n}, n * 1000}

    {[{:yell, :self, "Calidor Antevian drains the batteries!"}, {:cast, :self, sc["spell"], :self}] ++ restore_batteries(ctx) ++ ticks,
     %{s | siphon: %{shield: shield, started_at: now(ctx)}}}
  end

  # The batteries that are gone come back (one for each of the room's places not standing).
  defp restore_batteries(ctx) do
    c = cfg(ctx)
    standing = Context.creatures(ctx, c["battery_creature"])

    for pos <- c["batteries"], not Enum.any?(standing, &near?(&1.position, pos)) do
      {:spawn, c["battery_creature"], pos(pos), %{tag: :batteries, faction: 219, level: 50}}
    end
  end

  defp near?(a, b), do: Context.distance(a, pos(b)) < 4.0

  @impl true
  def on_timer(:siphon_retry, _data, ctx), do: siphon(ctx)

  def on_timer({:siphon_tick, _n}, _data, ctx) do
    s = state(ctx)

    with %{} <- s.siphon,
         %{health: health, max_health: max, alive?: true} <- Context.owner(ctx) do
      undrained = length(Context.creatures(ctx, cfg(ctx)["battery_creature"]))
      heal = trunc(max * cfg(ctx)["siphon"]["heal_pct_per_s"] * undrained / 100)
      if heal > 0, do: [{:set_health, :self, min(health + heal, max)}], else: :ok
    else
      _ -> :ok
    end
  end

  # Terminus Blast: a share of every player's health by the number of batteries left (the strength of the five rows).
  def on_timer({:blast, undrained}, _data, ctx) do
    b = cfg(ctx)["blast"]
    coefficient = Enum.at(b["coefficient"], undrained) || 0.12
    pct = coefficient / Enum.max(b["coefficient"]) * b["full_pct_of_health"]
    owner = Context.owner(ctx)
    source = owner && owner.guid
    mechanic("terminus blast", "#{undrained} undrained")
    Logger.info("[Dungeon] Bay of Betrayal: Terminus Blast with #{undrained} battery(ies) undrained (#{Float.round(pct, 1)} percent)", zone_id: ctx.world_id)

    hits =
      for p <- Context.players(ctx), p.alive?, is_integer(p.max_health), do: {:hurt, p.guid, max(trunc(p.max_health * pct / 100), 1), source}

    hits ++ [{:timer, :batteries_back, cfg(ctx)["siphon"]["restore_ms"]}]
  end

  def on_timer(:batteries_back, _data, ctx), do: restore_batteries(ctx)

  def on_timer({:beat, i}, _data, ctx) do
    c = cfg(ctx)
    s = state(ctx)

    if Context.owner(ctx) && state_engaged?(s, ctx) do
      center = pos(c["arena_center"])
      strike = c["fracture"][to_string(s.tier)]["strike"]
      places = if i <= div(c["beats"], 2), do: [center], else: for(sign <- [-1.0, 1.0], do: offset(center, sign * c["side"], 0.0))

      for {place, k} <- Enum.with_index(places) do
        tag = :"calidor_beat_#{i}_#{k}"

        [
          {:spawn, c["strike_creature"], place, %{tag: tag, level: 50, faction: 691}},
          {:set_flags, {:spawned, tag}, %{passive: true, stationary: true, invulnerable: true}},
          {:auto_attack, {:spawned, tag}, false},
          {:cast, {:spawned, tag}, strike, {:spawned, tag}},
          {:timer, {:beat_gone, tag}, 2_500}
        ]
      end
      |> List.flatten()
    else
      :ok
    end
  end

  def on_timer({:beat_gone, tag}, _data, _ctx), do: [{:despawn, {:spawned, tag}}]

  def on_timer(:point_end, _data, _ctx), do: [{:set_interrupt_armor, :self, -1}]

  def on_timer(name, data, ctx), do: super(name, data, ctx)

  defp state_engaged?(_s, ctx), do: Map.get(state(ctx), :phase) != nil

  # -- the casts ---------------------------------------------------------------------------------------------------------------------

  # Point of Division begins: six interrupts for the length of the cast.
  @impl true
  def on_spell_hit(78_677, _hits, ctx) do
    c = cfg(ctx)["point"]
    Logger.info("[Dungeon] Bay of Betrayal: Calidor casts Point of Division (interrupt armor #{c["armor"]})", zone_id: ctx.world_id)
    {[{:set_interrupt_armor, :self, c["armor"]}, {:timer, :point_end, c["cast_ms"] + 300}], %{state(ctx) | point: true}}
  end

  def on_spell_hit(_spell, _hits, _ctx), do: :ok

  @impl true
  def on_cast_completed(78_677, _hits, ctx) do
    mechanic("point of division", "completed")
    {[{:cancel_timer, :point_end}, {:set_interrupt_armor, :self, -1}], %{state(ctx) | point: false}}
  end

  # The Siphoning Power cast ran to its end: the blast.
  def on_cast_completed(78_141, _hits, ctx) do
    s = state(ctx)

    if s.siphon do
      undrained = length(Context.creatures(ctx, cfg(ctx)["battery_creature"]))
      {[{:cast, :self, cfg(ctx)["blast"]["cast"], :self}, {:timer, {:blast, undrained}, cfg(ctx)["blast"]["delay_ms"]}], %{s | siphon: nil}}
    else
      :ok
    end
  end

  # Fractured Symmetry's cast ended: its End row (Spell4 78316).
  def on_cast_completed(spell, _hits, ctx) do
    c = cfg(ctx)
    if spell in for({_k, t} <- c["fracture"], do: t["cast"]), do: [{:cast, :self, c["fracture_end"], :self}], else: :ok
  end

  @impl true
  def on_interrupted(spells, ctx) do
    if 78_677 in spells do
      mechanic("point of division", "interrupted")
      Logger.info("[Dungeon] Bay of Betrayal: Point of Division interrupted", zone_id: ctx.world_id)
      {[{:cancel_timer, :point_end}, {:set_interrupt_armor, :self, -1}], %{state(ctx) | point: false}}
    else
      :ok
    end
  end

  # -- the shield ------------------------------------------------------------------------------------------------------------------------

  @impl true
  def on_damaged(attacker, amount, ctx) do
    Encounter.chain(super(attacker, amount, ctx), ctx, fn ctx ->
      s = state(ctx)

      case {s.siphon, Context.owner(ctx)} do
        {%{shield: shield} = siphon, %{health: health, max_health: max}} when shield > 0 and is_integer(amount) and amount > 0 ->
          absorbed = min(shield, amount)
          {[{:set_health, :self, min(health + absorbed, max)}], %{s | siphon: %{siphon | shield: shield - absorbed}}}

        _ ->
          :ok
      end
    end)
  end

  # -- reset and death ---------------------------------------------------------------------------------------------------------------

  @impl true
  def on_evade(ctx) do
    Encounter.chain(super(ctx), ctx, fn ctx ->
      {cleanup(ctx) ++ [{:set_interrupt_armor, :self, -1}] ++ restore_batteries(ctx), %{state(ctx) | siphon: nil, point: false}}
    end)
  end

  @impl true
  def on_death(killer, ctx) do
    Encounter.chain(super(killer, ctx), ctx, fn ctx -> {cleanup(ctx) ++ [{:despawn, {:creature_id, cfg(ctx)["battery_creature"]}}], %{state(ctx) | siphon: nil, point: false}} end)
  end

  defp cleanup(ctx) do
    beats = for {tag, _} <- ctx.spawned, is_atom(tag), String.starts_with?(Atom.to_string(tag), "calidor_beat_"), do: {:despawn, {:spawned, tag}}

    [{:cancel_timer, :siphon_retry}, {:cancel_timer, :point_end}, {:cancel_timer, :batteries_back}] ++
      for(i <- 1..cfg(ctx)["beats"], do: {:cancel_timer, {:beat, i}}) ++
      for(n <- 1..div(cfg(ctx)["siphon"]["cast_ms"], 1000), do: {:cancel_timer, {:siphon_tick, n}}) ++ beats
  end

  # -- helpers -----------------------------------------------------------------------------------------------------------------------

  defp busy?(ctx) do
    case ctx.owner && ctx.z.zone_creatures.creatures[ctx.owner] do
      %{casting_until: until} when is_integer(until) -> until > now(ctx)
      _ -> false
    end
  end

  defp pos([x, y, z]), do: {x / 1, y / 1, z / 1}
  defp offset({x, y, z}, dx, dz), do: {x + dx, y, z + dz}

  defp mechanic(name, outcome),
    do: Bezgelor.Events.emit(:encounter_mechanic, %{character_id: nil, name: "Calidor Antevian", mechanic: name, outcome: to_string(outcome)})
end
