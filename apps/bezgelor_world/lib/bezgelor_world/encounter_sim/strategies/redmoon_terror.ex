defmodule BezgelorWorld.EncounterSim.Strategies.RedmoonTerror do
  @moduledoc """
  How a simulated raid (20 bots, `EncounterSim.Raid.composition(20, healers: 5)`) plays the Redmoon Terror,
  following RaidCore (`docs/raids/redmoon-terror.md`). The encounters that have not been given their own rules
  play the plain tank-and-spank default.

    * **Swabbie Ski'Li**: the raid follows him along the bridge (the default positions are relative to the boss);
      when the Shredder's warning names the safe lane every bot walks to the middle of that lane and holds
      there until the saw has gone, without stepping aside for other telegraphs, stopping to interrupt or waiting for a Risen's cone to pass.
    * **Robomination**: the Incineration Laser (a cast of 2 s, then a ten-second channelled beam) and the Trash
      Compactors' Crush are always stepped out of (the beam is kept out of): both are lethal.
    * **Mordechai Redmoon**: when the airlock opens (the boss script's `airlock` state) every bot goes to one
      of the four Airlock Anchors, five to an anchor (bot k to anchor k mod 4, 1 m from it), and holds
      there until it closes; the rest of the fight is the default (tank in front, melee behind, ranged on
      the back half, every telegraph dodged).
    * **The Starmap** is started by a bot activating the Navigation Core (the holo panel) before the pull.
  """
  use BezgelorWorld.EncounterSim.Strategy

  alias BezgelorCore.Telegraph
  alias BezgelorWorld.EncounterSim.Strategy
  alias BezgelorWorld.Scripts.RedmoonTerror.{Mordechai, Swabbie}
  alias BezgelorWorld.Zone.Instance

  @navigation_core 73_622
  @lethal [75_618, 75_496, 75_120]
  @eye 66_021
  @flail 66_083
  @cannon 66_084

  # The Starmap is a simulation a player starts at the Navigation Core (a holo panel): the first bot activates it.
  @impl true
  def prepare(zone, "starmap", [first | _]) do
    %{id: id} = Enum.find(Instance.scripts(zone, :list), &(&1.module == BezgelorWorld.Scripts.RedmoonTerror))
    Instance.scripts(zone, {:trigger, id, :on_activate, [%{guid: first.guid, name: "SimStarmap"}, %{creature_id: @navigation_core}, :activate]})
    Process.sleep(700)
    :ok
  end

  def prepare(_zone, _encounter, _bots), do: :ok

  @impl true
  def position(bot, %{encounter: "mordechai_redmoon", boss: %{script_state: %{airlock: airlock}}}) when airlock != nil do
    {x, y, z} = Enum.at(Mordechai.anchors(), rem(bot.index, 4))
    {x + 1.0, y, z}
  end

  def position(bot, %{encounter: "swabbie_skili"} = snap) do
    case safe_lane(snap) do
      nil ->
        Strategy.default_position(bot, snap)

      safe ->
        saw_spot(snap.players[bot.guid].position, safe)
    end
  end

  def position(bot, %{encounter: "robomination", boss: %{alive?: true, position: centre}} = snap) do
    focus = if arm(snap) == nil and eye(snap) != nil, do: eye(snap).position, else: centre
    spot = spread_spot(bot, focus, snap)
    keep_out(spot, remember_lasers(snap))
  end

  def position(bot, snap), do: Strategy.default_position(bot, snap)

  @impl true
  def must_position?(_bot, %{encounter: "mordechai_redmoon", boss: %{script_state: %{airlock: airlock}}}) when airlock != nil, do: true
  def must_position?(_bot, %{encounter: "swabbie_skili"} = snap), do: safe_lane(snap) != nil
  def must_position?(_bot, %{encounter: "robomination"} = snap), do: active_lasers(snap) != []
  def must_position?(_bot, _snap), do: false

  # (no stepping aside while the raid is on its way to the safe lane)
  @impl true
  def dodge?(_bot, _telegraph, %{encounter: "swabbie_skili"} = snap), do: safe_lane(snap) == nil
  def dodge?(_bot, _telegraph, _snap), do: true

  # The Incineration Laser's beam stays where the cast put it for the channel that follows (ten seconds), and the
  # channel's own telegraph is not shown: the cast's is remembered for that long and the raid keeps out of it.
  @laser_cast 75_618
  @laser_hold_ms 12_500

  defp active_lasers(snap) do
    kept = for {id, {at, t}} <- Process.get(:rmt_lasers, %{}), snap.now - at <= @laser_hold_ms, do: {id, {at, t}}

    seen =
      for t <- snap.telegraphs, t.spell4_id == @laser_cast, do: {t.cast_id, {(Process.get(:rmt_lasers, %{})[t.cast_id] || {snap.now, nil}) |> elem(0), t.telegraph}}

    Map.merge(Map.new(kept), Map.new(seen))
  end

  defp remember_lasers(snap) do
    lasers = active_lasers(snap)
    Process.put(:rmt_lasers, lasers)
    for {_id, {_at, t}} <- lasers, do: t
  end

  # The spot itself, or the nearest of a few round it that is outside every beam.
  defp keep_out(spot, []), do: spot

  defp keep_out({x, y, z} = spot, beams) do
    inside? = fn p -> Enum.any?(beams, &Telegraph.inside?(&1, p, 1.0)) end

    if inside?.(spot) do
      candidates = for d <- [4.0, 6.0, 8.0, 12.0, 16.0], k <- 0..11, do: {x + d * :math.cos(k * :math.pi() / 6), y, z + d * :math.sin(k * :math.pi() / 6)}
      Enum.find(candidates, &(not inside?.(&1))) || spot
    else
      spot
    end
  end

  # The Robomination: the damage dealers kill the Flailing Arms and then the Cannon Arms as they come (the challenge
  # asks for no Cannon Arm while a Flailing Arm lives; the Cannon Arms' Decomposition is what kills a raid), in a maze
  # the Scanning Eye (the maze ends when it dies), else the boss; tanks stay on the boss.
  @impl true
  def target(bot, %{encounter: "robomination"} = snap) do
    cond do
      bot.role == :dps and arm(snap) != nil -> arm(snap)
      bot.role != :tank and eye(snap) != nil -> eye(snap)
      true -> Strategy.default_target(bot, snap)
    end
  end

  def target(bot, snap), do: Strategy.default_target(bot, snap)

  defp eye(%{boss: %{script_state: %{maze: %{}}}, enemies: enemies}) do
    Enum.find(enemies, &(&1.creature_id == @eye and &1.alive? and not &1.invulnerable?))
  end

  defp eye(_snap), do: nil

  defp arm(snap) do
    live = Enum.filter(snap.enemies, &(&1.creature_id in [@flail, @cannon] and &1.alive? and not &1.invulnerable?))
    Enum.find(live, &(&1.creature_id == @flail)) || List.first(live)
  end

  # Nobody stops to interrupt while the raid walks to the safe lane.
  @impl true
  def interrupt_target(_bot, %{encounter: "swabbie_skili"} = snap) do
    if safe_lane(snap) != nil, do: nil, else: Strategy.default_interrupt_target(nil, snap)
  end

  def interrupt_target(bot, snap), do: Strategy.default_interrupt_target(bot, snap)

  # The Incineration Laser (the cast, then the channel) and the Trash Compactors' Crush are lethal to anyone who
  # stays in them: always stepped out of.
  @impl true
  def dodge_chance(_bot, %{spell4_id: spell}, %{encounter: "robomination"}) when spell in @lethal, do: 1.0
  def dodge_chance(_bot, _telegraph, _snap), do: nil

  # (the saws kill, a Risen's cone only hurts: walk to the lane through it)
  @impl true
  def through_telegraphs?(_bot, %{encounter: "swabbie_skili"} = snap), do: safe_lane(snap) != nil
  def through_telegraphs?(_bot, _snap), do: false

  # The Incineration Laser is a ten-second channel: the raid steps out of the beam and stays out.
  @impl true
  def dodge_channels?(%{encounter: "robomination"}), do: true
  def dodge_channels?(_snap), do: false

  # On the bridge in another lane: the nearest point of the safe lane (1.5 m inside its edge). Already in it, or off
  # the bridge altogether (the saws take the lanes only): stay where it is.
  defp saw_spot({x, y, z}, safe) do
    half = (Swabbie.lane_centre(1) - Swabbie.lane_centre(0)) / 2 - 1.5
    centre = Swabbie.lane_centre(safe)

    case Swabbie.lane_of(x) do
      nil -> nil
      ^safe -> nil
      _ -> {min(max(x, centre - half), centre + half), y, z}
    end
  end

  # The Robomination's Crush is a square of 8 m on a random player: the raid spreads out (at least 5.7 m between
  # neighbours, more outside), so a Crush takes the one it is aimed at, who steps out of it. The tanks and the melee
  # damage dealers stand on a ring of 6.4 m round the boss (their reach), the ranged damage dealers on one of 14 m and
  # the healers on one of 24 m.
  @melee_ring 6.4
  @ranged_ring 14.0
  @healer_ring 24.0

  defp spread_spot(bot, {cx, cy, cz}, snap) do
    group = group_of(bot)
    mates = snap.players |> Map.values() |> Enum.filter(&(group_of(&1) == group)) |> Enum.sort_by(& &1.index)
    rank = Enum.find_index(mates, &(&1.index == bot.index)) || 0
    {radius, offset} = ring(group)
    angle = offset + 2 * :math.pi() * rank / max(length(mates), 1)
    {cx + radius * :math.cos(angle), cy, cz + radius * :math.sin(angle)}
  end

  defp group_of(%{role: :healer}), do: :healer
  defp group_of(%{range: range}) when is_number(range) and range < 6.0, do: :melee
  defp group_of(%{role: :tank}), do: :melee
  defp group_of(_bot), do: :ranged

  defp ring(:melee), do: {@melee_ring, 0.0}
  defp ring(:ranged), do: {@ranged_ring, 0.3}
  defp ring(:healer), do: {@healer_ring, 0.6}

  # The lane the Shredder's warning named (0 west, 1 middle, 2 east), while the saws are on their way.
  defp safe_lane(%{boss: %{script_state: %{saws: %{safe: safe}}}}) when safe in 0..2, do: safe
  defp safe_lane(_snap), do: nil
end
