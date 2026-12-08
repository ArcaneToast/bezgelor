defmodule BezgelorWorld.Spell.DesignedLinks do
  @moduledoc """
  Spells an ability casts that no client table links to, restored from the
  ability's own tooltip. Carbine's server cast these from data the client
  never had; each entry names its evidence.

    * Pulse Blast (Spell4Base 26468, Engineer, level 1): its tooltip says it
      generates `$(eff=95337.data02rawint)` Volatility, an effect of
      "[Hidden] Engineer - Add 15 Volatility" (Spell4 42148: VitalModifier +15
      to Resource1, only in combat), which nothing references. Without it an
      Engineer's level 1 builder builds nothing and Electrocute (8 Volatility a
      pulse) can't be cast. Cast on the caster when the last of the blast's
      three hits executes (its damage spell, Spell4Base 22522, which only
      Pulse Blast casts): an Engineer is in combat from the blast's hit on
      (`Spell.Caster`), so the first blast at a creature builds too. Cast when
      Pulse Blast's own last phase executed, before its damage spell had hit
      anything, it built nothing until the zone had put the Engineer in combat.

    * Volatile Injection (Spell4Base 25951, Engineer, level 5): its tooltip
      says "Generate `$(eff=95324.data01rawint)` Volatility every
      `$(eff=204468.tickTimeMS)`s for `$(eff=204468.durationMS)`s"; 204468 is
      the periodic Proxy of "Volatile Injection - Volatility Gain" (Spell4
      78061: +5 Volatility, Spell4 42145, every 1 s for 10 s), which nothing
      references. Cast on the caster when Volatile Injection executes.

  Found by checking every level 1-6 ability's tooltip references against the
  spells its effects and thresholds reach (2026-10-10).

  Crafted food casts the buff its tooltip promises after eating when the meal's
  channel ends (`BezgelorWorld.Spell.FoodBuffs`, links derived by
  `tools/food_buffs.py`).
  """

  alias BezgelorData.Store
  alias BezgelorWorld.Spell.FoodBuffs

  @links %{
    22522 => [42148],
    25951 => [78061]
  }

  @doc "Spell4 ids to cast on the caster when a Spell4Base's cast finishes executing."
  @spec on_finish(map()) :: [non_neg_integer()]
  def on_finish(spell4) when is_map(spell4) do
    Map.get(@links, Map.get(spell4, :base_spell_id), []) ++ food(spell4)
  end

  def on_finish(_spell4), do: []

  # -- False Retreat's marker ---------------------------------------------------------------

  # The second press of False Retreat, "Return" (Spell4Base 23592), and the marker the first
  # press summons (SummonPet 85571 and its tiers: Creature2 35444 "Stalker - Fluff", 5 s).
  @marker_returns [23_592]
  @markers [35_444]
  @effect_summon_pet 0x62

  @doc """
  False Retreat (player reports 672, 1715). Client data: tooltip 317268, "1st Press: Drop a
  marker at your position for 5s and leap backwards 15m. 2nd Press: Leap back to your marker,
  dealing ... physical damage and Knocking Down 5 foes within 8m"; the archive's 2015-09-29 notes,
  "The jump will no longer fail if the Stalker is too far away from the initial position". The
  Return's only Proxy row (targetFlags 4, one cast) casts "Return Proxy" (39254: ForcedMove kind
  9, to its target) and that one "Damage Proxy" (39255: Spell4AoeTargetConstraints 299, 5 foes
  within 8 m). Not in the data, so **designed**, all behind `:false_retreat_marker` (on):

    * the marker stays where it was dropped, at the Stalker's feet, and attacks nothing
      (`marker?/1`, `Zone.Pets`): it was summoned as a class pet behind its owner and followed;
    * the Return's target is the caster's own marker, the unit of the creature its first press
      summoned (`marker_creature/2`): the Return has no telegraph and no AoE prerequisite, so it
      took nothing and never left;
    * the Return Proxy carries the marker's position as its point, so the Damage Proxy (no
      telegraph) takes its foes round the marker by its constraints (`Spell.AoeTargets`).
  """
  @spec marker_on?() :: boolean()
  def marker_on?, do: Application.get_env(:bezgelor_world, :false_retreat_marker, true) == true

  @doc "Is Creature2 `creature_id` a marker that stays where it was summoned (`marker_on?/0`)?"
  @spec marker?(non_neg_integer()) :: boolean()
  def marker?(creature_id), do: creature_id in @markers and marker_on?()

  @doc """
  The Creature2 of the marker an execution of `spell4` returns to: for a Return, the marker
  its root spell (`root_spell4_id`, the first press of that tier) summons; nil otherwise or with
  `:false_retreat_marker` off.
  """
  @spec marker_creature(map(), non_neg_integer()) :: non_neg_integer() | nil
  def marker_creature(%{base_spell_id: base}, root_spell4_id) when base in @marker_returns do
    if marker_on?() do
      root_spell4_id
      |> Store.get_spell4_effects()
      |> Enum.find_value(fn row ->
        id = Map.get(row, :dataBits00, 0)
        if Map.get(row, :effectType) == @effect_summon_pet and id in @markers, do: id
      end)
    end
  end

  def marker_creature(_spell4, _root_spell4_id), do: nil

  defp food(%{id: id}) when is_integer(id), do: List.wrap(FoodBuffs.buff(id))
  defp food(_spell4), do: []
end
