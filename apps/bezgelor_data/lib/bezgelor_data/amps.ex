defmodule BezgelorData.Amps do
  @moduledoc """
  AMPs (Eldan augmentations): which a class can take and the rules for a set
  of them. Pure functions over the client tables EldanAugmentation (910 rows)
  and EldanAugmentationCategory.

  ## The tables

  An AMP row has a `classId` (0: every class; one of the six class ids; 16:
  the client's unused "Tim test aug" rows), a `powerCost`, the AMP that must
  be active first (`eldanAugmentationIdRequired`), the passive spell it applies
  (`spell4IdAugment`; 129 AMPs have none, their effect is in the spells they
  gate), an unlock item (`item2IdUnlock`: non-zero rows are "inlaid" AMPs that
  must be unlocked first), its category (1 Utility, 2 Support, 3 Assault, 4
  Hybrid (Assault/Support), 5 PvP offense (Assault/Utility), 6 PvP defense
  (Support/Utility)) and a `categoryTier` of 0 to 2 (the wheel's rings; the
  client shows them as tiers 1 to 3).

  ## The rules (from the client's `AbilityAMPs` addon)

    * An AMP needs its required AMP active, its class, and its category tier
      unlocked.
    * A category's tier 2 unlocks once the power spent on its tier 1 AMPs
      reaches the category's `tier2CostAmount00` (3), tier 3 once the power on
      tiers 1 and 2 reaches `tier3CostAmount00` (11).
    * Total power is limited (`BezgelorData.Abilities.amp_power/2`).
    * Taking an AMP out takes its dependents with it, and must leave every
      remaining AMP's category tier unlocked (the addon's "AMP_ResetInvalid").
  """

  alias BezgelorData.{Abilities, Store}

  # Category ids with AMPs (0 is a stray row).
  @categories 1..6

  @typedoc "Why a set of AMPs is refused (see `BezgelorWorld.Ability.Result`)."
  @type error ::
          :invalid_id
          | :unknown_class
          | :invalid_category
          | :invalid_category_tier
          | :locked_inlaid
          | :invalid_series
          | :locked_category_tier
          | :not_enough_power

  @doc "An AMP row, by id."
  @spec get(non_neg_integer()) :: {:ok, map()} | :error
  def get(id), do: Store.get_eldan_augmentation(id)

  @doc "The AMPs a class can take (its own and the shared ones), by id; the unused test rows are left out."
  @spec catalog(non_neg_integer()) :: [map()]
  def catalog(class_id) do
    Enum.filter(Store.eldan_augmentations_for_class(class_id), &(&1.eldanAugmentationCategoryId in @categories))
  end

  @doc "The six AMP categories, by id."
  @spec categories() :: [map()]
  def categories, do: Store.eldan_categories()

  @doc "The power an AMP costs (0 for an unknown id)."
  @spec power(non_neg_integer()) :: non_neg_integer()
  def power(id) do
    case get(id) do
      {:ok, amp} -> amp.powerCost
      :error -> 0
    end
  end

  @doc "Power in use by a list of AMP ids."
  @spec power_used([non_neg_integer()]) :: non_neg_integer()
  def power_used(ids), do: ids |> Enum.map(&power/1) |> Enum.sum()

  @doc """
  Power spent in `category` on AMPs of category tier `tier` or lower (all
  tiers when `tier` is omitted).
  """
  @spec category_power([non_neg_integer()], pos_integer(), 0..2) :: non_neg_integer()
  def category_power(ids, category, up_to_tier \\ 2) do
    for id <- ids,
        {:ok, amp} <- [get(id)],
        amp.eldanAugmentationCategoryId == category and amp.categoryTier <= up_to_tier,
        reduce: 0,
        do: (acc -> acc + amp.powerCost)
  end

  @doc """
  The highest category tier unlocked (1 to 3, the client's
  `nHighestTierUnlocked`) given the set: tier 2 at the category's
  `tier2CostAmount00` of tier 1 power, tier 3 at `tier3CostAmount00` of tier
  1 and 2 power.
  """
  @spec highest_tier_unlocked([non_neg_integer()], pos_integer()) :: 1..3
  def highest_tier_unlocked(ids, category) do
    case Store.get_eldan_category(category) do
      {:ok, cat} ->
        tier1 = category_power(ids, category, 0)
        tier12 = category_power(ids, category, 1)

        cond do
          tier1 >= cat.tier2CostAmount00 and tier12 >= cat.tier3CostAmount00 -> 3
          tier1 >= cat.tier2CostAmount00 -> 2
          true -> 1
        end

      :error ->
        1
    end
  end

  @doc """
  Why `ids` can't be a character's AMPs, or `:ok`. `ctx` has `:class`,
  `:level`, `:bonus_power` and `:unlocked` (the inlaid AMPs the character has
  unlocked). Checked per AMP in the order given, then the power.
  """
  @spec validate([non_neg_integer()], map()) :: :ok | {:error, error(), non_neg_integer() | nil}
  def validate(ids, ctx) do
    set = MapSet.new(ids)

    result =
      Enum.find_value(ids, fn id ->
        case check(id, set, ids, ctx) do
          :ok -> nil
          {:error, reason} -> {:error, reason, id}
        end
      end)

    cond do
      result != nil -> result
      power_used(ids) > Abilities.amp_power(ctx.level, Map.get(ctx, :bonus_power, 0)) -> {:error, :not_enough_power, nil}
      true -> :ok
    end
  end

  defp check(id, set, ids, ctx) do
    with {:ok, amp} <- fetch(id),
         :ok <- class_check(amp, ctx.class),
         :ok <- category_check(amp),
         :ok <- inlaid_check(amp, Map.get(ctx, :unlocked, [])),
         :ok <- series_check(amp, set),
         :ok <- tier_check(amp, ids) do
      :ok
    end
  end

  defp fetch(id) do
    case get(id) do
      {:ok, amp} -> {:ok, amp}
      :error -> {:error, :invalid_id}
    end
  end

  defp class_check(%{classId: class}, class), do: :ok
  defp class_check(%{classId: 0}, _class), do: :ok
  defp class_check(_amp, _class), do: {:error, :unknown_class}

  defp category_check(%{eldanAugmentationCategoryId: category, categoryTier: tier}) do
    cond do
      category not in @categories -> {:error, :invalid_category}
      tier not in 0..2 -> {:error, :invalid_category_tier}
      true -> :ok
    end
  end

  defp inlaid_check(%{item2IdUnlock: 0}, _unlocked), do: :ok
  defp inlaid_check(%{id: id}, unlocked), do: if(id in unlocked, do: :ok, else: {:error, :locked_inlaid})

  defp series_check(%{eldanAugmentationIdRequired: 0}, _set), do: :ok

  defp series_check(%{eldanAugmentationIdRequired: required}, set),
    do: if(MapSet.member?(set, required), do: :ok, else: {:error, :invalid_series})

  # Tier 1 AMPs are always open; tier 2 needs the lower tier's power, tier 3 the lower two's.
  defp tier_check(%{categoryTier: 0}, _ids), do: :ok

  defp tier_check(%{categoryTier: tier, eldanAugmentationCategoryId: category}, ids) do
    if highest_tier_unlocked(ids, category) >= tier + 1, do: :ok, else: {:error, :locked_category_tier}
  end

  @doc """
  The AMPs that depend on `id` (it is, or leads to, their required AMP),
  among `ids`, not including `id`.
  """
  @spec dependents([non_neg_integer()], non_neg_integer()) :: [non_neg_integer()]
  def dependents(ids, id) do
    direct =
      for other <- ids, {:ok, amp} <- [get(other)], amp.eldanAugmentationIdRequired == id, do: other

    direct ++ Enum.flat_map(direct, &dependents(ids, &1))
  end

  @doc """
  The AMPs a respec of `ids` takes out, as `{:ok, removed, remaining}`, or
  `{:error, :locked_category_tier}` when the rest would no longer hold (the
  client refuses those resets itself).

    * `:full` - all of them
    * `{:section, category}` - the ones in a category
    * `{:single, id}` - one, with its dependents
  """
  @spec respec([non_neg_integer()], :full | {:section, pos_integer()} | {:single, non_neg_integer()}, map()) ::
          {:ok, [non_neg_integer()], [non_neg_integer()]} | {:error, atom()}
  def respec(ids, what, ctx) do
    removed =
      case what do
        :full -> ids
        {:section, category} -> Enum.filter(ids, &(category_of(&1) == category))
        {:single, id} -> if id in ids, do: Enum.uniq([id | dependents(ids, id)]), else: []
      end

    remaining = ids -- removed

    case validate(remaining, ctx) do
      :ok -> {:ok, removed, remaining}
      {:error, :not_enough_power, _} -> {:ok, removed, remaining}
      {:error, _reason, _id} -> {:error, :locked_category_tier}
    end
  end

  defp category_of(id) do
    case get(id) do
      {:ok, amp} -> amp.eldanAugmentationCategoryId
      :error -> nil
    end
  end
end
