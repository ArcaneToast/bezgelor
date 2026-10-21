defmodule BezgelorWorld.Spell.Summons do
  @moduledoc """
  SummonCreature (Spell4Effects type 0x15): the spell puts creatures in the world for its caster.
  NexusForever has the type and no handler; the client has no code for it (the creature comes to
  it as any other, ServerEntityCreate).

  ## Evidence

  The 1,951 rows read, by the values they share:

    * `dataBits00`: the Creature2 (683 different; Fear Fetish Mojo's 108392: 31530 "Moodie Fear
      Fetish - Q6667"; the Skug Queen's 7702 "Skug Larva - Summoned NPC");
    * `dataBits02`: how many (1 in 1,842 rows; up to 15);
    * `dataBits03` and `dataBits04`: whole metres, the nearest and farthest it is put from where
      the row lands (5 and 5 in 682 rows; 10 and 12 for the Shadow Master's minions; none for the
      Fetish, which is put at the point);
    * `dataBits05`: degrees, 90, 180, 270, 360 and steps of 72 or 60 across the rows of one spell
      (the Shadow Master's 0/72/144/216/288, the Warplot ship's 60/180/300): the direction each
      row's creature is put in, round the spot the row lands on;
    * the row's `targetFlags`: where (1 the caster, 1,268 rows; 2 the primary target, 580: the
      Fetish at its cast's field unit, `Spell.FieldUnit`; 4 the telegraph's targets);
    * `durationTime`: how long it stays (60 s in 560 rows, 10 s in 187; none in 197).

  Not read (no meaning found in the client or the tables): `dataBits01` (164 values, 1 to 636;
  the Fetish's 17; the same value across unrelated creatures, perhaps a behaviour of the retail
  server's own), `dataBits06` (68 rows: some name a Spline2, some do not), `dataBits07`
  (4294967293 in 33 rows), `dataBits08` (6 rows, Spell4-like ids), `dataBits09` (18 rows).

  ## What the server does

  `actions/4` turns each row into `{:summon_creature, caster_guid, summon}` for each target its
  flags take; `BezgelorWorld.Zone.Summons` puts `count` creatures at their spots for the caster
  and takes them away when the duration runs out. The row's duration still holds the cast's
  ServerSpellFinish (Fear Fetish Mojo's 10 s, as before).

  **Designed** (docs/design/designed-values.md, "Spells: auras and effects"): each creature is put
  `dataBits03`..`dataBits04` m (a random distance between them) from the spot in the direction
  `dataBits05` degrees round from the caster's facing, facing as the caster; on the caster's
  faction and level; a player's creature only fights back, a creature's joins its summoner's fight;
  a row with no duration lasts `undated_ms/0`.
  """

  @effect_summon_creature 0x15
  # A row with no durationTime: designed (none in the data says how long).
  @undated_ms 300_000

  @type t :: %{
          creature_id: pos_integer(),
          source_spell4_id: non_neg_integer(),
          count: pos_integer(),
          position: {float(), float(), float()},
          yaw: float(),
          angle: float(),
          min_distance: float(),
          max_distance: float(),
          duration_ms: pos_integer()
        }

  @doc "The SummonCreature effect type."
  @spec type() :: non_neg_integer()
  def type, do: @effect_summon_creature

  @doc "How long a creature of a row with no duration stays (ms, designed)."
  @spec undated_ms() :: pos_integer()
  def undated_ms, do: @undated_ms

  @doc """
  The `{:summon_creature, caster_guid, summon}` actions of a SummonCreature `effect` of `spell4`
  cast by `caster`: one for each target whose flags match the row's targetFlags. Pure.
  """
  @spec actions(map(), [map()], map(), map()) :: [{:summon_creature, non_neg_integer(), t()}]
  def actions(effect, targets, caster, spell4) do
    flags = Map.get(effect, :targetFlags, 0) || 0

    for t <- targets,
        Bitwise.band(t.flags, flags) != 0,
        (Map.get(effect, :dataBits00) || 0) > 0,
        do: {:summon_creature, caster.guid, summon(effect, t.unit, caster, spell4)}
  end

  @doc "What a SummonCreature `effect` of `spell4` puts at `at` (a Spell.Unit) for `caster`."
  @spec summon(map(), map(), map(), map()) :: t()
  def summon(effect, at, caster, spell4) do
    {near, far} =
      Enum.min_max([Map.get(effect, :dataBits03) || 0, Map.get(effect, :dataBits04) || 0])

    %{
      creature_id: Map.get(effect, :dataBits00),
      source_spell4_id: Map.get(spell4, :id, 0),
      count: max(Map.get(effect, :dataBits02) || 1, 1),
      position: at.position,
      yaw: yaw(caster),
      angle: (Map.get(effect, :dataBits05) || 0) / 1,
      min_distance: near / 1,
      max_distance: far / 1,
      duration_ms:
        case Map.get(effect, :durationTime) do
          ms when is_integer(ms) and ms > 0 -> ms
          _ -> @undated_ms
        end
    }
  end

  @doc """
  The spots of `summon`'s creatures: `count` of them, each `min_distance`..`max_distance` from
  its position (`random.()` in [0, 1) picks between them) in the direction `angle` degrees round
  from its facing. Forward is (-sin yaw, -cos yaw).
  """
  @spec positions(t(), (-> float())) :: [{float(), float(), float()}]
  def positions(summon, random \\ &:rand.uniform/0) do
    {x, y, z} = summon.position
    heading = summon.yaw + summon.angle * :math.pi() / 180

    for _ <- 1..summon.count do
      d = summon.min_distance + (summon.max_distance - summon.min_distance) * random.()
      {x - :math.sin(heading) * d, y / 1, z - :math.cos(heading) * d}
    end
  end

  defp yaw(%{rotation: {yaw, _, _}}) when is_number(yaw), do: yaw / 1
  defp yaw(_), do: 0.0
end
