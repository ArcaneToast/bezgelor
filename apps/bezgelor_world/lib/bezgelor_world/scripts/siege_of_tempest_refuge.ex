defmodule BezgelorWorld.Scripts.SiegeOfTempestRefuge do
  @moduledoc """
  The Siege of Tempest Refuge (world 1233, an adventure, level 30 and veteran 50): a defence of a generator. Runs once per instance. Research and the label of
  every value: `docs/research/2026-10-13-siege-of-tempest-refuge.md`, `docs/dungeons/siege-of-tempest-refuge.md`; the data is the `adventure` block of
  `siege-of-tempest-refuge.json` (`tools/research/siege.py`).

  ## The run

    1. The first player decides the side: an Exile group defends against Dominion attackers (the adventure's event 173, divisions 57-66), a Dominion group
       against Exile attackers (174, divisions 67-76). The script starts the adventure's event (the medals, the integrity of the generator, the waves), puts
       the generator, three flags (Rally Points), six defence turrets and the five Tempest Refuge Grunts in place, and starts **Position Your Troops** (204).
       A trooper is commanded by activating it, then sent to a flag by activating the flag (or the flag alone sends the next one): five deployed starts the siege.
    2. **Five rounds** (five of the ten divisions, drawn at random): each is a public event of four waves (kills, and two 30 s windows in which an artillery barrage
       or land mines fall on the group) and a boss that comes down the middle lane. Between rounds the group **regroups** (78): the surviving troopers level up
       (activate one, or cast a training spell, Spell4 34332-34342, on it), the dead are replaced by Grunts.
    3. The attackers march down their lane (`Defence`), the troopers and the turrets shoot them, they shoot back, tanks shell the generator, saboteurs plant bombs
       that a player can defuse, a Bunker Buster that arrives destroys it. The creature AI does not fight creatures, so this is scripted.
    4. **Morale** drains over time and with every death; Weary, Haggard and Exhausted at 60, 30 and 0. A player who is back on their feet after a death gets Combat
       Fatigue (a stun, longer each time) and Second Wind.
    5. **The finale**: after the fifth boss, "Fall back to the Generator" (20 s) and "Hold out against the Assault" (25 s) under an airstrike; then the
       **debriefing** (Kit Brinny, the commander, 34 s) ends the adventure. The medal is the generator's integrity: gold above 90 percent (veteran 95), silver above 1,
       bronze for completion.
    6. If the generator falls, the group **crosses the bridge to Skywatch** (83 / 84) and defends a second generator there; bronze at best. If that falls
       too, the adventure is lost.

  GM signals (`/c script signal <name>`): `skip` (finish the running sub-event as a success), `division_<event>` (play that division now), `integrity_<n>`,
  `morale_<n>`, `fall` (the generator falls), `finale`, `flag_<lane>` (deploy every trooper without a lane to a flag), `level_up` (level every trooper).

  Logging `[Dungeon] Siege of Tempest Refuge`; events `encounter.mechanic` (`round n`, `regroup`, `finale`, `generator fell`, `bridge crossed`, `morale tier`,
  `bomb`, `defused`, ...), `instance.completed`.
  """
  use BezgelorWorld.Script, map: 1233

  require Logger

  alias BezgelorWorld.Script.{Context, Encounter}
  alias BezgelorWorld.Scripts.SiegeOfTempestRefuge.{Defence, Morale, Troops}
  alias BezgelorData.Instances

  @world 1233
  @tick_ms 2_000
  @retry_ms 8_000
  @clear_ms 3_000
  @hazard_level 30

  @doc "The adventure's data (`adventure` of the instance document)."
  def adventure, do: (Instances.for_world(@world) || %{})["adventure"] || %{}

  # -- pure helpers of the data ----------------------------------------------------------------------------------------

  @doc "The five divisions of a run: five of the side's ten, at random (`Application` env `:siege_rounds` fixes them)."
  def pick_rounds(adv, side) do
    case Application.get_env(:bezgelor_world, :siege_rounds) do
      rounds when is_list(rounds) -> rounds
      _ -> adv["sides"][side]["divisions"] |> Enum.take_random(adv["rounds"])
    end
  end

  @doc "The attacking side for a player's faction (166 Dominion, 167 Exile): the Exile are besieged by the Dominion and the other way round."
  def attackers_for(faction) when faction == 166, do: "exile"
  def attackers_for(_faction), do: "dominion"

  # -- load ------------------------------------------------------------------------------------------------------------------------

  @impl true
  def on_load(ctx) do
    instance = Context.instance(ctx)

    state = %{
      difficulty: (instance && instance[:difficulty]) || 0,
      started_at: now(ctx),
      side: nil,
      phase: :wait,
      theatre: 0,
      rounds: [],
      rounds_done: 0,
      current: nil,
      bridge: false,
      generator: nil,
      integrity: 100.0,
      reported_integrity: 100,
      troops: %{},
      queue: [],
      selected: %{},
      deployed: 0,
      flags: %{},
      turrets: %{},
      attackers: %{},
      charges: %{},
      planted: MapSet.new(),
      hazards: %{},
      mines: 0,
      morale: 100.0,
      morale_tier: 0,
      deaths: 0,
      death_counts: %{},
      dead: MapSet.new(),
      lost_troopers: 0,
      failed_medals: MapSet.new(),
      steps_done: MapSet.new(),
      interrupted: nil,
      complete: false
    }

    Logger.info("[Dungeon] Siege of Tempest Refuge started (difficulty #{state.difficulty}, #{inspect(instance && instance.owner)})", zone_id: @world)
    {[], state}
  end

  # The first player decides the side; the others get the current morale aura.
  @impl true
  def on_add_to_map(%{type: :player} = player, ctx) do
    s = state(ctx)

    cond do
      s.side == nil ->
        side = Application.get_env(:bezgelor_world, :siege_side) || attackers_for(player.faction)
        start_adventure(side, s, ctx)

      s.complete ->
        :ok

      true ->
        {morale_auras([player.guid], s, ctx), s}
    end
  end

  def on_add_to_map(%{type: :creature} = unit, ctx) do
    s = state(ctx)
    if s.side, do: register(unit, s, ctx), else: :ok
  end

  def on_add_to_map(_entity, _ctx), do: :ok

  defp spec(s), do: adventure()["sides"][s.side]
  defp theatre(s), do: Enum.at(adventure()["places"]["theatres"], s.theatre)
  defp veteran?(ctx), do: Encounter.difficulty(ctx) == "veteran"
  defp level(ctx), do: if(veteran?(ctx), do: 50, else: @hazard_level)
  defp pos([x, y, z]), do: {x / 1, y / 1, z / 1}
  defp lane_pos(s, kind, lane), do: pos(theatre(s)[kind][lane])
  defp generator_pos(s), do: pos(theatre(s)["generator"])
  defp defender_faction(s), do: spec(s)["defenders_faction"]

  # -- the start -------------------------------------------------------------------------------------------------------------------

  defp start_adventure(side, s, ctx) do
    adv = adventure()
    s = %{s | side: side, phase: :position, rounds: pick_rounds(adv, side)}
    spec = spec(s)
    Logger.info("[Dungeon] Siege of Tempest Refuge: the #{spec["defenders"]} defend (event #{spec["main_event"]}); rounds #{inspect(s.rounds)}", zone_id: @world)
    mechanic("start", "#{spec["defenders"]} defend")

    actions =
      [{:public_event, :start, spec["main_event"]}, {:timer, :tick, @tick_ms}] ++
        defences(s, ctx) ++ intro_npcs(s, ctx) ++ [{:public_event, :start, adv["position_event"]}]

    {actions, s}
  end

  # The generator, the flags, the turrets and the five troopers of the current theatre.
  defp defences(s, ctx) do
    adv = adventure()
    spec = spec(s)
    th = theatre(s)
    defenders = spec["defenders"]
    faction = defender_faction(s)
    lvl = level(ctx)
    tr = adv["troops"]

    generator = [{:spawn, adv["generator"]["creature"], pos(th["generator"]), %{tag: :generator, faction: 219, level: lvl}}]
    flags = for {_lane, p} <- th["flags"], do: {:spawn, tr["rally"][defenders], pos(p), %{tag: :flags, faction: 219, level: 1}}

    turrets =
      for {_lane, p} <- th["flags"], i <- 0..(adv["turrets"]["per_flag"] - 1) do
        {:spawn, adv["turrets"][defenders], offset(pos(p), if(i == 0, do: 4.0, else: -4.0), 3.0), %{tag: :turrets, faction: faction, level: lvl}}
      end

    generator ++ flags ++ turrets ++ troopers(s, th["troop_spots"], ctx)
  end

  defp troopers(s, spots, ctx) do
    tr = adventure()["troops"]
    grunt = hd(tr["grunts"][spec(s)["defenders"]])
    for p <- spots, do: {:spawn, grunt, pos(p), %{tag: :troops, faction: defender_faction(s), level: level(ctx)}}
  end

  # Kit Brinny (or Lieutenant Feraakh) at the start, the commander at the generator: they are who the debriefing talks to.
  defp intro_npcs(s, ctx) do
    adv = adventure()
    d = adv["debrief"][spec(s)["defenders"]]
    first = Enum.at(adv["places"]["theatres"], 0)

    [
      {:spawn, d["intro"], pos(adv["places"]["start"]), %{tag: :intro, faction: 219, level: level(ctx)}},
      {:spawn, d["talk"], offset(pos(first["generator"]), 5.0, 5.0), %{tag: :commander, faction: 219, level: level(ctx)}}
    ]
  end

  defp offset({x, y, z}, dx, dz), do: {x + dx, y, z + dz}

  # -- registering what appears ----------------------------------------------------------------------------------------------------

  # A creature that a script spawned: the attackers march, the troopers wait for orders, the flags and turrets are noted.
  defp register(%{guid: guid, creature_id: cid, position: p}, s, ctx) do
    adv = adventure()
    spec = spec(s)
    tr = adv["troops"]
    b = adv["behaviour"][to_string(cid)]
    defenders = spec["defenders"]

    cond do
      b != nil and b["side"] == s.side ->
        attacker(guid, cid, b, p, s, ctx)

      cid in tr["grunts"][defenders] ->
        trooper(guid, p, s, ctx)

      cid == tr["rally"][defenders] ->
        lane = nearest_lane(s, "flags", p)
        {[{:set_flags, guid, %{passive: true, stationary: true, invulnerable: true}}], %{s | flags: Map.put(s.flags, guid, lane)}}

      cid == adv["turrets"][defenders] ->
        lane = nearest_lane(s, "flags", p)

        {[{:set_flags, guid, %{passive: true, stationary: true}}, {:set_max_health, guid, 30_000}],
         %{s | turrets: Map.put(s.turrets, guid, %{lane: lane, disabled_until: 0})}}

      cid == adv["generator"]["creature"] ->
        {[{:set_flags, guid, %{passive: true, stationary: true}}], %{s | generator: guid}}

      cid == adv["saboteur"]["charge"] ->
        fuse = now(ctx) + adv["saboteur"]["fuse_ms"]
        {[{:cast, guid, adv["saboteur"]["bomb_spell"], :self}, {:set_flags, guid, %{passive: true, stationary: true}}], %{s | charges: Map.put(s.charges, guid, fuse)}}

      true ->
        :ok
    end
  end

  defp nearest_lane(s, kind, p) do
    th = theatre(s)
    {lane, _} = th[kind] |> Enum.min_by(fn {_lane, lp} -> Defence.dist(pos(lp), p) end)
    lane
  end

  defp attacker(guid, cid, b, p, s, ctx) do
    lane = nearest_lane(s, "entrances", p)
    a = %{cid: cid, b: b, lane: lane, ordered_at: now(ctx), target: nil, born: now(ctx)}
    {target, speed} = march(a, s, p)
    a = %{a | target: target}
    {[{:move_to, guid, target, speed}], %{s | attackers: Map.put(s.attackers, guid, a)}}
  end

  # Where an attacker walks: the flag of its lane while the lane has defenders, the generator when it has none; saboteurs and Bunker Busters go
  # straight for the generator (the Buster slowly: it arrives after `buster_travel_s`).
  defp march(%{b: b, lane: lane}, s, from) do
    cfg = adventure()["combat"]
    gen = generator_pos(s)
    entrance = lane_pos(s, "entrances", lane)

    case b["mode"] do
      "buster" ->
        target = Defence.toward(gen, entrance, 4.0)
        {target, max(Defence.dist(from, gen) / cfg["buster_travel_s"], 1.0)}

      "saboteur" ->
        {Defence.toward(gen, entrance, 6.0), cfg["march_speed"] * 1.15}

      _ ->
        if lane_defended?(s, lane),
          do: {Defence.toward(lane_pos(s, "flags", lane), entrance, b["stand"]), cfg["march_speed"]},
          else: {Defence.toward(gen, entrance, min(b["stand"], b["range"] - 2.0)), cfg["march_speed"]}
    end
  end

  defp lane_defended?(s, lane) do
    Enum.any?(s.troops, fn {_g, t} -> t.lane == lane and t.alive end) or
      Enum.any?(s.turrets, fn {_g, t} -> t.lane == lane end)
  end

  defp trooper(guid, p, s, ctx) do
    adv = adventure()

    {entry, queue} =
      case s.queue do
        [%{} = q | rest] -> {q, rest}
        _ -> {%{tier: "grunt", lane: nil, deployed: false}, []}
      end

    t = %{tier: entry.tier, lane: entry.lane, alive: true, done: false, deployed: entry.deployed, slot: p}
    hp = Troops.health(adv, t.tier)

    actions = [{:set_flags, guid, %{passive: true, stationary: true}}, {:set_max_health, guid, hp}] ++ if(t.lane, do: [{:move_to, guid, flag_spot(s, t.lane, map_size(s.troops))}], else: []) ++ tier_aura(s, guid, t.tier, ctx)
    {actions, %{s | troops: Map.put(s.troops, guid, t), queue: queue}}
  end

  defp tier_aura(_s, _guid, "grunt", _ctx), do: []

  defp tier_aura(s, guid, tier, _ctx) do
    case Troops.result_spell(adventure(), spec(s)["defenders"], tier) do
      nil -> []
      spell -> [{:apply_aura, guid, spell}]
    end
  end

  # A spot at a flag: the troopers stand on a small ring round it.
  defp flag_spot(s, lane, k) do
    {fx, fy, fz} = lane_pos(s, "flags", lane)
    a = k * 1.2566
    {fx + 3.0 * :math.cos(a), fy, fz + 3.0 * :math.sin(a)}
  end

  # -- orders from the players -------------------------------------------------------------------------------------------------------

  @impl true
  def on_activate(player, unit, _kind, ctx) do
    s = state(ctx)

    cond do
      s.side == nil -> :ok
      Map.has_key?(s.troops, unit.guid) -> command(player, unit.guid, s, ctx)
      Map.has_key?(s.flags, unit.guid) -> deploy(player, s.flags[unit.guid], s, ctx)
      Map.has_key?(s.charges, unit.guid) -> defuse(player, unit.guid, s)
      true -> :ok
    end
  end

  # Activating a trooper commands it: while the siege is on it is chosen for a flag, during the regroup it is levelled up.
  defp command(player, guid, %{phase: :regroup} = s, ctx), do: level_up(guid, nil, s, ctx) |> select(player, guid)
  defp command(player, guid, s, _ctx), do: {[], %{s | selected: Map.put(s.selected, player.guid, guid)}}

  defp select({actions, s}, player, guid), do: {actions, %{s | selected: Map.put(s.selected, player.guid, guid)}}

  # Send the chosen trooper (or, with none chosen, the next one without a flag, or the one farthest from the lane) to a flag.
  defp deploy(player, lane, s, ctx) do
    chosen = s.selected[player.guid]

    guid =
      cond do
        chosen && alive_trooper?(s, chosen) -> chosen
        true -> Enum.find_value(s.troops, fn {g, t} -> if t.alive and not t.deployed, do: g end) || Enum.find_value(s.troops, fn {g, t} -> if t.alive and t.lane != lane, do: g end)
      end

    if guid do
      {actions, s} = send_to_flag(guid, lane, s, ctx)
      {actions, %{s | selected: Map.delete(s.selected, player.guid)}}
    else
      :ok
    end
  end

  defp alive_trooper?(s, guid), do: match?(%{alive: true}, s.troops[guid])

  defp send_to_flag(guid, lane, s, ctx) do
    adv = adventure()
    t = s.troops[guid]
    k = Enum.count(s.troops, fn {_g, x} -> x.lane == lane end)
    first? = not t.deployed
    t = %{t | lane: lane, deployed: true}
    s = %{s | troops: Map.put(s.troops, guid, t), deployed: s.deployed + if(first?, do: 1, else: 0)}

    advance =
      if first? and s.phase == :position,
        do: [{:public_event, :advance, adv["position_event"], adv["position_objectives"]["deploy"], 1}],
        else: []

    Logger.info("[Dungeon] Siege of Tempest Refuge: trooper #{guid} (#{t.tier}) to the #{lane} flag", zone_id: @world)
    _ = ctx
    {[{:move_to, guid, flag_spot(s, lane, k), 6.0}] ++ advance, s}
  end

  # The training spells the player casts (Spell4 34332-34342): the chosen trooper, else the first one that can take it.
  defp train(%{caster: caster, spell: spell, targets: targets}, %{phase: :regroup} = s, ctx) do
    adv = adventure()

    case Troops.training_choice(adv, spell) do
      nil ->
        {[], s}

      choice ->
        parent = Troops.tier(adv, choice)["parent"]
        eligible = fn g -> match?(%{alive: true, done: false, tier: ^parent}, s.troops[g]) end
        guid = Enum.find(targets, eligible) || (s.selected[caster] && eligible.(s.selected[caster]) && s.selected[caster]) || Enum.find_value(s.troops, fn {g, _} -> if eligible.(g), do: g end)
        if guid, do: level_up(guid, choice, s, ctx), else: {[], s}
    end
  end

  defp train(_data, s, _ctx), do: {[], s}

  # A trooper of the regroup levels up (or, at the top of the tree, is simply ready); the objective counts it once.
  defp level_up(guid, choice, s, ctx) do
    adv = adventure()

    case s.troops[guid] do
      %{alive: true, done: false} = t ->
        new = Troops.next(adv, t.tier, choice)
        t2 = %{t | tier: new || t.tier, done: true}
        s = %{s | troops: Map.put(s.troops, guid, t2)}

        actions =
          if new do
            Logger.info("[Dungeon] Siege of Tempest Refuge: trooper #{guid} #{t.tier} -> #{new}", zone_id: @world)
            mechanic("level up", "#{t.tier} -> #{new}")

            [{:set_max_health, guid, Troops.health(adv, new)}, {:set_health, guid, {:pct, 100}}] ++ tier_aura(s, guid, new, ctx)
          else
            []
          end

        {actions ++ [{:public_event, :advance, adv["regroup_event"], adv["regroup_objective"], 1}], s}

      _ ->
        {[], s}
    end
  end

  defp defuse(player, guid, s) do
    mechanic("defused", "bomb")
    Logger.info("[Dungeon] Siege of Tempest Refuge: #{player.name} defused a bomb", zone_id: @world)
    {[{:despawn, guid}], %{s | charges: Map.delete(s.charges, guid)}}
  end

  # -- signals ---------------------------------------------------------------------------------------------------------------------------

  @impl true
  def on_signal(name, data, ctx), do: signal(to_string(name), data, state(ctx), ctx)

  defp signal("train", data, s, ctx), do: train(data, s, ctx)

  # One of the A-team fell: the others rage (Enraged In Memoriam, Spell4 52873).
  defp signal("boss_down", data, s, _ctx) do
    boss = (is_map(data) && (data["boss"] || data[:boss])) || nil
    team = adventure()["ateam"]

    ids = if is_binary(boss) and String.contains?(boss, "ateam"), do: team["ids"][if(String.contains?(boss, "exile"), do: "exile", else: "dominion")], else: []
    mechanic("boss down", boss || "?")

    if ids == [],
      do: {[], s},
      else: {for(id <- ids, do: {:apply_aura, {:creature_id, id}, team["in_memoriam"]}), s}
  end

  defp signal("skip", _data, %{current: event} = s, _ctx) when is_integer(event), do: {[{:public_event, :complete, event, :success}], s}

  defp signal("division_" <> id, _data, s, ctx), do: int(id, s, fn event -> begin_division(event, %{s | current: nil}, ctx) end)
  defp signal("integrity_" <> n, _data, s, ctx), do: int(n, s, fn v -> set_integrity(s, v / 1, ctx) end)
  defp signal("morale_" <> n, _data, s, ctx), do: int(n, s, fn v -> morale_changed(%{s | morale: v / 1}, ctx) end)
  defp signal("fall", _data, s, ctx), do: set_integrity(s, 0.0, ctx)
  defp signal("finale", _data, s, ctx), do: start_finale(s, ctx)

  defp signal("flag_" <> lane, _data, s, ctx) when lane in ~w(north mid south) do
    Enum.reduce(s.troops, {[], s}, fn {guid, t}, {acts, s} ->
      if t.alive and not t.deployed do
        {a, s} = send_to_flag(guid, lane, s, ctx)
        {acts ++ a, s}
      else
        {acts, s}
      end
    end)
  end

  defp signal("level_up", _data, s, ctx) do
    Enum.reduce(s.troops, {[], %{s | phase: :regroup}}, fn {guid, _t}, {acts, s} ->
      {a, s} = level_up(guid, nil, %{s | troops: Map.update!(s.troops, guid, &%{&1 | done: false})}, ctx)
      {acts ++ a, s}
    end)
  end

  defp signal(_name, _data, s, _ctx), do: {[], s}

  defp int(text, s, fun) do
    case Integer.parse(text) do
      {n, ""} -> fun.(n)
      _ -> {[], s}
    end
  end

  # -- the events --------------------------------------------------------------------------------------------------------------------------

  @impl true
  def on_public_event_finish(event, result, ctx) do
    s = state(ctx)
    adv = adventure()

    cond do
      s.side == nil -> :ok
      event == spec(s)["main_event"] -> finished_main(result, s, ctx)
      event == adv["position_event"] and result == :success -> begin_next_round(s, ctx)
      event == adv["regroup_event"] and result == :success -> redeploy(%{s | phase: :round}, ctx)
      event == spec(s)["bridge_event"] and result == :success -> crossed(s, ctx)
      event == spec(s)["debrief_event"] and result == :success -> win(s, ctx)
      event == s.current -> division_finished(event, result, s, ctx)
      true -> :ok
    end
  end

  # An objective of a division, the finale, the bridge or the debriefing moved.
  @impl true
  def on_public_event_objective(event, objective, status, _count, ctx) do
    s = state(ctx)

    if s.side && not s.complete do
      spec = spec(s)

      cond do
        event == s.current -> division_objective(event, objective, status, s, ctx)
        event == spec["main_event"] and objective == spec["fall_back_objective"] and status == :succeeded -> hold_out(s, ctx)
        event == spec["main_event"] and objective == spec["hold_out_objective"] and status == :succeeded -> debrief(s, ctx)
        event == spec["debrief_event"] -> debrief_objective(objective, status, s, ctx)
        event == spec["bridge_event"] and status == :active and objective == spec["bridge_objective"] -> bridge_started(s, ctx)
        true -> :ok
      end
    else
      :ok
    end
  end

  # -- rounds ----------------------------------------------------------------------------------------------------------------------------

  # The regroup is over: a Grunt that nobody sent to a flag goes to the lane with the fewest troopers (the players may move any of them again).
  defp redeploy(s, ctx) do
    idle = for {guid, t} <- s.troops, t.alive, t.lane == nil, do: guid

    {acts, s} =
      Enum.reduce(idle, {[], s}, fn guid, {acts, s} ->
        lane = ~w(mid north south) |> Enum.min_by(fn l -> Enum.count(s.troops, fn {_g, t} -> t.lane == l and t.alive end) end)
        {a, s} = send_to_flag(guid, lane, s, ctx)
        {acts ++ a, s}
      end)

    {next, s} = begin_next_round(s, ctx)
    {acts ++ next, s}
  end

  defp begin_next_round(s, ctx) do
    case Enum.at(s.rounds, s.rounds_done) do
      nil -> start_finale(s, ctx)
      event -> begin_division(event, %{s | phase: :round}, ctx)
    end
  end

  defp begin_division(event, s, _ctx) do
    adv = adventure()
    d = adv["divisions"][to_string(event)]

    if d == nil or d["side"] != s.side do
      {[], s}
    else
      round = s.rounds_done + 1
      Logger.info("[Dungeon] Siege of Tempest Refuge: round #{round}, event #{event} #{d["name"]} (theatre #{s.theatre})", zone_id: @world)
      mechanic("round #{round}", "#{event} #{d["name"]}")

      {[{:public_event, :start, event}, {:signal, {:public_event, event}, :begin, %{variant: s.theatre}}], %{s | current: event, phase: :round, steps_done: MapSet.new()}}
    end
  end

  # A step of a division: a timed window opens (the barrage, the mines) or closes; a wave counts as survived.
  defp division_objective(event, objective, status, s, _ctx) do
    adv = adventure()
    d = adv["divisions"][to_string(event)]
    step = Enum.find(d["steps"], fn st -> st["objective"] == objective end)
    key = {event, objective}

    cond do
      step == nil ->
        :ok

      step["kind"] in ["artillery", "mines"] and status == :active ->
        hazard_on(s, String.to_atom(step["kind"]))

      step["kind"] in ["artillery", "mines"] and status in [:succeeded, :failed] ->
        hazard_off(s, String.to_atom(step["kind"]))

      step["kind"] not in ["artillery", "mines", "boss"] and status == :succeeded and not MapSet.member?(s.steps_done, key) ->
        {[{:public_event, :advance, event, d["survive_objective"], 1}], %{s | steps_done: MapSet.put(s.steps_done, key)}}

      true ->
        :ok
    end
  end

  # The boss is down (the event succeeded) or the division was lost.
  defp division_finished(event, :success, s, ctx) do
    adv = adventure()
    spec = spec(s)
    done = s.rounds_done + 1
    Logger.info("[Dungeon] Siege of Tempest Refuge: round #{done} won (event #{event})", zone_id: @world)
    # (what is left of the field goes a moment later: the boss's own death hooks run after the event has ended)
    {cleanup, s} = clear_field(%{s | rounds_done: done, current: nil}, ctx, @clear_ms)
    advance = [{:public_event, :advance, spec["main_event"], spec["waves_objective"], 1}]

    cond do
      s.bridge -> {cleanup ++ advance, s}
      done >= adv["rounds"] -> {cleanup ++ advance ++ finale_actions(s, ctx), start_finale_state(s)}
      true -> regroup(s, cleanup ++ advance, ctx)
    end
  end

  # A division lost for another reason than the generator (nobody can fail one by itself): it starts again.
  defp division_finished(event, :failure, s, _ctx) do
    if s.bridge do
      {[], %{s | current: nil}}
    else
      Logger.warning("[Dungeon] Siege of Tempest Refuge: event #{event} failed; it starts again in #{div(@retry_ms, 1000)} s", zone_id: @world)
      {[{:timer, {:retry, event}, @retry_ms}], %{s | current: nil}}
    end
  end

  # The field after a round: the attackers that are left, the mines and bombs, the hazards.
  defp clear_field(s, ctx, delay_ms \\ 0) do
    _ = ctx
    guids = Map.keys(s.attackers) ++ Map.keys(s.charges)
    {s, off_actions} = Enum.reduce([:artillery, :mines], {s, []}, fn h, {s, acc} -> {a, s2} = hazard_off(s, h); {s2, acc ++ a} end)

    gone =
      cond do
        guids == [] -> []
        delay_ms > 0 -> [{:timer, {:clear, guids}, delay_ms}]
        true -> for guid <- guids, do: {:despawn, guid}
      end

    {gone ++ off_actions ++ [{:despawn, {:spawned, :siege_mines}}], %{s | attackers: %{}, charges: %{}, mines: 0}}
  end

  # -- the regroup ------------------------------------------------------------------------------------------------------------------------

  defp regroup(s, actions, ctx) do
    adv = adventure()
    th = theatre(s)
    defenders = spec(s)["defenders"]
    grunt = hd(adv["troops"]["grunts"][defenders])
    mechanic("regroup", "round #{s.rounds_done}")
    Logger.info("[Dungeon] Siege of Tempest Refuge: regroup after round #{s.rounds_done}", zone_id: @world)

    alive = for {g, t} <- s.troops, t.alive, do: {g, %{t | done: false}}
    missing = adv["troops"]["count"] - length(alive)
    spots = th["troop_spots"]

    replacements =
      for i <- 0..(max(missing, 1) - 1)//1, missing > 0 do
        {:spawn, grunt, pos(Enum.at(spots, i)), %{tag: :troops, faction: defender_faction(s), level: level(ctx)}}
      end

    heals = for {g, _t} <- alive, do: {:set_health, g, {:pct, 100}}
    bars = [{:apply_aura, :players, adv["training"]["command_aura"]}, {:apply_aura, :players, hd(adv["training"]["bars"])}]
    s = %{s | troops: Map.new(alive), phase: :regroup, lost_troopers: s.lost_troopers + max(missing, 0), queue: List.duplicate(%{tier: "grunt", lane: nil, deployed: false}, max(missing, 0))}
    {actions ++ replacements ++ heals ++ bars ++ [{:public_event, :start, adv["regroup_event"]}], s}
  end

  # -- the finale, the debriefing, the end ---------------------------------------------------------------------------------------------------

  defp start_finale_state(s), do: %{s | phase: :finale1, current: nil}

  defp start_finale(s, ctx), do: {finale_actions(s, ctx), start_finale_state(s)}

  defp finale_actions(s, ctx) do
    adv = adventure()
    spec = spec(s)
    fin = adv["finale"]
    mechanic("finale", "after round #{s.rounds_done}")
    Logger.info("[Dungeon] Siege of Tempest Refuge: the finale (fall back, hold out)", zone_id: @world)
    gen = generator_pos(s)
    ship = fin["ships"][spec["defenders"] |> then(&if(&1 == "exile", do: "dominion", else: "exile"))]
    {sx, sy, sz} = gen

    ships =
      for {dx, dz} <- [{-fin["ship_radius"], 20.0}, {fin["ship_radius"], -20.0}] do
        {:spawn, ship, {sx + dx, sy + fin["ship_height"], sz + dz}, %{tag: :ships, faction: spec["attackers_faction"], level: level(ctx)}}
      end

    [{:public_event, :activate, spec["main_event"], spec["fall_back_objective"]}, {:timer, {:airstrike, :light}, 500}] ++ ships ++
      [{:set_flags, {:spawned, :ships}, %{passive: true, stationary: true, invulnerable: true}}]
  end

  # "Fall back to the Generator" done: "Hold out against the Assault".
  defp hold_out(s, _ctx) do
    spec = spec(s)
    mechanic("hold out", "airstrike")
    {[{:public_event, :activate, spec["main_event"], spec["hold_out_objective"]}, {:cancel_timer, {:airstrike, :light}}, {:timer, {:airstrike, :heavy}, 500}], %{s | phase: :finale2}}
  end

  # "Hold out" done: the airstrike stops, the debriefing begins.
  defp debrief(s, _ctx) do
    mechanic("debrief", "start")

    {[{:cancel_timer, {:airstrike, :heavy}}, {:despawn, {:spawned, :ships}}, {:public_event, :start, spec(s)["debrief_event"]}],
     %{s | phase: :debrief, current: nil}}
  end

  # The debriefing's steps: the scout, then the commander, then the listening window (34 s) that ends the event.
  defp debrief_objective(objective, :succeeded, s, _ctx) do
    d = adventure()["debrief"][spec(s)["defenders"]]
    event = spec(s)["debrief_event"]

    cond do
      objective == d["scout_objective"] -> {[{:public_event, :activate, event, d["talk_objective"]}], s}
      objective == d["talk_objective"] -> {[{:public_event, :activate, event, d["listen_objective"]}], s}
      true -> :ok
    end
  end

  defp debrief_objective(_objective, _status, _s, _ctx), do: :ok

  defp win(s, ctx) do
    spec = spec(s)
    elapsed = now(ctx) - s.started_at
    Logger.info("[Dungeon] Siege of Tempest Refuge won in #{div(elapsed, 1000)} s (integrity #{round(s.integrity)}, #{s.deaths} deaths)", zone_id: @world)
    {[{:public_event, :complete, spec["main_event"], :success}, {:cancel_timers}], %{s | complete: true, phase: :done}}
  end

  defp lose(s, ctx) do
    spec = spec(s)
    Logger.info("[Dungeon] Siege of Tempest Refuge lost: the second generator fell", zone_id: @world)
    mechanic("lost", "second generator")
    fails = for tier <- ~w(bronze silver gold), do: {:public_event, :fail, spec["main_event"], spec["medal_objectives"][tier]}
    {clear, s} = clear_field(s, ctx)
    {clear ++ fails ++ [{:public_event, :complete, spec["main_event"], :failure}, {:cancel_timers}], %{s | complete: true, phase: :lost}}
  end

  defp finished_main(result, s, ctx) do
    {world, _} = Context.zone(ctx)
    spec = spec(s)
    event = BezgelorWorld.Zone.PublicEvents.get(ctx.z).events[spec["main_event"]]
    points = if event, do: BezgelorWorld.PublicEvent.medal_points(event), else: 0
    medal = if event && result == :success, do: BezgelorWorld.PublicEvent.medal_tier(event, 0), else: 0

    for p <- Context.players(ctx) do
      Bezgelor.Events.emit(:instance_completed, %{
        character_id: p.character_id,
        world_id: world,
        difficulty: Encounter.difficulty(ctx),
        duration_s: div(now(ctx) - s.started_at, 1000),
        medal: medal,
        medal_points: points,
        deaths: s.deaths,
        challenges: 0,
        outcome: to_string(result)
      })
    end

    Logger.info("[Dungeon] Siege of Tempest Refuge finished: #{result}, medal #{medal}, integrity #{round(s.integrity)}, #{s.deaths} deaths", zone_id: world)
    {[{:match, :finish, if(result == :success, do: :success, else: :failure)}, {:cancel_timers}], %{s | complete: true}}
  end

  # -- the generator -----------------------------------------------------------------------------------------------------------------------

  # The integrity changes (a bomb, a tank, a signal): the bar, the creature's health, the medals; at 0 the generator falls.
  defp set_integrity(s, value, ctx) do
    adv = adventure()
    spec = spec(s)
    value = value |> max(0.0) |> min(100.0)
    gold = if veteran?(ctx), do: adv["generator"]["gold_veteran"], else: adv["generator"]["gold"]
    shown = round(value)

    bar =
      if shown == s.reported_integrity,
        do: [],
        else: [{:public_event, :set, spec["main_event"], {spec["integrity_objective"], shown}}] ++ if(s.generator, do: [{:set_health, s.generator, {:pct, max(value, 1.0)}}], else: [])

    s = %{s | integrity: value, reported_integrity: shown}
    {fails, s} = if value <= gold and s.theatre == 0, do: fail_medal(s, "gold"), else: {[], s}

    cond do
      value <= 0.0 and s.theatre == 0 and not s.bridge ->
        fallen(s, bar ++ fails, ctx)

      value <= 0.0 and s.theatre == 1 and s.phase != :lost ->
        {lost, s} = lose(s, ctx)
        {bar ++ fails ++ lost, s}

      true ->
        {bar ++ fails, s}
    end
  end

  defp fail_medal(s, tier) do
    if MapSet.member?(s.failed_medals, tier) do
      {[], s}
    else
      mechanic("medal", "#{tier} lost")
      {[{:public_event, :fail, spec(s)["main_event"], spec(s)["medal_objectives"][tier]}], %{s | failed_medals: MapSet.put(s.failed_medals, tier)}}
    end
  end

  # The first generator falls: the silver goes with it, the division is lost, and the group has to cross the bridge to Skywatch.
  defp fallen(s, actions, ctx) do
    spec = spec(s)
    mechanic("generator fell", "round #{s.rounds_done + 1}")
    Logger.info("[Dungeon] Siege of Tempest Refuge: the generator fell; the group falls back across the bridge", zone_id: @world)
    {silver, s} = fail_medal(s, "silver")
    interrupted = s.current
    {clear, s} = clear_field(s, ctx)
    stop = if interrupted, do: [{:public_event, :complete, interrupted, :failure}], else: []
    s = %{s | bridge: true, phase: :bridge, interrupted: interrupted, current: nil}
    {actions ++ silver ++ clear ++ stop ++ [{:public_event, :start, spec["bridge_event"]}], s}
  end

  defp bridge_started(s, _ctx) do
    Logger.info("[Dungeon] Siege of Tempest Refuge: cross the bridge", zone_id: @world)
    hazard_on(s, :artillery)
  end

  # Everybody is across: the second generator, the flags, the turrets and the troopers at Skywatch; the interrupted round begins again.
  defp crossed(s, ctx) do
    adv = adventure()
    spec = spec(s)
    mechanic("bridge crossed", "round #{s.rounds_done + 1}")
    {off, s} = hazard_off(s, :artillery)
    removals = [{:despawn, {:spawned, :generator}}, {:despawn, {:spawned, :flags}}, {:despawn, {:spawned, :turrets}}, {:despawn, {:spawned, :troops}}]
    survivors = for {_g, t} <- s.troops, t.alive, do: %{tier: t.tier, lane: t.lane, deployed: true}
    queue = survivors ++ List.duplicate(%{tier: "grunt", lane: nil, deployed: false}, max(adv["troops"]["count"] - length(survivors), 0))

    s = %{s | theatre: 1, bridge: false, phase: :round, integrity: 100.0, reported_integrity: 100, generator: nil, flags: %{}, turrets: %{}, troops: %{}, queue: queue}
    interrupted = s.interrupted || Enum.at(s.rounds, s.rounds_done)
    reset_bar = [{:public_event, :set, spec["main_event"], {spec["integrity_objective"], 100}}]

    {next, s} =
      if s.rounds_done >= adv["rounds"],
        do: start_finale(s, ctx),
        else: begin_division(interrupted, s, ctx)

    {off ++ removals ++ defences(s, ctx) ++ reset_bar ++ next, %{s | interrupted: nil}}
  end

  # -- ticks ---------------------------------------------------------------------------------------------------------------------------------

  @impl true
  def on_timer(:tick, _data, ctx) do
    s = state(ctx)

    if s.side == nil or s.complete do
      :ok
    else
      {a1, s} = combat(s, ctx)
      {a2, s} = morale_tick(s, ctx)
      {a3, s} = fatigue_tick(s, ctx)
      {a4, s} = fuses(s, ctx)
      {a5, s} = reorder(s, ctx)
      {a1 ++ a2 ++ a3 ++ a4 ++ a5 ++ [{:timer, :tick, @tick_ms}], s}
    end
  end

  def on_timer({:hazard, kind}, _data, ctx), do: hazard_fall(kind, state(ctx), ctx)
  def on_timer({:airstrike, mode}, _data, ctx), do: airstrike(mode, state(ctx), ctx)
  def on_timer({:hazard_gone, tag}, _data, _ctx), do: [{:despawn, {:spawned, tag}}]
  def on_timer({:clear, guids}, _data, _ctx), do: for(guid <- guids, do: {:despawn, guid})

  def on_timer({:plant, guid}, _data, ctx) do
    s = state(ctx)

    with true <- Map.has_key?(s.attackers, guid), v when not is_nil(v) <- Context.creature(ctx, guid), true <- v.alive? do
      adv = adventure()
      [{:spawn, adv["saboteur"]["charge"], Defence.toward(generator_pos(s), v.position, 3.0), %{tag: :bombs, faction: 219, level: level(ctx)}}]
    else
      _ -> :ok
    end
  end

  def on_timer({:retry, event}, _data, ctx), do: begin_division(event, %{state(ctx) | current: nil}, ctx)
  def on_timer(_name, _data, _ctx), do: :ok

  # The exchange of blows (see `Defence`), the generator's integrity, the dead.
  defp combat(%{phase: phase} = s, _ctx) when phase in [:wait, :position, :regroup, :debrief, :done, :lost], do: {[], s}

  defp combat(s, ctx) do
    adv = adventure()
    cfg = adv["combat"]
    t = now(ctx)

    attackers =
      for {guid, a} <- s.attackers, v = Context.creature(ctx, guid), v.alive?, do: %{guid: guid, pos: v.position, b: a.b, in_combat?: v.in_combat?}

    gone = for {guid, _} <- s.attackers, not Enum.any?(attackers, &(&1.guid == guid)), do: guid

    troopers =
      for {guid, tr} <- s.troops, tr.alive, v = Context.creature(ctx, guid), v.alive?,
          do: %{guid: guid, pos: v.position, kind: :trooper, damage: Troops.damage(adv, tr.tier, cfg["tick_ms"]), range: Troops.range(adv, tr.tier), disabled?: false, tier: tr.tier, health: v.health, max_health: v.max_health}

    dead_troopers = for {guid, tr} <- s.troops, tr.alive, not Enum.any?(troopers, &(&1.guid == guid)), do: guid

    turrets =
      for {guid, tu} <- s.turrets, v = Context.creature(ctx, guid), v.alive?,
          do: %{guid: guid, pos: v.position, kind: :turret, damage: cfg["turret_damage"], range: cfg["turret_range"], disabled?: tu.disabled_until > t}

    scale = cfg["difficulty_scale"][Encounter.difficulty(ctx)] || 1.0

    result =
      Defence.exchange(%{attackers: attackers, defenders: troopers ++ turrets}, %{
        generator: generator_pos(s),
        scale: scale,
        tick_ms: cfg["tick_ms"],
        plant_range: adv["saboteur"]["plant_range"],
        sabotage_range: cfg["sabotage_range"],
        buster_range: cfg["buster_range"],
        planted: MapSet.to_list(s.planted)
      })

    hurts =
      for {g, dmg} <- result.to_attackers, do: {:hurt, g, dmg, nil}

    hurts = hurts ++ for {g, dmg} <- result.to_defenders, do: {:hurt, g, dmg, nil}

    medics = medic_heals(troopers, adv)
    sabotaged = for g <- result.sabotage, do: {:apply_aura, g, 44_807}

    # a Saboteur sets up the bomb for eight seconds (Spell4 29237); one that dies first plants nothing
    bombs =
      Enum.flat_map(result.plant, fn g ->
        [{:cast, g, adv["saboteur"]["setup_spell"], :self}, {:timer, {:plant, g}, adv["saboteur"]["setup_ms"]}]
      end)

    s = %{
      s
      | attackers: Map.drop(s.attackers, gone),
        troops: Enum.reduce(dead_troopers, s.troops, fn g, acc -> Map.update!(acc, g, &%{&1 | alive: false}) end),
        planted: Enum.reduce(result.plant, s.planted, &MapSet.put(&2, &1)),
        turrets: Enum.reduce(result.sabotage, s.turrets, fn g, acc -> Map.update!(acc, g, &%{&1 | disabled_until: t + cfg["sabotage_ms"]}) end)
    }

    if dead_troopers != [], do: mechanic("troopers lost", "#{length(dead_troopers)}")

    loss = result.generator + if(result.arrived != [], do: 100.0, else: 0.0)
    {bar, s} = if loss > 0, do: set_integrity(s, s.integrity - loss, ctx), else: {[], s}
    {hurts ++ medics ++ sabotaged ++ bombs ++ bar, s}
  end

  defp medic_heals(troopers, adv) do
    for m <- troopers, h = Troops.heal(adv, m.tier), h > 0, t <- troopers, t.guid != m.guid, Defence.dist(m.pos, t.pos) <= 26.0, t.health < t.max_health do
      {:set_health, t.guid, min(t.health + round(t.max_health * h), t.max_health)}
    end
  end

  # Bombs that go off.
  defp fuses(s, ctx) do
    t = now(ctx)
    due = for {g, at} <- s.charges, at <= t, do: g

    if due == [] do
      {[], s}
    else
      damage = adventure()["saboteur"]["bomb_damage"]
      mechanic("bomb", "#{length(due)} exploded")
      s = %{s | charges: Map.drop(s.charges, due)}
      {bar, s} = set_integrity(s, s.integrity - damage * length(due), ctx)
      {for(g <- due, do: {:despawn, g}) ++ bar, s}
    end
  end

  # Attackers that stopped on the way (back from a fight with the group) are sent on again, at most every six seconds.
  defp reorder(%{phase: :round} = s, ctx) do
    t = now(ctx)

    {actions, attackers} =
      Enum.reduce(s.attackers, {[], s.attackers}, fn {guid, a}, {acts, map} ->
        v = Context.creature(ctx, guid)

        if v && v.alive? && not v.in_combat? && t - a.ordered_at >= 6_000 do
          {target, speed} = march(a, s, v.position)

          if Defence.dist(v.position, target) > 4.0,
            do: {[{:move_to, guid, target, speed} | acts], Map.put(map, guid, %{a | target: target, ordered_at: t})},
            else: {acts, map}
        else
          {acts, map}
        end
      end)

    {actions, %{s | attackers: attackers}}
  end

  defp reorder(s, _ctx), do: {[], s}

  # -- morale and fatigue -------------------------------------------------------------------------------------------------------------------

  defp morale_tick(%{phase: phase} = s, _ctx) when phase in [:wait, :done, :lost], do: {[], s}

  defp morale_tick(s, ctx) do
    cfg = adventure()["morale"]
    morale_changed(%{s | morale: Morale.drain(s.morale, cfg, @tick_ms / 1000)}, ctx)
  end

  defp morale_changed(s, ctx) do
    cfg = adventure()["morale"]
    tier = Morale.tier(s.morale, cfg)

    if tier == s.morale_tier do
      {[], s}
    else
      diff = Encounter.difficulty(ctx)
      old = Morale.aura(cfg, s.morale_tier, diff)
      new = Morale.aura(cfg, tier, diff)
      mechanic("morale", Morale.name(tier))
      Logger.info("[Dungeon] Siege of Tempest Refuge: the group is #{Morale.name(tier)} (morale #{round(s.morale)})", zone_id: @world)
      {(old && [{:remove_aura, :players, old}] || []) ++ (new && [{:apply_aura, :players, new}] || []), %{s | morale_tier: tier}}
    end
  end

  defp morale_auras(guids, s, ctx) do
    case Morale.aura(adventure()["morale"], s.morale_tier, Encounter.difficulty(ctx)) do
      nil -> []
      aura -> for g <- guids, do: {:apply_aura, g, aura}
    end
  end

  # A dead player who is back on their feet: Combat Fatigue (a stun of 8, 16, 24 s by the number of deaths) and Second Wind.
  defp fatigue_tick(%{dead: dead} = s, ctx) do
    if MapSet.size(dead) == 0 do
      {[], s}
    else
      cfg = adventure()["fatigue"]

      back = for g <- dead, p = Context.player(ctx, g), p.alive?, do: g
      actions = for g <- back, n = min(s.death_counts[g] || 1, 3), a <- [{:apply_aura, g, Enum.at(cfg["spells"], n - 1)}, {:apply_aura, g, Enum.at(cfg["second_wind"], n - 1)}], do: a
      if back != [], do: mechanic("fatigue", "#{length(back)} back")
      {actions, %{s | dead: Enum.reduce(back, dead, &MapSet.delete(&2, &1))}}
    end
  end

  @impl true
  def on_unit_death(%{type: :player} = player, _killer, ctx) do
    s = state(ctx)

    if s.side == nil or s.complete do
      :ok
    else
      cfg = adventure()["morale"]
      count = (s.death_counts[player.guid] || 0) + 1
      Logger.info("[Dungeon] Siege of Tempest Refuge: #{player.name} died (#{s.deaths + 1} deaths)", zone_id: @world)

      morale_changed(
        %{s | morale: Morale.death(s.morale, cfg), deaths: s.deaths + 1, death_counts: Map.put(s.death_counts, player.guid, count), dead: MapSet.put(s.dead, player.guid)},
        ctx
      )
    end
  end

  def on_unit_death(%{type: :creature, guid: guid}, _killer, ctx) do
    s = state(ctx)

    cond do
      Map.has_key?(s.attackers, guid) -> {[], %{s | attackers: Map.delete(s.attackers, guid)}}
      Map.has_key?(s.troops, guid) -> {[], %{s | troops: Map.update!(s.troops, guid, &%{&1 | alive: false})}}
      Map.has_key?(s.turrets, guid) -> {[], %{s | turrets: Map.delete(s.turrets, guid)}}
      true -> :ok
    end
  end

  def on_unit_death(_unit, _killer, _ctx), do: :ok

  # -- hazards: the barrage, the mines, the airstrike ------------------------------------------------------------------------------------------

  defp hazard_on(s, kind), do: {[{:timer, {:hazard, kind}, 1_500}], %{s | hazards: Map.put(s.hazards, kind, true)}}

  defp hazard_off(s, :mines),
    do: {[{:cancel_timer, {:hazard, :mines}}, {:despawn, {:spawned, :siege_mines}}], %{s | hazards: Map.delete(s.hazards, :mines), mines: 0}}

  defp hazard_off(s, kind), do: {[{:cancel_timer, {:hazard, kind}}], %{s | hazards: Map.delete(s.hazards, kind)}}

  defp hazard_fall(:artillery, s, ctx), do: strike(adventure()["hazards"]["artillery"], s.hazards[:artillery], :artillery, ctx)

  defp hazard_fall(:mines, s, ctx) do
    h = adventure()["hazards"]["mines"]

    if s.hazards[:mines] do
      targets = Enum.take_random(live_players(ctx), h["count"])
      room = max(h["cap"] - s.mines, 0)

      laid =
        for {p, i} <- Enum.with_index(Enum.take(targets, room)) do
          a = i * 2.1
          {:spawn, h["creature"], offset(p.position, 6.0 * :math.cos(a), 6.0 * :math.sin(a)), %{tag: :siege_mines, faction: 691, level: level(ctx)}}
        end

      {laid ++ [{:timer, {:hazard, :mines}, h["every_ms"]}], %{s | mines: s.mines + length(laid)}}
    else
      :ok
    end
  end

  defp airstrike(mode, _s, ctx) do
    h = adventure()["hazards"]["artillery"]
    f = adventure()["finale"]["airstrike"]
    {count, every} = if mode == :heavy, do: {f["count"], f["every_ms"]}, else: {f["fall_back_count"], f["every_fall_back_ms"]}
    strike(%{h | "count" => count, "every_ms" => every}, true, {:airstrike, mode}, ctx)
  end

  # Strikes fall on random players: an invisible caster at the player's place casts the telegraph and is gone after the spell.
  defp strike(_h, nil, _name, _ctx), do: :ok

  defp strike(h, _on, name, ctx) do
    targets = Enum.take_random(live_players(ctx), h["count"])

    falls =
      for p <- targets, n = :erlang.unique_integer([:positive]) do
        tag = String.to_atom("sg_hz_#{n}")

        [
          {:spawn, h["caster"], p.position, %{tag: tag, level: level(ctx), faction: h["faction"]}},
          {:cast, {:spawned, tag}, h["spell"], :self},
          {:timer, {:hazard_gone, tag}, h["linger_ms"]}
        ]
      end

    timer = if is_tuple(name), do: name, else: {:hazard, name}
    List.flatten(falls) ++ [{:timer, timer, h["every_ms"]}]
  end

  defp live_players(ctx), do: Enum.filter(Context.players(ctx), & &1.alive?)

  # -- helpers ----------------------------------------------------------------------------------------------------------------------------------

  defp mechanic(name, outcome),
    do: Bezgelor.Events.emit(:encounter_mechanic, %{character_id: nil, name: "Siege of Tempest Refuge", mechanic: name, outcome: to_string(outcome)})
end
