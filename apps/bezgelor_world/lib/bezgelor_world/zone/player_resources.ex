defmodule BezgelorWorld.Zone.PlayerResources do
  @moduledoc """
  A player's class resources, ability charges and absorb shield as its zone
  instance keeps them (in its player info), as pure functions. Each returns
  the new player info and what to send: `{:to_all, opcode, binary}` (every
  player in the zone) or `{:to_player, opcode, binary}`.

    * Entry (`enter/2`): the resources that start full (Focus, Suit Power,
      Spell Power; `BezgelorWorld.Spell.Vital.initial/1`) and the abilities
      with charges (ServerSpellAbilityCharges at their maximum, as NexusForever
      `CharacterSpell.InitialiseAbilityCharges` sends when the ability is set up).
    * `modify_vital/5`: a VitalModifier or a cost; the Stat update goes to everyone.
    * `regen/4`: Focus, Suit Power and Spell Power refilling over time.
    * Absorb shields (`add_absorb/4`, `consume_absorb/3`, `absorb_left/2`):
      one pool per player, the largest unexpired grant (refreshing Phantasmal
      Armor replaces rather than stacks; WildStar absorbs from one spell don't
      stack).
  """

  alias BezgelorData.Store
  alias BezgelorProtocol.PacketWriter
  alias BezgelorProtocol.Packets.World.ServerEntityStatUpdateFloat
  alias BezgelorWorld.Spell.{Charges, Vital}

  @type outbound :: [{:to_all | :to_player, atom(), binary()}]

  @doc "Starting resources and charges for a player entering the zone."
  @spec enter(map(), non_neg_integer()) :: {map(), outbound()}
  def enter(info, guid) do
    vitals = Vital.initial(info.properties)
    stats = for {vital, value} <- vitals, do: stat_update(guid, Vital.stat(vital), value)

    charges =
      for base <- get_in(info, [:spells, :abilities]) || [],
          {:ok, spell4} <- [Store.get_spell4_for_tier(base, 1)],
          Charges.max(spell4) > 0 do
        {:to_caster, opcode, bin} = Charges.packet(spell4, Charges.max(spell4))
        {:to_player, opcode, bin}
      end

    {Map.merge(info, %{vitals: vitals, absorb: nil}), stats ++ charges}
  end

  @doc "Change a vital (class-specific vitals resolve through the player's class)."
  @spec modify_vital(map(), non_neg_integer(), non_neg_integer(), number(), non_neg_integer() | nil) ::
          {map(), outbound()}
  def modify_vital(info, guid, vital, delta, class_id) do
    case Vital.modify(info.vitals, info.properties, vital, delta, class_id) do
      {:changed, vitals, stat, value} -> {%{info | vitals: vitals}, [stat_update(guid, stat, value)]}
      :unchanged -> {info, []}
    end
  end

  @doc """
  Regenerate over `ms`, and out of combat for `out_of_combat_ms` let builder
  resources drain (`Vital.decay/5`); only changed resources are sent.
  """
  @spec regen(map(), non_neg_integer(), boolean(), non_neg_integer(), non_neg_integer()) :: {map(), outbound()}
  def regen(info, guid, in_combat?, ms, out_of_combat_ms \\ 0) do
    decay =
      if in_combat?,
        do: [],
        else:
          Vital.decay(info.vitals, info.properties, get_in(info, [:character, :class]), out_of_combat_ms, ms)

    info.vitals
    |> Vital.regen(info.properties, in_combat?, ms)
    |> Kernel.++(decay)
    |> Enum.reduce({info, []}, fn {vital, delta}, {info, out} ->
      {info, more} = modify_vital(info, guid, vital, delta, nil)
      {info, out ++ more}
    end)
  end

  @doc "Grant an absorb shield of `amount` for `duration_ms` (0: until used)."
  @spec add_absorb(map(), non_neg_integer(), non_neg_integer(), integer()) :: map()
  def add_absorb(info, amount, duration_ms, now) do
    expires_at = if duration_ms > 0, do: now + duration_ms

    case absorb_left(info, now) do
      left when left >= amount -> info
      _ -> Map.put(info, :absorb, %{amount: amount, expires_at: expires_at})
    end
  end

  @doc "Damage the shield took."
  @spec consume_absorb(map(), non_neg_integer(), integer()) :: map()
  def consume_absorb(info, amount, now) do
    case Map.get(info, :absorb) do
      %{amount: left} = absorb ->
        if absorb_left(info, now) > amount,
          do: Map.put(info, :absorb, %{absorb | amount: left - amount}),
          else: Map.put(info, :absorb, nil)

      _ ->
        info
    end
  end

  @doc "The shield left at `now` (0 without one, or once expired)."
  @spec absorb_left(map(), integer()) :: non_neg_integer()
  def absorb_left(info, now) do
    case Map.get(info, :absorb) do
      %{amount: amount, expires_at: nil} -> amount
      %{amount: amount, expires_at: expires_at} when expires_at > now -> amount
      _ -> 0
    end
  end

  defp stat_update(guid, stat, value) do
    {:ok, writer} =
      ServerEntityStatUpdateFloat.write(
        %ServerEntityStatUpdateFloat{unit_id: guid, stat: stat, value: value / 1},
        PacketWriter.new()
      )

    {:to_all, :server_entity_stat_update_float, PacketWriter.to_binary(writer)}
  end
end
