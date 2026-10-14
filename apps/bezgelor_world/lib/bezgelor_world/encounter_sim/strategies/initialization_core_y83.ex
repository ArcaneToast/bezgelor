defmodule BezgelorWorld.EncounterSim.Strategies.InitializationCoreY83 do
  @moduledoc """
  How a simulated raid (20 bots, `EncounterSim.Raid.composition(20, healers: 5)`) plays the Prime Evolutionary
  Operants, following the guides as `docs/raids/initialization-core-y83.md` gives them (designed, docs/design/
  designed-values.md "Initialization Core Y-83"):

    * **The compromised Operant** (the controller's pick, the Operant's script state `compromised`) is where the
      damage dealers and healers stand, behind it (away from the middle of the room) and attack. In the burn
      (all three at 20 %) they take the lowest one.
    * **The tanks** (the first two bots) each stand 8 m in front of one of the other two Operants, towards the
      middle of the room, on the line to its link: its Digitize beam, aimed at the tank, passes the link at
      28 m and breaks it (the guides: "tanks aim the beam into the links").
    * **A Transmission** (an Operant's script state `maze`): every bot runs straight out of the maze along a
      bearing that stays in the gaps of the turning rings (chosen once per Transmission from the rings' own
      rows), and does not dodge the telegraph of the Fallout cast, which the maze is.
    * Everything else is the default: a telegraph that lands is dodged (70 %).
  """
  use BezgelorWorld.EncounterSim.Strategy

  alias BezgelorCore.Telegraph
  alias BezgelorWorld.EncounterSim.Strategy
  alias BezgelorWorld.Scripts.InitializationCoreY83.Controller

  @buster 50_425
  @centre {1268.0, -800.5, 876.0}
  @tank_distance 8.0
  @run_speed 7.0
  @react_ms 800
  @out 46.0

  # -- who is where -----------------------------------------------------------------------------

  defp units(snap), do: Enum.filter(Map.get(snap, :bosses, []), & &1.alive?)

  defp compromised?(u), do: match?(%{compromised: true}, u.script_state)

  @doc "The Operant the damage goes on: the compromised one, else the lowest one that can be hurt."
  def focus(snap) do
    us = units(snap)
    open = Enum.reject(us, & &1.invulnerable?)
    Enum.find(open, &compromised?/1) || if(open == [], do: nil, else: Enum.min_by(open, & &1.health_pct))
  end

  defp side_rank(%{position: p}) do
    case Controller.side_of(p) do
      :north -> 0
      :west -> 1
      :east -> 2
    end
  end

  @doc "The Operant a tank holds: the first (tank 0) or second (tank 1) of the others, north to east."
  def tank_unit(bot, snap) do
    focus = focus(snap)
    others = snap |> units() |> Enum.reject(&(focus != nil and &1.guid == focus.guid)) |> Enum.sort_by(&side_rank/1)
    Enum.at(others, min(bot.index, 1)) || List.first(others) || focus
  end

  defp maze(snap), do: Enum.find_value(units(snap) ++ Map.get(snap, :bosses, []), fn u -> match?(%{maze: %{}}, u.script_state) && u.script_state.maze end)

  # -- callbacks --------------------------------------------------------------------------------

  @impl true
  def position(bot, snap) do
    case maze(snap) do
      %{} = m ->
        maze_spot(bot, m, snap)

      nil ->
        case {bot.role, tank_or_focus(bot, snap)} do
          {_, nil} -> nil
          {:tank, unit} -> toward_centre(unit.position, @tank_distance)
          {role, unit} -> behind(bot, role, unit, snap)
        end
    end
  end

  defp tank_or_focus(%{role: :tank} = bot, snap), do: tank_unit(bot, snap)
  defp tank_or_focus(_bot, snap), do: focus(snap)

  defp toward_centre({x, y, z}, distance) do
    {dx, dz} = Strategy.direction({x, y, z}, @centre)
    {x + dx * distance, y, z + dz * distance}
  end

  # Behind the Operant (away from the middle): melee close, ranged at their range, healers 12 m back.
  defp behind(bot, role, unit, snap) do
    {dx, dz} = Strategy.direction(@centre, unit.position)
    slot = rem(bot.index, 9) - 4
    ring = div(bot.index, 9)
    angle = slot * 0.3

    cond do
      role == :healer -> Strategy.offset(unit.position, {dx, dz}, 12.0 + 1.5 * ring, angle)
      bot.range < 6.0 -> Strategy.offset(unit.position, {dx, dz}, 3.0 + 1.5 * ring, angle)
      true -> Strategy.offset(unit.position, {dx, dz}, min(bot.range - 2.0 - 2.0 * ring, 18.0), angle)
    end
    |> then(fn p -> if snap.boss == nil, do: nil, else: p end)
  end

  @impl true
  def target(%{role: :tank} = bot, snap) do
    case tank_unit(bot, snap) do
      %{invulnerable?: false} = u -> u
      _ -> add_target(snap)
    end
  end

  def target(_bot, snap), do: focus(snap) || add_target(snap)

  # (a Sternum Buster while every Operant is out of reach)
  defp add_target(snap) do
    snap.enemies
    |> Enum.filter(&(&1.creature_id == @buster and &1.alive? and not &1.invulnerable?))
    |> Enum.min_by(&Telegraph.distance(&1.position, @centre), fn -> nil end)
  end

  @impl true
  def interrupt_target(_bot, _snap), do: nil

  # The maze is the telegraph of the Fallout cast: the bots run through it, they do not step aside.
  @impl true
  def dodge?(_bot, _telegraph, snap), do: maze(snap) == nil

  @impl true
  def must_position?(_bot, snap), do: maze(snap) != nil

  # -- the maze -----------------------------------------------------------------------------------

  # Where this bot runs to: 46 m from the Operant along a bearing that is in a gap of every ring when the bot
  # crosses it. The safe bearings are worked out once per Transmission (they depend on the rings only).
  defp maze_spot(bot, %{centre: {cx, cy, cz} = centre, n: n, yaw: yaw, at: at}, _snap) do
    safe = safe_bearings(centre, n, yaw, at)
    bearing = Enum.at(safe, rem(bot.index, length(safe)))
    {cx + @out * :math.cos(bearing), cy, cz + @out * :math.sin(bearing)}
  end

  defp safe_bearings(centre, n, yaw, at) do
    key = {:y83_safe_bearings, at}

    case Process.get(key) do
      nil ->
        bearings = work_out(centre, n, yaw)
        Process.put(key, bearings)
        bearings

      bearings ->
        bearings
    end
  end

  defp work_out(centre, n, yaw) do
    {cx, cy, cz} = centre

    scored =
      for deg <- 0..355//5 do
        score =
          for off <- [-4, 0, 4], k <- 0..26, r = 4.5 + k * 1.5 do
            a = (deg + off) * :math.pi() / 180
            t = round(@react_ms + r / @run_speed * 1000)
            if Controller.in_maze?(n, centre, yaw, t, {cx + r * :math.cos(a), cy, cz + r * :math.sin(a)}), do: 1, else: 0
          end
          |> Enum.sum()

        {score, deg * :math.pi() / 180}
      end

    best = scored |> Enum.map(&elem(&1, 0)) |> Enum.min()
    for {s, a} <- scored, s == best, do: a
  end
end
