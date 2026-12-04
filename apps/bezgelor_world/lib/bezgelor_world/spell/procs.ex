defmodule BezgelorWorld.Spell.Procs do
  @moduledoc """
  Proc auras (Spell4Effects type 14, `BezgelorWorld.Spell.AuraEffects`): when
  their trigger happens to the unit holding them, the aura's caster casts the
  proc's spell. Pure; the zone reports the triggers and runs the casts.

  A Proc row: dataBits00 the trigger, 01 the Spell4 cast, 02 the chance (a
  float, 1.0 = always), 03 the target, 04 the internal cooldown (ms), 05 the
  charges (0 = unlimited).

  No client or NexusForever source names the triggers (the client never sees
  them; NexusForever has no proc code), so the ones the level 1-15 kits use
  are read from how the tables use them (2,637 + 851 rows):

  | Trigger | Meaning | Evidence |
  |---|---|---|
  | 0 | the holder died | Analyze Weakness' debuff resets its cooldown "if the target dies" (60738 -> 60139) |
  | 12 | the holder dealt damage | Psychic Frenzy's "Focus Add" (36163 -> +1 Psi per hit), Eradication ExoSuit's damage proc |
  | 16 | the holder took damage | "On Get Damaged Any ..." rows; Stealth On cancels stealth (38784 -> 72838); Healing Salve heals |
  | 44 | the holder left combat | "On Exit Combat: Stealth - Cooldown" (63366) |
  | 51 | the holder avoided (deflected) an attack | Nano Skin: Evasive's "Deflect Addition" (87860) |
  | 145 | the holder landed a critical hit or heal | the item specials that act "on critical" (Probing Strike, Pyropulse, Staggering, Vampirism; their tooltips count critical heals); the Warrior's "On Start" 46707 gives Breaching Strikes' Fluff 54378, which its cast needs. Direct hits and heals only: periodic ticks do not fire it |
  | 217 / 218 | the holder entered / left stealth | Nano Skin stances' "Stealth Buff" / "Remove Stealth Buff" |

  Target (dataBits03, designed): 4 is the other unit of the event (the enemy
  damaged: Psychic Frenzy's spell is "Single Target Enemy", Eradication's
  damage proc hits it); anything else is the holder (Healing Salve's heal on
  the damaged ally, Stealth's cancel on the Stalker).

  ## The spells that set a proc off (dataBits07, dataBits08)

  A proc may name the spells whose hit sets it off: dataBits07 a selector and
  dataBits08 an id, read as ModifySpellCooldown reads its dataBits00 and 01
  (`Spell.CooldownModifier.matches?/3`, from the client's code): 0 a Spell4Base,
  1 a Spell4, 2 a spell group (Spell4GroupList). Of the 3,498 Proc rows, 1,350
  name a group, 90 a Spell4 and 39 a Spell4Base; the rest (selector 0, id 0)
  take any spell. The reading fits the names: the 39 ids of selector 0 are
  Spell4Base rows (Arcane Missiles, Mending Probes, Collider), the ids of
  selector 1 Spell4 rows ("Gate - Action Bar"), and the groups match the AMP
  tooltips: Trigger Fingers' "Landing a hit with Quick Draw or Rapid Fire" names
  group 558 (Rapid Fire's and Quick Draw's damage spells), Frost Snap's "your
  Flash Freeze or Chill" group 451, Laceration's "Your sword attacks" group 300
  (Relentless Strikes and the Warrior's other builders), Crippling Blows' "a
  Consumer" group 327, The Humanity's "a Finisher" group 236. Group 333 (4,881
  spells: the class abilities' and creatures' direct attacks, not the procs' own
  damage spells) is the "direct hit" of Cheap Shot and Bloodlust; a tooltip says
  so outright: "When you take direct damage" (129693, group 333).

  The spell of a hit is the Spell4 whose effect landed and the cast that started
  its chain (`:root_spell4_id`, the ability a proxy came from); either matching
  is enough. An event that names no spell (death, stealth, combat's end) sets
  off only procs that name none.

  ## Procs do not set off procs (designed)

  A hit from a spell one of the attacker's own procs cast (the proc's spell, or
  a spell it proxies) sets off no procs, the attacker's or the victim's. No
  source says how the retail server bounded proc chains; without a bound, a
  damage proc that names no spells (Entrapment's 79864) or whose group holds
  its own damage (Precision's 70985, group 463) would set itself off at once,
  and two damage procs could set each other off. The other 11 damage procs AMPs
  carry on triggers 12 and 145 name spells that leave their own damage out.
  """

  alias BezgelorWorld.Spell.{Auras, CooldownModifier}

  @death 0
  @dealt_damage 12
  @took_damage 16
  @left_combat 44
  @avoided 51
  @dealt_crit 145
  @entered_stealth 217
  @left_stealth 218

  @target_other 4

  @doc "Trigger ids by name."
  def triggers,
    do: %{
      death: @death,
      dealt_damage: @dealt_damage,
      took_damage: @took_damage,
      left_combat: @left_combat,
      avoided: @avoided,
      dealt_crit: @dealt_crit,
      entered_stealth: @entered_stealth,
      left_stealth: @left_stealth
    }

  @doc """
  `trigger` (an atom of `triggers/0`) happened to the unit `holder` (guid)
  holding `auras`; `other` is the event's other unit (the unit damaged or the
  attacker), or nil. Returns `{auras, events, casts}`, `casts` being
  `{caster_guid, request}` for the zone to run (`Spell.Caster.cast/4`, not
  user-initiated).

  `opts[:source]` is the spell of the event (`%{spell4_id, root_spell4_id}`,
  a hit's), or nil: a proc that names spells fires only for one of them.
  """
  @spec fire(Auras.t(), atom(), non_neg_integer(), non_neg_integer() | nil, integer(), keyword()) ::
          {Auras.t(), [Auras.event()], [{non_neg_integer(), map()}]}
  def fire(auras, trigger, holder, other, now, opts \\ []) do
    random = Keyword.get(opts, :random, &:rand.uniform/0)
    source = Keyword.get(opts, :source)
    id = Map.fetch!(triggers(), trigger)

    auras
    |> Auras.procs(id)
    |> Enum.filter(&(Auras.proc_ready?(&1, now) and set_off?(&1.proc, source)))
    |> Enum.reduce({auras, [], []}, fn aura, {auras, events, casts} ->
      %{proc: proc} = aura

      if proc.spell4_id > 0 and random.() <= proc.chance do
        {auras, fired_events} = Auras.proc_fired(auras, unconsumed(aura), now)
        target = proc_target(aura, holder, other)

        request =
          %{spell4_id: proc.spell4_id, user_initiated: false}
          |> Map.merge(if target && target != aura.caster_guid, do: %{target_id: target}, else: %{})

        {auras, events ++ fired_events, casts ++ [{aura.caster_guid, request}]}
      else
        {auras, events, casts}
      end
    end)
  end

  @doc """
  Does the proc fire for an event of `source` (`fire/6`)? One that names no
  spells does; one that names spells only for a source whose spell or root
  spell is among them.
  """
  @spec set_off?(map(), map() | nil) :: boolean()
  def set_off?(proc, source) do
    case Map.get(proc, :filter) do
      nil -> true
      {selector, id} -> Enum.any?(source_spells(source), &CooldownModifier.matches?(selector, id, &1))
    end
  end

  @doc """
  Was the event's spell (`source`) cast by one of the procs in `auras` (the
  proc's spell or one it proxies, which has it as its root)? Such a hit sets
  off no procs (the moduledoc).
  """
  @spec from_proc?(Auras.t(), map() | nil) :: boolean()
  def from_proc?(auras, source) do
    case source_spells(source) do
      [] -> false
      spells -> Enum.any?(Map.values(auras), &(Map.get(Map.get(&1, :proc) || %{}, :spell4_id) in spells))
    end
  end

  defp source_spells(%{} = source),
    do: Enum.uniq(for key <- [:spell4_id, :root_spell4_id], id = Map.get(source, key), is_integer(id) and id > 0, do: id)

  defp source_spells(_source), do: []

  # A class "On Start" passive (`Zone.SpecHooks.class_start_passive?/1`) lasts for good: its
  # procs are not used up (charges 0, unlimited), whatever their dataBits05.
  defp unconsumed(%{spell4_id: spell4_id, proc: proc} = aura) do
    if BezgelorWorld.Zone.SpecHooks.class_start_passive?(spell4_id),
      do: %{aura | proc: %{proc | charges: 0}},
      else: aura
  end

  defp unconsumed(aura), do: aura

  defp proc_target(%{proc: %{target: @target_other}}, _holder, other) when is_integer(other), do: other
  defp proc_target(_aura, holder, _other), do: holder
end
