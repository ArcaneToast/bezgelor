defmodule BezgelorWorld.Zone.NoticeCone do
  @moduledoc """
  From where a creature notices a player and from where it attacks them (`look/5`), and which way it looks.

    * The **notice range**: a circle of 20 m round every creature. A player in it is noticed: the awareness eye shows
      (`BezgelorWorld.Zone.CreatureAwareness`).
    * The **aggro zone**, inside it. A player in it is attacked at once. At rest it reaches 12 m in front of a humanoid (a
      cone) and 6.5 m on its other sides; round any other creature it is a circle of 12 m.
    * While the creature has noticed someone, the aggro zone **grows** by the same metres a second on every side (about 4),
      until it reaches the notice range: in 2 s in front of a humanoid and round any other creature, in 3 s behind a
      humanoid. So it catches a near player soon and a far one late. With no one left to notice it shrinks, half as fast
      again as it grew.

  A creature with a script, or sparring, does not use these: it attacks from the whole of its aggro reach, as before
  (`CreatureCombat.aggro_scan_target/3`).

  ## Settings: TEMPORARY, open to change

  All under `config :bezgelor_world, :creature_awareness` (the eye's own are listed in `CreatureAwareness`). Ranges are
  centre to centre, for a player of the creature's level, and at least both hit radii:

    * `notice_range` - 20.0 (metres): from how far a player is noticed, on any side.
    * `front_range` - 12.0 (metres): the aggro zone at rest, in front of a humanoid and all round any other creature.
    * `back_range` - 6.5 (metres): the aggro zone at rest, on the other sides of a humanoid.
    * `cone_degrees` - 130 (degrees): the whole width of a humanoid's front.
    * `grow_ms` - 3200 (ms): how long the aggro zone takes to grow from `back_range` to the notice range.
    * `grow_ms_step` - 750 (ms): it takes this much less for each level the creature is above the player.
    * `grow_ms_least` - 1000 (ms): but never less than this (so about 2.5, 1.7 and 1 s for 1, 2 and 3 or more levels).
    * `shrink_rate` - 1.5 (times): how much faster it shrinks than it grows.
    * `level_step` - 0.1 (share of the range): all ranges are longer by this for each level the creature is above the player.
    * `level_cap` - 0.3 (share of the range): the most they are longer by (3 levels).
    * `stealth_levels` - 3 (levels): a creature this many levels above a stealthed player can see them.
    * `stealth_range` - 5.0 (metres): from how close it does; it attacks at once. Longer by level as the others,
      times the creature's Stealth Detection Modifier (below), and never longer than the notice range.

  All ranges are shorter for a player above the creature's level, as its aggro reach was before
  (`CreatureCombat.level_factor/2`: 80, 60, 40 %, and none from 4 levels up).

  Two unit properties of the client's data (`BezgelorWorld.CreatureProperties`) say more of stealth. A creature with 109,
  SeeThroughStealth (432 with a value of their own: bosses, sentries, spotlights; and the 617 of archetype 30, guards),
  sees a stealthed player as any other. One with a 106, Stealth Detection Modifier (0 to 150, 1 for the rest), has its stealth range
  multiplied by it. TEMPORARY, our reading: with more than 1 it sees stealthed players of any level it would fight.

  To change some, put one line in `config/dev.exs` (a local server) with only those that differ, and restart the server:

      config :bezgelor_world, :creature_awareness, front_range: 10.0, back_range: 5.0, grow_ms: 4_000

  Basis: a tester's demonstration and account of retail (2026-12-29): the shapes, the growth, a circle for creatures that
  are not humanoids, longer ranges for higher creatures, 1 s for one 3 or more levels higher. The ranges and
  the speeds are read from the demonstration (210 px notice range, 129 px front, 68 px back, 45 px a second out and 68
  back), with its notice range taken as 20 m; so is the width of the front, about 130 degrees, which the tester chose
  over an earlier 180. That creatures 3 or more levels above a Stalker
  are harder to stay hidden from is the tester's account of a levelling guide of the Steam community, which we have not
  found. The other numbers are guesses.
  """

  alias BezgelorCore.Telegraph
  alias BezgelorData.Store
  alias BezgelorWorld.Zone.CreatureCombat

  # TEMPORARY: guesses (see the moduledoc).
  @notice_range 20.0
  @front_range 12.0
  @back_range 6.5
  @cone_degrees 130
  @grow_ms 3_200
  @grow_ms_step 750
  @grow_ms_least 1_000
  @shrink_rate 1.5
  @level_step 0.1
  @level_cap 0.3
  @stealth_levels 3
  @stealth_range 5.0

  # TEMPORARY: the humanoids, a first guess: two-legged peoples, and robots and undead of that shape. Every kind that is not
  # listed (animals, insects, plants, elementals, turrets, probes, constructs) has the same reach all round.
  #
  # To add or remove a kind, add or remove its line and restart the server (a code change, not a setting). The number is
  # the creature's Creature2 `unitRaceId` in the client's table (`creatures_part*.json` of the extracted data). The table
  # has no names for these ids: the names here are read from the descriptions of the creatures that have them.
  @humanoids %{
    # The playable races, by sex, and their variants.
    69 => "human",
    70 => "human",
    271 => "human bandits",
    71 => "Granok",
    72 => "Granok",
    74 => "Aurin",
    75 => "Aurin",
    76 => "Draken",
    77 => "Draken",
    78 => "Chua",
    79 => "Chua",
    80 => "Mechari",
    81 => "Mechari",
    272 => "Mordesh",
    273 => "Mordesh",
    # Other peoples, who talk, trade and carry weapons.
    34 => "Skeech",
    253 => "Skeech matrons",
    39 => "Grumpel",
    62 => "Murgh",
    84 => "Falkrin",
    85 => "Falkrin",
    86 => "Pell",
    87 => "Pell",
    188 => "Pell",
    189 => "Pell",
    299 => "Pell",
    88 => "Ekose",
    89 => "Ekose",
    95 => "Oghra",
    103 => "Protostar staff",
    104 => "Protostar staff",
    111 => "Eeklu",
    119 => "Grund",
    129 => "Ikthian",
    295 => "Ikthian and Triton",
    135 => "Lopp",
    172 => "Lopp",
    148 => "Krogg",
    170 => "Dreg (the Scarhide)",
    178 => "Moodie",
    184 => "Osun",
    198 => "marauders (Crowe's)",
    199 => "marauders (Crowe's)",
    200 => "marauders (Crowe's)",
    202 => "miners",
    290 => "Mordechai",
    # Cultists and followers of one cause; few creatures each.
    5 => "Strain agents",
    192 => "Flamedancers",
    201 => "Ban'dar",
    238 => "Shadow cult",
    # Two-legged giants with weapons. Doubtful: some are more statue than person.
    177 => "witch giants",
    # Robots of human shape. Doubtful for the big warbots (209, 211, 212).
    204 => "Freebots",
    205 => "battlebots",
    207 => "Freebots",
    210 => "aggrobots",
    209 => "Exile warbots",
    211 => "Ikthian warbots",
    212 => "Dominion warbots",
    # The undead and the taken over, of a people above.
    194 => "Draken skeledroids",
    281 => "Draken skeletons",
    294 => "Squirg zombies"
  }

  # A player exactly at the edge of the cone is in it, whatever the rounding.
  @edge 1.0e-6
  # The way it walks is read from where it will be this much later (ms).
  @ahead_ms 100

  @doc """
  What a creature makes of a player `distance` away: `:aggro` for one in its aggro zone, `{:notice, share}` for one in its
  notice range (they are caught when the zone has grown by that share of the way), or nil. `front?` as `in_front?/3` says,
  `scale` as `level_scale/2` (0: it leaves the player alone), `contact` both hit radii, `grown` the share (0 to 1) of its
  whole growth, from its shortest side to the notice range, that the aggro zone has made. Every side grows by the same
  metres, so the longer ones are done sooner.
  """
  @spec look(number(), boolean(), number(), number(), number()) :: :aggro | {:notice, float()} | nil
  def look(distance, front?, scale, contact, grown) do
    front = max(setting(:front_range, @front_range) * scale, contact)
    back = max(setting(:back_range, @back_range) * scale, contact)
    rest = if front?, do: front, else: back
    notice = max(notice_range() * scale, rest)
    whole = notice - min(front, back)

    cond do
      scale <= 0.0 -> nil
      distance <= min(rest + whole * grown, notice) -> :aggro
      distance <= notice -> {:notice, (distance - rest) / whole}
      true -> nil
    end
  end

  @doc """
  What a creature makes of a stealthed player: `:aggro` right beside one enough levels above them, or one with a Stealth
  Detection Modifier (`modifier`) above 1; else nil.
  """
  @spec look_stealthed(number(), integer() | nil, integer() | nil, number()) :: :aggro | nil
  def look_stealthed(distance, creature_level, player_level, modifier \\ 1.0) do
    above = if is_integer(creature_level) and is_integer(player_level), do: creature_level - player_level, else: 0
    scale = level_scale(creature_level, player_level)
    range = min(setting(:stealth_range, @stealth_range) * modifier, notice_range()) * scale

    if (modifier > 1.0 or above >= setting(:stealth_levels, @stealth_levels)) and range > 0.0 and distance <= range,
      do: :aggro
  end

  @doc "Ms the aggro zone takes for its whole growth: less for each level the creature is above the player."
  @spec grow_ms(integer() | nil, integer() | nil) :: pos_integer()
  def grow_ms(creature_level, player_level) do
    above = if is_integer(creature_level) and is_integer(player_level), do: max(creature_level - player_level, 0), else: 0
    whole = setting(:grow_ms, @grow_ms)
    max(whole - above * setting(:grow_ms_step, @grow_ms_step), min(whole, setting(:grow_ms_least, @grow_ms_least)))
  end

  @doc "The share of its ranges a creature notices a player from: more for each level it is above them, less below."
  @spec level_scale(integer() | nil, integer() | nil) :: float()
  def level_scale(creature_level, player_level)
      when is_integer(creature_level) and is_integer(player_level) and creature_level > player_level do
    1.0 + min((creature_level - player_level) * setting(:level_step, @level_step), setting(:level_cap, @level_cap))
  end

  def level_scale(creature_level, player_level), do: CreatureCombat.level_factor(creature_level, player_level)

  @doc "How much faster the aggro zone shrinks than it grows."
  @spec shrink_rate() :: number()
  def shrink_rate, do: setting(:shrink_rate, @shrink_rate)

  @doc "Metres from which a creature notices a player of its level."
  @spec notice_range() :: number()
  def notice_range, do: setting(:notice_range, @notice_range)

  @doc "The furthest a creature of any level notices a player from."
  @spec max_range() :: number()
  def max_range,
    do: max(notice_range(), setting(:front_range, @front_range)) * (1.0 + setting(:level_cap, @level_cap))

  @doc "The width of a humanoid's front, in degrees."
  @spec cone_degrees() :: number()
  def cone_degrees, do: setting(:cone_degrees, @cone_degrees)

  @doc "The humanoid kinds: Creature2 `unitRaceId` => what they are."
  @spec humanoids() :: %{non_neg_integer() => String.t()}
  def humanoids, do: @humanoids

  @doc "Is a Creature2 a humanoid, one with a front and a back?"
  @spec humanoid?(non_neg_integer() | nil) :: boolean()
  def humanoid?(creature_id) when is_integer(creature_id) do
    case Store.get_creature_full(creature_id) do
      {:ok, %{unitRaceId: race}} -> is_map_key(@humanoids, race)
      _ -> false
    end
  end

  def humanoid?(_creature_id), do: false

  @doc "Does a creature at `position` that looks along `yaw` (nil: all round) have the point `at` in front of it?"
  @spec in_front?(number() | nil, {number(), number(), number()}, {number(), number(), number()}) :: boolean()
  def in_front?(nil, _position, _at), do: true

  def in_front?(yaw, position, at) do
    off = Telegraph.angle_to(position, at) - yaw
    # The angle between the two, 0 to pi.
    abs(:math.atan2(:math.sin(off), :math.cos(off))) <= cone_degrees() * :math.pi() / 360 + @edge
  end

  @doc """
  The way a creature looks at `now`, as a yaw (nil: no facing is known, so it is all front): one that walks, the way it
  goes; else the rotation it was last given. One that has noticed a player turns to them in the client
  (`CreatureCombat.face/2`), but its front and back stay as they were until it is unaware again: else it would turn and
  catch at once whoever came up behind it. TEMPORARY: our reading of the demonstration.
  """
  @spec facing(map(), integer()) :: float() | nil
  def facing(c, now) do
    {ax, _, az} = from = CreatureCombat.current_position(c, now)
    {bx, _, bz} = to = CreatureCombat.current_position(c, now + @ahead_ms)

    if abs(ax - bx) > 0.001 or abs(az - bz) > 0.001,
      do: Telegraph.angle_to(from, to),
      else: rotation(c)
  end

  defp rotation(%{entity: entity}) do
    case Map.get(entity, :rotation) do
      {yaw, _, _} when is_number(yaw) -> yaw / 1
      _ -> nil
    end
  end

  defp setting(key, default),
    do: :bezgelor_world |> Application.get_env(:creature_awareness, []) |> Keyword.get(key, default)
end
