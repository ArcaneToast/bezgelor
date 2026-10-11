defmodule BezgelorWorld.Appearance.CostumeRules do
  @moduledoc """
  The costume rules that are pure functions of the client's tables, decoded
  from the client (the numbers are GameFormula rows, not ours):

  **Dye cost** (decompiled `Costume:GetCostOfChanges`, 0x140741000 -> 0x14073faf0
  -> 0x14070c8c0). Each dye channel set to a **different** ramp costs

      ceil(base[channel] x slot_factor x ramp.costMultiplier x 5 ^ ((level - 10) / 10))

  credits, at least 1: `base` is GameFormula 602 `dataint0..2` (384, 256, 128
  copper for channels 0, 1, 2), `5`, `-10` and `10` its `datafloat0..2`, the player's
  `level`, and `slot_factor` GameFormula 1326: 1.0 for chest and legs, 0.7 for head
  and shoulders, 0.8 for feet and hands (`datafloat0`, `datafloat2`, `datafloat1`).
  **The weapon slot is free** (the client's cost function has no factor for it).
  Removing a dye, or keeping a channel's ramp, costs nothing. Paying with
  service tokens instead costs GameFormula 1176 `dataint0` (10) in total, and
  only when some channel is charged.

  **Unlocking an item** for the wardrobe costs GameFormula 1204 `dataint0` (75)
  copper per item level (decompiled `Item:GetCostumeUnlockInfo`, 0x14041c210; the
  client multiplies a level-like field of the item, here `powerLevel`, by it;
  which Item2 field it is isn't confirmed). An account can unlock GameFormula 1203
  `dataint0` (350) items plus its AdditionalCostumeUnlocks entitlement; the
  swap cooldown between wearing two costumes is 15 s (hard-coded in NexusForever;
  the client enforces the same with `GetCostumeCooldownTimeRemaining`).
  """

  alias BezgelorData.Store

  @swap_cooldown_ms 15_000
  @slot_factor_fallback 1.0
  # ItemSlot => GameFormula 1326 field
  @slot_factor_field %{1 => :datafloat0, 2 => :datafloat0, 3 => :datafloat02, 4 => :datafloat02, 5 => :datafloat01, 6 => :datafloat01}

  @doc "Milliseconds between wearing one costume and the next."
  def swap_cooldown_ms, do: @swap_cooldown_ms

  @doc """
  Credits one dye channel costs. `item_slot` is the ItemSlot of the dyed piece,
  `ramp_multiplier` its DyeColorRamp `costMultiplier`.
  """
  @spec channel_cost(pos_integer(), non_neg_integer(), 0..2, number()) :: non_neg_integer()
  def channel_cost(level, item_slot, channel, ramp_multiplier) do
    case slot_factor(item_slot) do
      nil ->
        0

      factor ->
        {base, exp_base, exp_offset, exp_divisor} = level_curve(channel)
        raw = base * factor * ramp_multiplier * :math.pow(exp_base, (level + exp_offset) / exp_divisor)
        max(1, ceil_float(raw))
    end
  end

  @doc "Service tokens a save with any charged dye costs; the credits version is `channel_cost/4` summed."
  @spec service_token_price() :: non_neg_integer()
  def service_token_price do
    case Store.get_game_formula(1176) do
      {:ok, %{dataint0: n}} -> n
      _ -> 10
    end
  end

  @doc "Credits to unlock an item of this power level for the wardrobe."
  @spec unlock_cost(non_neg_integer()) :: non_neg_integer()
  def unlock_cost(power_level) do
    per_level =
      case Store.get_game_formula(1204) do
        {:ok, %{dataint0: n}} -> n
        _ -> 75
      end

    power_level * per_level
  end

  @doc "How many items an account may unlock, given its AdditionalCostumeUnlocks count."
  @spec max_unlocks(non_neg_integer()) :: non_neg_integer()
  def max_unlocks(additional) do
    base =
      case Store.get_game_formula(1203) do
        {:ok, %{dataint0: n}} -> n
        # the client's default when the row is missing
        _ -> 1000
      end

    base + additional
  end

  @doc """
  Can an item go in a costume or be unlocked for the wardrobe? The client's
  `bCanUnlock`: ItemSlot 1-6 (chest, legs, head, shoulders, feet, hands) or
  20 (primary weapon).
  """
  @spec usable_item_slot?(non_neg_integer() | nil) :: boolean()
  def usable_item_slot?(slot), do: BezgelorProtocol.Appearance.costume_slot(slot) != nil

  @doc "The ramp indexes a costume piece's stored dye value holds."
  @spec ramp_indexes(non_neg_integer()) :: [non_neg_integer()]
  def ramp_indexes(dye_data), do: BezgelorProtocol.Appearance.unpack_dye_data(dye_data)

  # -- tables -------------------------------------------------------------------------

  defp slot_factor(item_slot) do
    case Map.fetch(@slot_factor_field, item_slot) do
      {:ok, field} ->
        case Store.get_game_formula(1326) do
          {:ok, formula} -> Map.get(formula, field, @slot_factor_fallback)
          :error -> @slot_factor_fallback
        end

      :error ->
        nil
    end
  end

  # {channel base cost, exponent base, level offset, divisor} from GameFormula 602.
  defp level_curve(channel) do
    base_field = Enum.at([:dataint0, :dataint01, :dataint02], channel)

    case Store.get_game_formula(602) do
      {:ok, f} ->
        {Map.get(f, base_field, 0), f.datafloat0, f.datafloat01, f.datafloat02}

      :error ->
        {Enum.at([384, 256, 128], channel), 5.0, -10.0, 10.0}
    end
  end

  defp ceil_float(x) do
    t = trunc(x)
    if x > t, do: t + 1, else: t
  end
end
