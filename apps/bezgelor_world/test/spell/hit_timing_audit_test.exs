defmodule BezgelorWorld.Spell.HitTimingAuditTest do
  @moduledoc """
  Which class abilities of levels 1-15 land at the caster's Hit (`BezgelorWorld.Spell.HitTiming`),
  from the client's tables and the models: every SpellLevel ability (no prerequisite, one per
  Spell4Base) whose own damage or heal rows, or those of a spell it proxies, the client times by
  the caster's animation for some playable race and sex of the class (CharacterCreation). The list
  is docs/research/2026-10-22-hit-timing.md's; a change to it is a change to the data or the rule.
  """
  use ExUnit.Case, async: true

  alias BezgelorData.Store
  alias BezgelorWorld.Spell.HitTiming

  @classes [1, 2, 3, 4, 5, 7]
  # Proxy (0x1A), ProxyLinearAE (0x13), ProxyChannel (0x19), ProxyChannelVariableTime (0x5E),
  # ProxyRandomExclusive (0x60).
  @proxies [0x13, 0x19, 0x1A, 0x5E, 0x60]

  # Spell4 ids (tier 1) of the abilities that change, by class.
  @expected %{
    # Kick, Shield Burst, Atomic Surge, Emergency Reserves, Plasma Blast
    1 => [32342, 32351, 32358, 57694, 58591],
    # Urgent Withdrawal, Hyper Wave, Feedback, Obstruct Vision
    2 => [34522, 41275, 41864, 51605],
    # Reap, Reverie (via 33183), Incapacitate, Psychic Frenzy
    3 => [32936, 33181, 33359, 36009],
    # Gamma Rays, Triage, Crisis Wave, Atomize, Flash, Magnetic Lockdown, Paralytic Surge
    4 => [29874, 29888, 41382, 41496, 41926, 42338, 42352],
    # Decimate, Punish
    5 => [48033, 48584],
    # Flash Freeze, Quick Draw (via 43498), Arcane Shock, Chill
    7 => [34353, 43468, 46160, 43609]
  }

  defp kit(class) do
    class
    |> Store.get_class_spell_levels()
    |> Enum.filter(&(&1.characterLevel <= 15 and &1.prerequisiteId == 0))
    |> Enum.flat_map(fn entry ->
      case Store.get(:spells, entry.spell4Id) do
        {:ok, spell4} -> [spell4]
        :error -> []
      end
    end)
    |> Enum.uniq_by(& &1.base_spell_id)
  end

  defp casters(class) do
    for row <- Store.list(:character_creations),
        row.classId == class,
        row.raceId > 0,
        uniq: true,
        do: %{type: :player, class: class, race: row.raceId, sex: row.sex}
  end

  # The largest animation part the client adds to any of the spell's rows, over the casters.
  defp animation_ms(spell4, casters) do
    for effect <- Store.get_spell4_effects(spell4.id),
        caster <- casters,
        timing = HitTiming.timing(effect, spell4, caster),
        timing != nil,
        reduce: 0,
        do: (max -> max(max, timing.animation_ms))
  end

  defp proxied(spell4) do
    for effect <- Store.get_spell4_effects(spell4.id),
        effect.effectType in @proxies,
        {:ok, proxied} <- [Store.get(:spells, Map.get(effect, :dataBits00, 0))],
        do: proxied
  end

  test "the class abilities of levels 1-15 that land at the caster's Hit" do
    changed =
      for class <- @classes, into: %{} do
        casters = casters(class)
        assert casters != [], "no playable race for class #{class}"

        ids =
          for spell4 <- kit(class),
              Enum.any?([spell4 | proxied(spell4)], &(animation_ms(&1, casters) > 0)),
              do: spell4.id

        {class, Enum.sort(ids)}
      end

    expected = Map.new(@expected, fn {class, ids} -> {class, Enum.sort(ids)} end)
    assert changed == expected

    total = @classes |> Enum.map(&length(kit(&1))) |> Enum.sum()
    assert total == 114
    assert changed |> Map.values() |> List.flatten() |> length() == 26
  end
end
