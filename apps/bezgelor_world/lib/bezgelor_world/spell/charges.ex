defmodule BezgelorWorld.Spell.Charges do
  @moduledoc """
  Ability charges (Spell4 abilityChargeCount / abilityRechargeTime /
  abilityRechargeCount), ported from NexusForever `CharacterSpell`: an ability
  with charges starts full; each cast uses one (`Spell.CheckCast` fails with
  SpellNoCharges at 0); while below the maximum, every abilityRechargeTime it
  regains abilityRechargeCount. Each change is sent as
  ServerSpellAbilityCharges (Spell4Base id, count). Concentrated Blade (Esper,
  level 4) and Punish (Stalker, level 5) have two.

  State is `%{spell4_id => %{count, recharging}}` (absent: full); the caster
  schedules `{:schedule_recharge, ms, spell4_id}` and calls `recharge/3`.
  """

  alias BezgelorProtocol.PacketWriter
  alias BezgelorProtocol.Packets.World.ServerSpellAbilityCharges

  @doc "The ability's maximum charges (0: it has none)."
  @spec max(map()) :: non_neg_integer()
  def max(spell4), do: Map.get(spell4, :ability_charge_count, 0) || 0

  @doc "Charges left (the maximum when unused)."
  @spec count(map(), map()) :: non_neg_integer()
  def count(charges, spell4) do
    case Map.get(charges, spell4.id) do
      %{count: count} -> count
      nil -> max(spell4)
    end
  end

  @doc "Can the ability be cast (no charges, or one left)?"
  @spec available?(map(), map()) :: boolean()
  def available?(charges, spell4), do: max(spell4) == 0 or count(charges, spell4) > 0

  @doc "Use a charge: the new state and the actions (the charge packet, and the recharge timer if it wasn't running)."
  @spec use(map(), map()) :: {map(), list()}
  def use(charges, spell4) do
    if max(spell4) == 0 do
      {charges, []}
    else
      entry = Map.get(charges, spell4.id, %{count: max(spell4), recharging: false})
      count = Kernel.max(entry.count - 1, 0)

      timer =
        if entry.recharging,
          do: [],
          else: [{:schedule_recharge, recharge_time(spell4), spell4.id}]

      {Map.put(charges, spell4.id, %{count: count, recharging: true}),
       [packet(spell4, count) | timer]}
    end
  end

  @doc "A recharge timer fired: regain charges, and keep the timer going while below the maximum."
  @spec recharge(map(), map()) :: {map(), list()}
  def recharge(charges, spell4) do
    case Map.get(charges, spell4.id) do
      %{count: count} ->
        count = min(count + Kernel.max(Map.get(spell4, :ability_recharge_count, 1) || 1, 1), max(spell4))
        full? = count >= max(spell4)

        timer = if full?, do: [], else: [{:schedule_recharge, recharge_time(spell4), spell4.id}]
        {Map.put(charges, spell4.id, %{count: count, recharging: not full?}), [packet(spell4, count) | timer]}

      nil ->
        {charges, []}
    end
  end

  @doc """
  ModifyAbilityCharges: add `delta` charges (up to the maximum; the recharge
  timer keeps running while still below it).
  """
  @spec add(map(), map(), integer()) :: {map(), list()}
  def add(charges, spell4, delta) do
    case Map.get(charges, spell4.id) do
      %{count: count} = entry when delta != 0 ->
        count = count |> Kernel.+(delta) |> Kernel.max(0) |> min(max(spell4))
        full? = count >= max(spell4)
        {Map.put(charges, spell4.id, %{entry | count: count, recharging: entry.recharging and not full?}),
         [packet(spell4, count)]}

      _ ->
        {charges, []}
    end
  end

  defp recharge_time(spell4), do: Kernel.max(Map.get(spell4, :ability_recharge_time, 0) || 0, 1000)

  @doc "ServerSpellAbilityCharges for a spell and count, as a caster action."
  @spec packet(map(), non_neg_integer()) :: tuple()
  def packet(spell4, count) do
    {:ok, writer} =
      ServerSpellAbilityCharges.write(
        %ServerSpellAbilityCharges{spell_id: spell4.base_spell_id, ability_charge_count: count},
        PacketWriter.new()
      )

    {:to_caster, :server_spell_ability_charges, PacketWriter.to_binary(writer)}
  end
end
