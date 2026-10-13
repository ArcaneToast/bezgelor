defmodule BezgelorWorld.Scripts.WarOfTheWilds.Control do
  @moduledoc """
  The control points and the Skeech army's level of War of the Wilds as pure functions.

  The adventure's state is the 13 control points (each held by the Skeech, the Moodies or nobody), the army's **level** (0 to 10: the client's HUD shows
  "Level n" with a progress bar and "Max Lvl" at 10) and the points that raise it. The numbers are the `control` block of `war-of-the-wilds.json`
  (`tools/research/wotw.py`, each labelled there); what the client settles is the HUD's shape and the steps of the Chieftain's Dark Energy by level
  (Spell4 31711's seven prerequisites: 1.0, 0.95, 0.8, 0.65, 0.5, 0.35 for the levels 0, 1-2, 3-4, 5-6, 7-8, 9-10).

  `nodes` is a map of control point index (1 is nearest the Skeech base, 13 nearest the Moodie lair) to its owner: `:skeech`, `:moodie` or `:neutral`.
  """

  @doc "How many points a kind of event is worth (`:capture`, `:shrine`, `:champion`, `{:moodies, n}`)."
  def points(cfg, :capture), do: cfg["points"]["capture"] / 1
  def points(cfg, :shrine), do: cfg["points"]["shrine"] / 1
  def points(cfg, :champion), do: cfg["points"]["champion"] / 1
  def points(cfg, {:moodies, n}), do: cfg["points"]["moodie_per_5"] * n / 5

  @doc "The points earned by holding `held` control points for `seconds`."
  def hold(cfg, held, seconds), do: cfg["points"]["hold_per_s"] * held * seconds

  @doc "The level of a number of points (0 to the top level)."
  def level(cfg, points), do: min(trunc(points / cfg["progress_per_level"]), cfg["levels"])

  @doc "The progress inside the level, 0 to 99 (100 at the top level)."
  def progress(cfg, points) do
    if level(cfg, points) >= cfg["levels"],
      do: 100,
      else: trunc(rem(trunc(points), cfg["progress_per_level"]) * 100 / cfg["progress_per_level"])
  end

  @doc "The factor on the Chieftain's Dark Energy at a level (derived: the seven gated effects of Spell4 31711)."
  def dark_energy(cfg, level), do: cfg["dark_energy"][to_string(min(max(level, 0), cfg["levels"]))] || 1.0

  @doc "How many control points `owner` holds."
  def held(nodes, owner), do: Enum.count(nodes, fn {_i, o} -> o == owner end)

  @doc "The first control point (from the Skeech base) the Skeech do not hold: where their army goes. `:lair` when they hold all of them."
  def skeech_front(nodes) do
    case nodes |> Enum.filter(fn {_i, o} -> o != :skeech end) |> Enum.map(&elem(&1, 0)) |> Enum.sort() do
      [i | _] -> i
      [] -> :lair
    end
  end

  @doc "The Skeech-held control point nearest the Moodie lair, where the Moodies push. `:base` when the Skeech hold none."
  def moodie_front(nodes) do
    case nodes |> Enum.filter(fn {_i, o} -> o == :skeech end) |> Enum.map(&elem(&1, 0)) |> Enum.sort(:desc) do
      [i | _] -> i
      [] -> :base
    end
  end

  @doc "The size an army can reach with `held` control points."
  def cap(cfg, side, held) do
    c = cfg["cap"][to_string(side)]
    min(c["base"] + c["per_node"] * held, c["max"])
  end

  @doc "The promotion points an event earns (the Skeech spend them on tier-2 and tier-3 units)."
  def promotion(cfg, :capture), do: cfg["promotion"]["per_capture"]
  def promotion(cfg, :champion), do: cfg["promotion"]["per_champion"]

  @doc "The cost of a promotion to a tier (2 or 3)."
  def cost(cfg, tier), do: cfg["promotion"]["cost"][to_string(tier)]
end
