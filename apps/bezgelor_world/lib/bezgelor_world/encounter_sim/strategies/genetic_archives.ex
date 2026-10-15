defmodule BezgelorWorld.EncounterSim.Strategies.GeneticArchives do
  @moduledoc """
  How a simulated raid (20 bots, `EncounterSim.Raid.composition(20, healers: 5)`) plays the
  Genetic Archives, following the guides (`docs/raids/genetic-archives.md`):

    * **Experiment X-89**: everyone stays on standing platforms (spots snap to
      the nearest one; a dodge never steps off the floor); the Corruption
      Globule's target runs to the edge platform farthest from the boss; the
      Strain Bomb's carrier jumps off the edge ("jumps off and is launched
      back up").
    * **Kuralak**: when she hides, everyone goes to her (the pillar duty) and
      interrupts; during Outbreak everyone runs to the nearest spot outside
      its telegraph (the pillar shadows); cocoons are interrupted.
    * **Phagetech Prototypes**: the Gravitational Singularity, then the
      constructs, then the active bot with the least health; one bot per
      Catalyst Node stands in it.
    * **Phage Maw**: before the pull every non-tank carries one battery to a
      generator (18 bots, 18 batteries); on the ground the bombs first; for
      Crater everyone stacks on the shield.
    * **Phageborn Convergence**: the Pods or Incubators of a midphase first,
      then one boss at a time (the lowest health); the group fights around
      its target.
    * **Dreadphage Ohmna**: the leeches first (the cores), then tentacles,
      mutations and Maws, then her. Before the pull the four Malfunctioning
      minibosses die (the seal).

  Lethal mechanics are always avoided (`dodge_chance/3` 1.0): Outbreak,
  Crater; others use the run's `dodge`.
  """
  use BezgelorWorld.EncounterSim.Strategy

  alias BezgelorCore.Telegraph
  alias BezgelorWorld.EncounterSim.Strategy
  alias BezgelorWorld.Scripts.GeneticArchives.{ExperimentX89, PhageMaw}
  alias BezgelorWorld.Zone.Instance

  @seal [56_174, 56_106, 54_935, 55_066]
  @outbreak 60_623
  @cocoon 53_535
  @singularity 58_500
  @catalyst 58_502
  @constructs [54_056, 54_055]
  @bomb 54_289
  @mega_adds [53_324, 53_307]
  @leech 49_695
  @ohmna_adds [54_609, 49_503, 50_841, 50_842, 50_843, 50_844, 62_881]
  @lethal [@outbreak, 60_442]
  # X-89's frontal casts (Shattering Shockwave, Repugnant Spew): he turns to whoever
  # he last cast at, so the side formation is not enough; a raid watches for them.
  @x89_frontal [47_271, 47_351]

  @impl true
  def prepare(zone, "dreadphage_ohmna", bots) do
    for id <- @seal, c <- Instance.creatures_in_range(zone, {2793.0, -340.0, -120.0}, 2_000.0, false), c.entity.creature_id == id, c.ai.state != :dead do
      Instance.damage_creature(zone, c.entity.guid, hd(bots).guid, c.entity.health + 1)
    end

    Process.sleep(1_000)
    :ok
  end

  def prepare(_zone, _encounter, _bots), do: :ok

  # -- before the pull -----------------------------------------------------------------------

  @impl true
  def start_position(bot, %{encounter: "phage_maw", boss: %{script_state: %{stage: :shielded} = s}} = snap) do
    battery_route(bot, s, snap) || Strategy.default_start(bot, snap)
  end

  def start_position(bot, snap), do: Strategy.default_start(bot, snap)

  # Non-tank k carries battery k to generator k div 6.
  defp battery_route(%{role: :tank}, _s, _snap), do: nil

  defp battery_route(bot, s, snap) do
    k = non_tank_index(bot, snap)
    {generators, batteries} = PhageMaw.layout(s.anchor)

    cond do
      k == nil or k >= length(batteries) -> nil
      MapSet.member?(Map.get(s, :delivered, MapSet.new()), bot.guid) -> nil
      Map.has_key?(s.carrying, bot.guid) -> Enum.at(generators, min(div(k, 6), 2))
      true -> Enum.at(batteries, k)
    end
  end

  defp non_tank_index(bot, snap) do
    snap.players
    |> Map.values()
    |> Enum.reject(&(&1.role == :tank))
    |> Enum.sort_by(& &1.index)
    |> Enum.find_index(&(&1.guid == bot.guid))
  end

  # -- positions ---------------------------------------------------------------------------------

  @impl true
  def position(bot, %{encounter: "experiment_x89", boss: %{script_state: %{hexes: hexes} = s}} = snap) do
    me = snap.players[bot.guid]

    cond do
      match?(%{target: g} when g == bot.guid, s.bomb) -> off_the_edge(bot, s, snap)
      match?(%{target: g} when g == bot.guid, s.globule) -> route(me, far_edge(hexes, snap.boss.position), hexes)
      bot.role == :tank and s.phase != nil -> route(me, edge_spot(bot, s, snap) || snap_to_floor(Strategy.default_position(bot, snap), hexes, bot), hexes)
      bot.role == :tank -> snap_to_floor(Strategy.default_position(bot, snap), hexes, bot)
      true -> route(me, snap_to_floor(behind(bot, snap), hexes, bot), hexes)
    end
  end

  def position(bot, %{encounter: "kuralak", boss: %{script_state: %{hidden: true}, position: bp}}) when bot.role != :healer,
    do: Strategy.offset(bp, {1.0, 0.0}, 4.0, bot.index * 0.31)

  def position(bot, %{encounter: "kuralak"} = snap) do
    case {outbreak(snap), cocoon_duty(bot, snap)} do
      {%{} = t, _} -> shadow_spot(bot, t, snap)
      {nil, %{position: p}} -> Strategy.offset(p, {1.0, 0.0}, 2.0, bot.index * 0.7)
      _ -> Strategy.default_position(bot, snap)
    end
  end


  def position(bot, %{encounter: "phagetech_prototypes"} = snap) do
    nodes = snap.enemies |> Enum.filter(&(&1.creature_id == @catalyst and &1.alive?)) |> Enum.sort_by(& &1.guid)
    k = non_tank_index(bot, snap)

    case k && Enum.at(nodes, k) do
      %{position: p} -> p
      _ -> around(bot, snap, target(bot, snap))
    end
  end

  def position(bot, %{encounter: "phage_maw", boss: %{script_state: %{stage: :crater, shield_carrier: c}}} = snap) when is_integer(c) do
    case snap.players[c] do
      %{position: p} -> if bot.guid == c, do: nil, else: Strategy.offset(p, {1.0, 0.0}, 2.0, bot.index * 0.33)
      _ -> nil
    end
  end

  def position(bot, %{encounter: encounter} = snap) when encounter in ["phageborn_convergence", "dreadphage_ohmna", "phage_maw"],
    do: around(bot, snap, target(bot, snap))

  def position(bot, snap), do: Strategy.default_position(bot, snap)

  # The default spots, around `target` instead of the boss.
  defp around(bot, snap, %{position: _} = target), do: Strategy.default_position(bot, %{snap | boss: Map.put(target, :alive?, true)})
  defp around(bot, snap, _), do: Strategy.default_position(bot, snap)

  # -- X-89's floor ----------------------------------------------------------------------------

  # Behind him, seen from the tank: the Shattering Shockwave line runs from him
  # through the tank to the edge (it takes the last platform it touches, so the
  # tank on the outer ring points it outwards), and Resounding Shout's knockback
  # pushes the raid inwards, onto more floor. Melee at 5 m, ranged at 12-18 m,
  # spread over +-40 degrees.
  defp behind(bot, %{boss: %{position: bp, script_state: %{anchor: anchor}}} = snap) do
    tank = Enum.find(Map.values(snap.players), &(&1.role == :tank and &1.alive?))
    dir = if tank, do: Strategy.direction(tank.position, bp), else: Strategy.direction(bp, anchor)
    distance = if(bot.range < 6.0, do: 5.0, else: 12.0 + rem(bot.index, 4) * 2.0)
    Strategy.offset(bp, dir, distance, (rem(bot.index, 9) - 4) * 0.17)
  end

  defp behind(bot, snap), do: Strategy.default_position(bot, snap)

  # "The main tank kites the boss along the edge" (reference): the tank holds a
  # standing platform of the outer ring (64-77 m out), the one nearest to it, so
  # the Shockwaves aimed at it take outer platforms and the Strain Bomb's
  # carrier is a few steps from the edge.
  defp edge_spot(bot, s, snap) do
    {ax, ay, az} = s.anchor

    with %{position: {px, _, pz}} <- snap.players[bot.guid],
         [_ | _] = ring <-
           Enum.filter(s.hexes, fn {_, {hx, hz}} ->
             d = :math.sqrt((hx - ax) * (hx - ax) + (hz - az) * (hz - az))
             d >= 64.0 and d <= 77.0
           end) do
      {_, {hx, hz}} = Enum.min_by(ring, fn {_, {hx, hz}} -> (hx - px) * (hx - px) + (hz - pz) * (hz - pz) end)
      {hx, ay, hz}
    else
      _ -> nil
    end
  end

  defp snap_to_floor(nil, _hexes, _bot), do: nil

  defp snap_to_floor({x, y, z} = spot, hexes, bot) do
    if ExperimentX89.platform_at(hexes, spot) do
      spot
    else
      case Enum.min_by(hexes, fn {_, {hx, hz}} -> (hx - x) * (hx - x) + (hz - z) * (hz - z) end, fn -> nil end) do
        {_, {hx, hz}} -> {hx + :math.cos(bot.index * 1.3) * 3.0, y, hz + :math.sin(bot.index * 1.3) * 3.0}
        nil -> spot
      end
    end
  end

  # The edge platform farthest from the boss, 9 m from its centre towards its
  # standing neighbour nearest the boss: still on it (its apothem is 9.5 m), and
  # within that neighbour's 11 m when it goes, so the target doesn't fall.
  defp far_edge(hexes, {bx, by, bz} = boss) do
    case Enum.max_by(hexes, fn {_, {hx, hz}} -> (hx - bx) * (hx - bx) + (hz - bz) * (hz - bz) end, fn -> nil end) do
      {_, {hx, hz} = edge} ->
        neighbours = for {_, {nx, nz} = c} <- hexes, c != edge, (nx - hx) * (nx - hx) + (nz - hz) * (nz - hz) < 21.0 * 21.0, do: c

        toward =
          case Enum.min_by(neighbours, fn {nx, nz} -> (nx - bx) * (nx - bx) + (nz - bz) * (nz - bz) end, fn -> nil end) do
            {nx, nz} -> {nx, by, nz}
            nil -> boss
          end

        {dx, dz} = Strategy.direction({hx, by, hz}, toward)
        {hx + dx * 9.0, by, hz + dz * 9.0}

      nil ->
        nil
    end
  end

  # A path over standing platforms: straight to `spot` when the line stays on the
  # floor (sampled every 3 m), else to the neighbouring platform from which it is
  # nearest (the bots walk in straight lines; a gap is a fall).
  defp route(nil, spot, _hexes), do: spot
  defp route(_me, nil, _hexes), do: nil

  defp route(%{position: from}, {_, y, _} = spot, hexes) do
    if clear?(hexes, from, spot) do
      spot
    else
      {fx, _, fz} = from

      hexes
      |> Enum.map(fn {_, {hx, hz}} -> {hx, y, hz} end)
      |> Enum.filter(fn {hx, _, hz} = c -> (hx - fx) * (hx - fx) + (hz - fz) * (hz - fz) < 22.0 * 22.0 and clear?(hexes, from, c) end)
      |> Enum.min_by(&Telegraph.distance(&1, spot), fn -> spot end)
    end
  end

  defp clear?(hexes, from, to) do
    n = max(trunc(Telegraph.distance(from, to) / 3.0), 1)
    {fx, fy, fz} = from
    {tx, _, tz} = to
    Enum.all?(0..n, fn i -> ExperimentX89.platform_at(hexes, {fx + (tx - fx) * i / n, fy, fz + (tz - fz) * i / n}) != nil end)
  end

  defp off_the_edge(bot, s, snap) do
    {ax, ay, az} = s.anchor

    case snap.players[bot.guid] do
      %{position: p} ->
        {dx, dz} = Strategy.direction(s.anchor, p)
        {ax + dx * 118.0, ay, az + dz * 118.0}

      _ ->
        nil
    end
  end

  @impl true
  # A dodge lands on a standing platform, by a line that stays on the floor.
  def safe_spot?(bot, position, %{encounter: "experiment_x89", boss: %{script_state: %{hexes: hexes} = s}} = snap) do
    match?(%{target: g} when g == bot.guid, s.bomb) or
      case snap.players[bot.guid] do
        %{position: from} -> clear?(hexes, from, position)
        nil -> ExperimentX89.platform_at(hexes, position) != nil
      end
  end

  def safe_spot?(_bot, _position, _snap), do: true

  # -- Kuralak: Outbreak's shadows ----------------------------------------------------------------

  defp outbreak(snap), do: Enum.find(snap.telegraphs, &(&1.spell4_id == @outbreak))

  defp shadow_spot(bot, t, snap) do
    me = snap.players[bot.guid]
    center = (snap.boss && snap.boss.position) || snap.anchor
    {cx, cy, cz} = center

    candidates =
      for r <- [38.0, 42.0, 46.0, 52.0, 58.0], k <- 0..71 do
        a = k * :math.pi() / 36
        {cx + r * :math.cos(a), cy, cz + r * :math.sin(a)}
      end

    safe = Enum.reject(candidates, &Telegraph.inside?(t.telegraph, &1, 1.0))

    case {me, safe} do
      {%{position: p}, [_ | _]} -> Enum.min_by(safe, &Telegraph.distance(&1, p))
      _ -> nil
    end
  end

  # -- targets ----------------------------------------------------------------------------------

  @impl true
  def target(_bot, %{encounter: "phagetech_prototypes"} = snap) do
    first(snap, [@singularity]) || first(snap, @constructs) ||
      snap.enemies
      |> Enum.filter(&(&1.alive? and not &1.invulnerable? and &1.creature_id in [54_029, 54_030, 54_031, 54_032]))
      |> Enum.min_by(& &1.health_pct, fn -> nil end) ||
      Strategy.default_target(nil, snap)
  end

  def target(_bot, %{encounter: "phage_maw"} = snap), do: first(snap, [@bomb]) || Strategy.default_target(nil, snap)

  def target(_bot, %{encounter: "phageborn_convergence"} = snap) do
    first(snap, @mega_adds) ||
      snap.enemies
      |> Enum.filter(&(&1.alive? and not &1.invulnerable? and &1.creature_id in [52_963, 52_964, 52_968, 52_970, 52_971]))
      |> Enum.min_by(&{Float.round(&1.health_pct / 1, 0), &1.guid}, fn -> nil end) ||
      Strategy.default_target(nil, snap)
  end

  def target(bot, %{encounter: "dreadphage_ohmna"} = snap) do
    # Damage dealers take the adds; tanks and healers stay on her.
    adds = if bot.role == :dps, do: first(snap, [@leech]) || first(snap, @ohmna_adds), else: nil
    adds || Strategy.default_target(nil, snap)
  end

  # Kuralak: the cocoons first (an egged player dies when Putrid Discharge lands).
  def target(bot, %{encounter: "kuralak"} = snap) do
    if bot.role == :dps, do: first(snap, [@cocoon]) || Strategy.default_target(nil, snap), else: Strategy.default_target(nil, snap)
  end

  def target(bot, snap), do: Strategy.default_target(bot, snap)

  defp first(snap, ids) do
    snap.enemies
    |> Enum.filter(&(&1.creature_id in ids and &1.alive? and not &1.invulnerable?))
    |> Enum.min_by(&Telegraph.distance(&1.position, (snap.boss && snap.boss.position) || snap.anchor), fn -> nil end)
  end

  @impl true
  def interrupt_target(bot, %{encounter: "kuralak"} = snap) do
    me = snap.players[bot.guid]

    cocoon =
      snap.enemies
      |> Enum.filter(&(&1.creature_id == @cocoon and &1.interruptible?))
      |> Enum.min_by(&Telegraph.distance(&1.position, (me && me.position) || snap.anchor), fn -> nil end)

    cocoon || Strategy.default_interrupt_target(bot, snap)
  end

  def interrupt_target(bot, snap), do: Strategy.default_interrupt_target(bot, snap)

  @impl true
  # X-89: the formation is kept (a bot in reach where it stands would stay on a
  # platform that the next bomb takes).
  def must_position?(bot, %{encounter: "experiment_x89", boss: %{script_state: %{hexes: hexes}}} = snap) do
    me = snap.players[bot.guid]
    spot = position(bot, snap)

    me != nil and spot != nil and
      (ExperimentX89.platform_at(hexes, me.position) == nil or Telegraph.distance(me.position, spot) > 10.0 or
         bot.guid in x89_targets(snap.boss.script_state))
  end

  def must_position?(_bot, %{encounter: "kuralak", boss: %{script_state: %{hidden: true}}}), do: true

  def must_position?(bot, %{encounter: "kuralak"} = snap), do: outbreak(snap) != nil or cocoon_duty(bot, snap) != nil
  def must_position?(_bot, %{encounter: "phage_maw", boss: %{script_state: %{stage: :crater}}}), do: true

  def must_position?(bot, %{encounter: "phagetech_prototypes"} = snap) do
    k = non_tank_index(bot, snap)
    k != nil and Enum.count(snap.enemies, &(&1.creature_id == @catalyst and &1.alive?)) > k
  end

  def must_position?(_bot, _snap), do: false

  @impl true
  def dodge_chance(_bot, %{spell4_id: spell}, _snap) when spell in @lethal, do: 1.0
  def dodge_chance(_bot, %{spell4_id: spell}, %{encounter: "experiment_x89"}) when spell in @x89_frontal, do: 0.95
  def dodge_chance(_bot, _t, _snap), do: nil

  # The Convergence's Leader keeps cones on the ground for 30 to 60 s (Essence Rot, Piercing Vision: channels) and
  # Ohmna's Genetic Torrent is a twelve-second one: the raid steps out of them and stays out.
  @impl true
  def dodge_channels?(%{encounter: encounter}) when encounter in ["phageborn_convergence", "dreadphage_ohmna"], do: true
  def dodge_channels?(_snap), do: false

  defp x89_targets(s), do: for(k <- [:bomb, :globule], %{target: g} <- [Map.get(s, k)], do: g)

  # Cocoon duty: the damage dealers with an interrupt, two per cocoon (nearest
  # first), go to it so the Kick lands before Putrid Discharge does.
  defp cocoon_duty(%{role: :dps, kit: %{interrupt: [_ | _]}} = bot, snap) do
    cocoons = snap.enemies |> Enum.filter(&(&1.creature_id == @cocoon and &1.alive?)) |> Enum.sort_by(& &1.guid)

    duty =
      snap.players
      |> Map.values()
      |> Enum.filter(&(&1.role == :dps and &1.alive?))
      |> Enum.sort_by(& &1.index)
      |> Enum.find_index(&(&1.guid == bot.guid))

    if cocoons != [] and duty != nil and duty < 2 * length(cocoons), do: Enum.at(cocoons, rem(duty, length(cocoons)))
  end

  defp cocoon_duty(_bot, _snap), do: nil
end
