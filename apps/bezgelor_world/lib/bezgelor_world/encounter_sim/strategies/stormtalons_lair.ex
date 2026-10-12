defmodule BezgelorWorld.EncounterSim.Strategies.Default do
  @moduledoc "The plain strategy (`BezgelorWorld.EncounterSim.Strategy`'s defaults)."
  use BezgelorWorld.EncounterSim.Strategy
end

defmodule BezgelorWorld.EncounterSim.Strategies.StormtalonsLair do
  @moduledoc """
  How the simulated group plays Stormtalon's Lair, following the guides
  ([BW], [AE], [ST], [DU] in `docs/dungeons/stormtalons-lair.md`):

    * **Blade-Wind, barrier phase**: the healer and damage dealers each stand
      next to a live Channeler (1.5 m, on the boss's side) and don't dodge his
      Lightning Strike there, so it lands on the Channeler too and breaks its
      barrier; everyone attacks a Channeler whose barrier is down.
    * **Aethros**: the Gusts while he can't be hurt (the default's "nearest add
      that can be hurt"), interrupts on Tempest (the default: his interrupt
      armor is finite only then); after the pull everybody runs back.
    * **Stormtalon**: before the pull the bosses before him die and the tank
      walks into the arena to summon him; interrupts on Static Wave; in the
      Eye of the Storm everyone stacks on the Lightning Rod's target (his
      script's `rod_target`) instead of their usual spots.
    * **Minibosses**: the default.
  """
  use BezgelorWorld.EncounterSim.Strategy

  alias BezgelorCore.Telegraph
  alias BezgelorWorld.EncounterSim.Strategy
  alias BezgelorWorld.Zone.Instance

  @channelers [17_173, 34_702]
  @blade_wind_strike [38_751, 39_935, 63_331]
  @earlier %{"aethros" => [], "stormtalon" => [17_166, 32_703], "blade_wind" => []}
  @arena {54.27, -11.57, 257.23}

  @impl true
  def prepare(zone, encounter, bots) do
    for id <- Map.get(@earlier, encounter, []), c <- creatures(zone, id), c.ai.state != :dead do
      Instance.damage_creature(zone, c.entity.guid, hd(bots).guid, c.entity.health + 1)
    end

    if encounter == "stormtalon" do
      tank = Enum.find(bots, &(&1.role == :tank)) || hd(bots)
      {x, y, z} = @arena
      Instance.player_moved(zone, tank.guid, {x + 20.0, y, z}, {0.0, 0.0, 0.0})
      Process.sleep(1_500)
    end

    :ok
  end

  defp creatures(zone, id) do
    zone
    |> Instance.creatures_in_range({0.0, 0.0, 150.0}, 2_000.0, false)
    |> Enum.filter(&(&1.entity.creature_id == id))
  end

  @impl true
  def start_position(bot, %{encounter: "stormtalon"} = snap) do
    {x, y, z} = @arena
    Map.get(snap.starts, bot.guid) && {x + 20.0, y, z + (bot.index - 2) * 2.0}
  end

  def start_position(bot, snap), do: Strategy.default_start(bot, snap)

  @impl true
  def position(%{role: role} = bot, %{encounter: "blade_wind", boss: %{invulnerable?: true, position: bp}} = snap) when role != :tank do
    case live_channelers(snap) do
      [] ->
        Strategy.default_position(bot, snap)

      channelers ->
        c = Enum.at(channelers, rem(bot.index, length(channelers)))
        Strategy.offset(c.position, Strategy.direction(c.position, bp), 1.5, 0.0)
    end
  end

  # Thunder Cross is an X through him along his facing: the group waits on the
  # diagonals ([BW]: "move to the gaps"); the tank in front has to step out.
  def position(%{role: role} = bot, %{encounter: "blade_wind", boss: %{alive?: true, position: bp}} = snap) when role != :tank do
    tank = Enum.find(Map.values(snap.players), &(&1.role == :tank and &1.alive?))
    dir = if tank, do: Strategy.direction(bp, tank.position), else: {1.0, 0.0}
    angle = Enum.at([0.785, -0.785, 2.356, -2.356, -2.356], rem(bot.index, 5))
    distance = if(bot.range < 6.0, do: 9.0, else: 15.0) + if(bot.index == 4, do: 4.0, else: 0.0)
    Strategy.offset(bp, dir, distance, angle)
  end

  def position(bot, %{encounter: "stormtalon", boss: %{script_state: %{rod_target: rod}}} = snap) when is_integer(rod) do
    case snap.players[rod] do
      %{position: p} -> if(bot.guid == rod, do: nil, else: Strategy.offset(p, {1.0, 0.0}, 2.5, bot.index * 1.2))
      _ -> Strategy.default_position(bot, snap)
    end
  end

  def position(bot, snap), do: Strategy.default_position(bot, snap)

  @impl true
  def target(_bot, %{encounter: "blade_wind"} = snap) do
    vulnerable = Enum.find(live_channelers(snap), &(not &1.invulnerable?))
    vulnerable || Strategy.default_target(nil, snap)
  end

  def target(bot, snap), do: Strategy.default_target(bot, snap)

  # At a Channeler post in the barrier phase, Blade-Wind's strike is wanted.
  @impl true
  def dodge?(%{role: role}, %{spell4_id: spell}, %{encounter: "blade_wind", boss: %{invulnerable?: true}} = snap)
      when role != :tank and spell in @blade_wind_strike,
      do: live_channelers(snap) == []

  def dodge?(_bot, _telegraph, _snap), do: true

  # The Channeler posts and the rod stack are mechanics, not preferences.
  @impl true
  def must_position?(%{role: role}, %{encounter: "blade_wind", boss: %{invulnerable?: true}} = snap) when role != :tank,
    do: live_channelers(snap) != []

  def must_position?(_bot, %{encounter: "stormtalon", boss: %{script_state: %{rod_target: rod}}}) when is_integer(rod), do: true
  def must_position?(_bot, _snap), do: false

  defp live_channelers(snap) do
    snap.enemies
    |> Enum.filter(&(&1.creature_id in @channelers and &1.alive?))
    |> Enum.sort_by(&Telegraph.distance(&1.position, snap.anchor))
  end
end
