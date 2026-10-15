defmodule BezgelorWorld.EncounterSim.Strategy do
  @moduledoc """
  How a simulated group plays an encounter: where each role stands, what it
  attacks, what it interrupts and which telegraphs it steps out of
  (`BezgelorWorld.EncounterSim.Bot` asks it every tick). `use
  BezgelorWorld.EncounterSim.Strategy` gives the default, which fits a plain
  tank-and-spank boss: the tank in front, melee behind, ranged at their
  range on the boss's back half, everybody on the boss unless it can't be
  hurt (then on its nearest add), interrupts on the target's casts, every
  telegraph dodged. An encounter with mechanics overrides what differs
  (`EncounterSim.Strategies.StormtalonsLair`).

  `prepare/3` runs once before the pull, in the simulator's process, with the
  zone: kill the bosses before this one, open the arena, ...
  """

  alias BezgelorCore.Telegraph

  @callback prepare(zone :: {integer(), integer()}, encounter :: String.t(), bots :: [map()]) :: :ok
  @callback start_position(map(), map()) :: {float(), float(), float()} | nil
  @callback position(map(), map()) :: {float(), float(), float()} | nil
  @callback target(map(), map()) :: map() | nil
  @callback interrupt_target(map(), map()) :: map() | nil
  @callback dodge?(map(), map(), map()) :: boolean()
  @callback must_position?(map(), map()) :: boolean()
  # Optional (a raid's lethal mechanics, a floor that breaks): the chance to step out of a
  # telegraph (nil: the run's `dodge`), and where a bot may step when it does.
  @callback dodge_chance(map(), map(), map()) :: float() | nil
  @callback safe_spot?(map(), {float(), float(), float()}, map()) :: boolean()
  # Optional: whether the bots also step out of (and keep out of) channelled beams (a Robomination's laser lasts 10 s).
  @callback dodge_channels?(map()) :: boolean()
  # Optional: the bot walks to its spot even into a telegraph that is about to land (a worse mechanic is coming).
  @callback through_telegraphs?(map(), map()) :: boolean()
  @optional_callbacks dodge_chance: 3, safe_spot?: 3, dodge_channels?: 1, through_telegraphs?: 2

  defmacro __using__(_opts) do
    quote do
      @behaviour BezgelorWorld.EncounterSim.Strategy
      alias BezgelorWorld.EncounterSim.Strategy

      @impl true
      def prepare(_zone, _encounter, _bots), do: :ok
      @impl true
      def start_position(bot, snap), do: Strategy.default_start(bot, snap)
      @impl true
      def position(bot, snap), do: Strategy.default_position(bot, snap)
      @impl true
      def target(bot, snap), do: Strategy.default_target(bot, snap)
      @impl true
      def interrupt_target(bot, snap), do: Strategy.default_interrupt_target(bot, snap)
      @impl true
      def dodge?(_bot, _telegraph, _snap), do: true
      @impl true
      def must_position?(_bot, _snap), do: false

      defoverridable prepare: 3, start_position: 2, position: 2, target: 2, interrupt_target: 2, dodge?: 3, must_position?: 2
    end
  end

  @doc "Where the bot waits before the pull: its start spot."
  def default_start(bot, snap), do: Map.get(snap.starts, bot.guid)

  @doc """
  The tank in front (3 m, on its own side of the boss), melee 3 m behind,
  ranged at their range, spread 25 degrees apart on the boss's back half.
  """
  def default_position(%{role: role} = bot, snap) do
    case snap.boss do
      %{alive?: true, position: bp} ->
        tank = Enum.find(Map.values(snap.players), &(&1.role == :tank and &1.alive?))
        dir = if tank, do: direction(bp, tank.position), else: {1.0, 0.0}
        {melee_angle, ranged_angle, ring} = spread(bot, Map.get(snap, :group_size, 5))

        cond do
          role == :tank -> offset(bp, dir, 3.0 + 1.5 * min(bot.index, 1), if(bot.index > 0, do: 0.35, else: 0.0))
          bot.range < 6.0 -> offset(bp, dir, -3.0 - 1.5 * ring, melee_angle)
          true -> offset(bp, dir, -min(bot.range - 2.0 - 2.0 * ring, 18.0), ranged_angle)
        end

      _ ->
        nil
    end
  end

  # {melee angle, ranged angle, ring}: a group of up to 8 spreads by index as it
  # always did; a raid (more than 8) takes nine arc slots, 0.3 rad apart, and a
  # further ring for every nine (the raid's back half, 1.2 rad each way).
  defp spread(bot, n) when n <= 8, do: {(bot.index - 2) * 0.35, (bot.index - 2) * 0.45, 0}
  defp spread(bot, _n), do: {(rem(bot.index, 9) - 4) * 0.3, (rem(bot.index, 9) - 4) * 0.3, div(bot.index, 9)}

  @doc "The boss when it can be hurt, else the nearest add that can."
  def default_target(_bot, snap) do
    case snap.boss do
      %{alive?: true, invulnerable?: false} = boss ->
        boss

      _ ->
        center = (snap.boss && snap.boss.position) || snap.anchor

        snap.enemies
        |> Enum.filter(&(&1.alive? and not &1.invulnerable?))
        |> Enum.min_by(&Telegraph.distance(&1.position, center), fn -> nil end)
    end
  end

  @doc "Whatever the bot attacks, when it is casting something interruptible."
  def default_interrupt_target(bot, snap) do
    case target_of(bot, snap) do
      %{interruptible?: true} = t -> t
      _ -> if match?(%{interruptible?: true, alive?: true}, snap.boss), do: snap.boss, else: nil
    end
  end

  defp target_of(bot, snap), do: default_target(bot, snap)

  @doc "Unit vector (x, z) from `a` to `b`."
  def direction({ax, _, az}, {bx, _, bz}) do
    dx = bx - ax
    dz = bz - az
    d = :math.sqrt(dx * dx + dz * dz)
    if d < 0.01, do: {1.0, 0.0}, else: {dx / d, dz / d}
  end

  @doc "`from` + `distance` along `dir` turned by `angle` radians."
  def offset({x, y, z}, {dx, dz}, distance, angle) do
    c = :math.cos(angle)
    s = :math.sin(angle)
    rx = dx * c - dz * s
    rz = dx * s + dz * c
    {x + rx * distance, y, z + rz * distance}
  end
end
