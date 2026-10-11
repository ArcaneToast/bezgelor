defmodule BezgelorWorld.Spell.SupportEffects do
  @moduledoc """
  Instant effects the other classes' starting abilities need, run by
  `BezgelorWorld.Spell.Caster` on each selected target. NexusForever has no
  handlers for these (beyond packet models), so each is designed from the
  client tables:

    * Heal (10): `DamageCalculator.heal/4` on a friendly, living player (the
      caster, or another player it can't attack; creatures aren't healed),
      capped at the missing health. CombatLogHeal (amount, overheal) and a
      Heal effect result in ServerSpellGo; the zone applies `{:heal, guid, amount}`.
      Mind Over Body, Reverie, Vitality Burst, Runic Healing, Crisis Wave, Emission.
      Periodic rows (tickTime > 0, Mending Probes' HoT) are left to the aura
      framework.
    * Absorption (29): an absorb shield of the same formula (no crit) for
      durationTime ms, as `{:absorb, guid, amount, duration_ms}`; damage to the
      player takes from it first (`Caster` reads the unit's `:absorb`).
      Phantasmal Armor, Runes of Protection, Spectral Form. Showing it as a
      buff (ServerSpellBuffsAdd) belongs to the aura framework.
    * ForcedMove (3) on the caster: moves it dataBits02 metres (a float, 20 for
      Gate) along its facing, as `{:forced_move, guid, position}`; the zone moves
      it and tells everyone (ServerEntityCommand SetPosition).
    * ProxyRandomExclusive (96): casts one of up to five spells (dataBits00,
      02, 04, ...), each with a weight (01, 03, 05, ...): the Spellslinger's
      auto-attack picks Pistol Shot 1 or 2 at 50/50.
    * ModifySpellCooldown (73) on the caster: `{:modify_cooldown, spell4_base_id,
      mode, value}` for the caster to apply (dataBits01 is the Spell4Base,
      dataBits03 a float; dataBits02 0 sets the remaining cooldown to that
      share of the full one, Charged Shot C1 = 0 s; 2 adds that many ms,
      Impale's -1500 on Punish).
    * Fluff (17): nothing, but listed in ServerSpellGo like NexusForever's
      empty Fluff handler (the client plays its visuals).
  """

  alias BezgelorProtocol.PacketWriter
  alias BezgelorProtocol.Packets.World.ServerCombatLog
  alias BezgelorWorld.Faction
  alias BezgelorWorld.Spell.DamageCalculator

  @effect_forced_move 0x03
  @effect_heal 0x0A
  @effect_fluff 0x11
  @effect_absorption 0x1D
  @effect_modify_spell_cooldown 0x49
  @effect_proxy_random_exclusive 0x60

  @combat_result_hit 2

  @doc "Effect types handled here."
  def types,
    do: [
      @effect_forced_move,
      @effect_heal,
      @effect_fluff,
      @effect_absorption,
      @effect_modify_spell_cooldown,
      @effect_proxy_random_exclusive
    ]

  @doc """
  Heal `target` by `effect` from `caster` (an instant Heal or one HoT tick):
  NexusForever's formula, capped at the missing health. Returns the
  ServerSpellGo effect info and the actions (CombatLogHeal, `{:heal, guid,
  amount}`).
  """
  @spec heal_target(map(), non_neg_integer(), map(), map(), map(), keyword()) :: {map(), list()}
  def heal_target(effect, effect_id, target, spell4, caster_unit, opts) do
    d = DamageCalculator.heal(caster_unit, target, effect, opts)
    missing = max(Map.get(target, :max_health, 0) - Map.get(target, :health, 0), 0)
    healed = min(d.adjusted_damage, missing)
    overheal = d.adjusted_damage - healed

    info = %{
      entry: effect,
      effect_unique_id: effect_id,
      damage: Map.merge(d, %{adjusted_damage: healed, overkill_amount: overheal})
    }

    log =
      encode(%ServerCombatLog{
        entry:
          {:heal,
           %{
             amount: healed,
             overheal: overheal,
             effect_type: @effect_heal,
             cast_data: cast_data(caster_unit, target, spell4, d.combat_result)
           }}
      })

    heal = if healed > 0, do: [{:heal, target.guid, healed}], else: []
    {info, [{:to_all, :server_combat_log, log} | heal]}
  end

  @doc """
  Run effect `type` on target `t` (at `index` in `targets`). `acc` is
  `{targets, actions, proxies}` as in `Caster`; returns the updated accumulator.
  """
  def apply(type, effect, effect_id, t, index, spell4, caster_unit, opts, acc)

  def apply(@effect_heal, effect, effect_id, t, index, spell4, caster_unit, opts, acc) do
    {targets, actions, proxies} = acc
    target = t.unit
    # Heals over time (tickTime: Mending Probes) belong to the aura framework.
    periodic? = (Map.get(effect, :tickTime, 0) || 0) > 0

    if not periodic? and healable?(target, caster_unit) do
      {info, new_actions} = heal_target(effect, effect_id, target, spell4, caster_unit, opts)

      {List.replace_at(targets, index, %{t | effects: t.effects ++ [info]}), actions ++ new_actions,
       proxies}
    else
      acc
    end
  end

  def apply(@effect_absorption, effect, effect_id, t, index, spell4, caster_unit, opts, acc) do
    {targets, actions, proxies} = acc
    target = t.unit

    if healable?(target, caster_unit) do
      d = DamageCalculator.heal(caster_unit, target, effect, Keyword.put(opts, :crit, false))
      amount = d.adjusted_damage
      duration = Map.get(effect, :durationTime, 0) || 0

      # Listed with its duration so the client shows the shield as a buff;
      # the aura (`absorb: true`) goes when the shield is used up or expires.
      info = %{entry: effect, effect_unique_id: effect_id, time_remaining: if(duration > 0, do: duration, else: -1)}
      aura = BezgelorWorld.Spell.AuraEffects.aura(effect, effect_id, spell4, caster_unit, %{absorb: true})

      log =
        encode(%ServerCombatLog{
          entry:
            {:absorption,
             %{amount: amount, cast_data: cast_data(caster_unit, target, spell4, @combat_result_hit)}}
        })

      {List.replace_at(targets, index, %{t | effects: t.effects ++ [info]}),
       actions ++
         [
           {:to_all, :server_combat_log, log},
           {:absorb, target.guid, amount, duration},
           {:apply_aura, target.guid, aura}
         ], proxies}
    else
      acc
    end
  end

  def apply(@effect_forced_move, effect, effect_id, t, index, _spell4, caster_unit, _opts, acc) do
    {targets, actions, proxies} = acc

    if t.unit.guid == caster_unit.guid do
      bits =
        case Map.get(effect, :dataBits02, 0) do
          0 -> Map.get(effect, :dataBits01, 0)
          bits -> bits
        end

      distance = bits_to_float(bits)
      destination = forward(caster_unit.position, yaw(caster_unit), distance)
      info = %{entry: effect, effect_unique_id: effect_id}

      {List.replace_at(targets, index, %{t | effects: t.effects ++ [info]}),
       actions ++ [{:forced_move, caster_unit.guid, destination}], proxies}
    else
      acc
    end
  end

  def apply(@effect_fluff, effect, effect_id, t, index, _spell4, _caster_unit, _opts, acc) do
    {targets, actions, proxies} = acc
    info = %{entry: effect, effect_unique_id: effect_id}
    {List.replace_at(targets, index, %{t | effects: t.effects ++ [info]}), actions, proxies}
  end

  def apply(@effect_modify_spell_cooldown, effect, effect_id, t, index, _spell4, caster_unit, _opts, acc) do
    {targets, actions, proxies} = acc

    if t.unit.guid == caster_unit.guid do
      info = %{entry: effect, effect_unique_id: effect_id}

      action =
        {:modify_cooldown, Map.get(effect, :dataBits01, 0), Map.get(effect, :dataBits02, 0),
         bits_to_float(Map.get(effect, :dataBits03, 0))}

      {List.replace_at(targets, index, %{t | effects: t.effects ++ [info]}), actions ++ [action],
       proxies}
    else
      acc
    end
  end

  def apply(@effect_proxy_random_exclusive, effect, effect_id, t, index, _spell4, caster_unit, opts, acc) do
    {targets, actions, proxies} = acc
    info = %{entry: effect, effect_unique_id: effect_id, proxy: true}
    targets = List.replace_at(targets, index, %{t | effects: t.effects ++ [info]})

    choices =
      for i <- [0, 2, 4, 6, 8],
          spell = Map.get(effect, :"dataBits0#{i}", 0) || 0,
          spell > 0,
          do: {spell, Map.get(effect, :"dataBits0#{i + 1}", 0) || 0}

    case pick(choices, Keyword.get(opts, :random)) do
      nil ->
        {targets, actions, proxies}

      spell4_id ->
        target = if t.unit.guid == caster_unit.guid, do: %{}, else: %{target_id: t.unit.guid}
        proxy = Map.merge(%{spell4_id: spell4_id, proxy_effect_id: effect_id}, target)
        {targets, actions, proxies ++ [proxy]}
    end
  end

  # A weighted pick among {spell4_id, weight}; equal chances when no weights.
  defp pick([], _random), do: nil

  defp pick(choices, random) do
    total = choices |> Enum.map(&elem(&1, 1)) |> Enum.sum()
    random = random || fn low, high -> low + :rand.uniform(high - low) - 1 end

    if total <= 0 do
      choices |> Enum.at(random.(0, length(choices))) |> elem(0)
    else
      roll = random.(0, total)

      Enum.reduce_while(choices, roll, fn {spell, weight}, left ->
        if left < weight, do: {:halt, {:picked, spell}}, else: {:cont, left - weight}
      end)
      |> case do
        {:picked, spell} -> spell
        _ -> choices |> List.last() |> elem(0)
      end
    end
  end

  @doc """
  Can `caster` heal (or shield) `target`? Itself, or a living player it can't
  attack (players can't attack players yet, as in NexusForever). Creatures
  aren't healed.
  """
  @spec healable?(map(), map()) :: boolean()
  def healable?(target, caster) do
    # Not a duel opponent, and a duellist only by itself (Zone.Duels).
    not BezgelorWorld.Zone.Duels.hostile?(target, caster) and
      not BezgelorWorld.Zone.Duels.interferes?(target, caster) and
      Map.get(target, :alive?, true) and (Map.get(target, :health, 1) || 0) > 0 and
      (target.guid == caster.guid or
         (Map.get(target, :type) == :player and
            not Faction.can_attack?(Map.get(target, :faction, 166), Map.get(caster, :faction, 166))) or
         (Map.get(target, :type) == :player and Map.get(caster, :type) == :player))
  end

  # Forward is (-sin yaw, -cos yaw) in x/z, as telegraphs are placed
  # (BezgelorCore.Telegraph.rotate_point of a +z offset).
  defp forward({x, y, z}, yaw, distance),
    do: {x - :math.sin(yaw) * distance, y, z - :math.cos(yaw) * distance}

  defp yaw(%{rotation: {yaw, _, _}}) when is_number(yaw), do: yaw / 1
  defp yaw(_), do: 0.0

  defp cast_data(caster, target, spell4, result),
    do: %{caster_id: caster.guid, target_id: target.guid, spell4_id: spell4.id, combat_result: result}

  defp bits_to_float(bits) when is_integer(bits) do
    case <<bits::unsigned-32>> do
      <<value::float-32>> -> value
      _ -> 0.0
    end
  end

  defp bits_to_float(_), do: 0.0

  defp encode(%module{} = packet) do
    {:ok, writer} = module.write(packet, PacketWriter.new())
    PacketWriter.to_binary(writer)
  end
end
