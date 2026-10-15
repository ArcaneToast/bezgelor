defmodule BezgelorWorld.EncounterSim.Strategies.Datascape do
  @moduledoc """
  How a simulated raid (20 bots, `EncounterSim.Raid.composition(20, healers: 5)`) plays the Datascape,
  following the guides (`docs/raids/datascape.md`). Encounters without rules of their own play the plain
  tank-and-spank default; in every encounter the raid steps out of the channelled beams (Lightning Rod,
  Obliteration Beam, the cannons) and stays out.

    * **System Daemons** (not killed yet, #331): the raid splits in two by index, the first tank and the even half on the Null Daemon, the
      second tank and the odd half on the Binary Daemon, each tank on the side facing the other Daemon; every bot
      attacks its own Daemon (so neither is more than 5 % below the other, which System Restore would heal), and
      interrupts its own Daemon's Power Surge first (the other's, if it is closer than its reach). Four damage
      dealers (indices 7 to 10) leave their Daemon for a Black IC while one walks to the Firewall; in the
      Enhancement sequences everybody attacks the nearest Enhancement Module.
    * **Volatility Lattice** (not won yet, #331): a Data Devourer first (a third of the damage dealers), the Circuit Breakers of Null and
      Void one each (bot k to breaker k mod 4); everybody stands round what it attacks.
    * **Avatus** is sealed until the third elemental pair is dead: before the pull the six guardians of the
      week's roster are killed (the seal), as the Genetic Archives' bots kill Ohmna's four minibosses.
  """
  use BezgelorWorld.EncounterSim.Strategy

  alias BezgelorCore.Telegraph
  alias BezgelorWorld.EncounterSim.Strategy
  alias BezgelorWorld.Zone.Instance

  @guardians [30_499, 30_500, 30_501, 30_502, 30_503, 30_504]
  @null 30_495
  @binary 30_496
  @black_ic 43_024
  @pillar 43_504
  @breaker 48_439
  @devourer 48_771
  @ic_squad [7, 8, 9, 10]

  @impl true
  def prepare(zone, "avatus", [first | _]) do
    for c <- Instance.creatures_in_range(zone, {0.0, 0.0, 0.0}, 100_000.0, false), c.entity.creature_id in @guardians, c.ai.state != :dead do
      Instance.damage_creature(zone, c.entity.guid, first.guid, c.entity.health + 1)
    end

    Process.sleep(1_500)
    :ok
  end

  def prepare(_zone, _encounter, _bots), do: :ok

  @impl true
  def dodge_channels?(_snap), do: true

  # -- targets ----------------------------------------------------------------------------------------

  @impl true
  def target(bot, %{encounter: "system_daemons"} = snap) do
    mine = my_daemon(bot, snap)

    cond do
      bot.index in @ic_squad and ic(snap) != nil -> ic(snap)
      mine != nil and not mine.invulnerable? -> mine
      true -> nearest(snap, [@pillar, @black_ic], bot) || Strategy.default_target(bot, snap)
    end
  end

  def target(bot, %{encounter: "volatility_lattice"} = snap) do
    devourers = units(snap, @devourer)
    breakers = units(snap, @breaker)

    cond do
      devourers != [] and (rem(bot.index, 3) == 0 or breakers == []) -> Enum.min_by(devourers, & &1.guid)
      breakers != [] -> Enum.at(Enum.sort_by(breakers, & &1.guid), rem(bot.index, length(breakers)))
      true -> Strategy.default_target(bot, snap)
    end
  end

  def target(bot, snap), do: Strategy.default_target(bot, snap)

  @impl true
  def interrupt_target(bot, %{encounter: "system_daemons"} = snap) do
    mine = my_daemon(bot, snap)
    casting = Enum.filter(snap.bosses, &(&1.alive? and &1.interruptible?))
    if(mine != nil and mine.interruptible?, do: mine) || List.first(casting) || Strategy.default_interrupt_target(bot, snap)
  end

  def interrupt_target(bot, snap), do: Strategy.default_interrupt_target(bot, snap)

  # -- positions --------------------------------------------------------------------------------------

  @impl true
  def position(bot, %{encounter: "system_daemons"} = snap) do
    case {target(bot, snap), my_daemon(bot, snap)} do
      {nil, _} -> nil
      {%{guid: g} = t, %{guid: g}} -> daemon_spot(bot, t, other_daemon(t, snap))
      {t, _} -> around(bot, snap, t)
    end
  end

  def position(bot, %{encounter: "volatility_lattice"} = snap) do
    case target(bot, snap) do
      %{position: _} = t -> around(bot, snap, t)
      _ -> Strategy.default_position(bot, snap)
    end
  end

  def position(bot, snap), do: Strategy.default_position(bot, snap)

  @impl true
  def must_position?(_bot, %{encounter: "volatility_lattice"}), do: true
  def must_position?(_bot, %{encounter: "system_daemons"}), do: true
  def must_position?(_bot, _snap), do: false

  # The tank 3 m from its Daemon on the side of the other one, melee behind it, ranged at their range (the default
  # formation turned to face the other Daemon).
  defp daemon_spot(bot, %{position: dp}, other) do
    dir = if other, do: Strategy.direction(dp, other.position), else: {1.0, 0.0}
    slot = rem(div(bot.index, 2), 9) - 4

    cond do
      bot.role == :tank -> Strategy.offset(dp, dir, 3.0, 0.0)
      bot.role == :healer -> Strategy.offset(dp, dir, -12.0, slot * 0.2)
      bot.range < 6.0 -> Strategy.offset(dp, dir, -3.0, slot * 0.3)
      true -> Strategy.offset(dp, dir, -min(bot.range - 2.0, 18.0), slot * 0.3)
    end
  end

  # The default spots, round `target` instead of the boss.
  defp around(bot, snap, %{position: _} = target), do: Strategy.default_position(bot, %{snap | boss: Map.put(target, :alive?, true)})
  defp around(bot, snap, _), do: Strategy.default_position(bot, snap)

  # -- the Daemons ------------------------------------------------------------------------------------

  # Bot 0 and the even indices have the Null Daemon, 1 and the odd the Binary Daemon.
  defp my_daemon(bot, snap) do
    id = if rem(bot.index, 2) == 0, do: @null, else: @binary
    alive = Enum.filter(snap.bosses, & &1.alive?)
    Enum.find(alive, &(&1.creature_id == id)) || List.first(alive)
  end

  defp other_daemon(mine, snap), do: Enum.find(snap.bosses, &(&1.alive? and &1.guid != mine.guid))

  defp ic(snap), do: nearest(snap, [@black_ic], nil)

  defp units(snap, id), do: Enum.filter(snap.enemies, &(&1.creature_id == id and &1.alive? and not &1.invulnerable?))

  defp nearest(snap, ids, bot) do
    from = (bot && snap.players[bot.guid] && snap.players[bot.guid].position) || snap.anchor

    snap.enemies
    |> Enum.filter(&(&1.creature_id in ids and &1.alive? and not &1.invulnerable?))
    |> Enum.min_by(&Telegraph.distance(&1.position, from), fn -> nil end)
  end
end
