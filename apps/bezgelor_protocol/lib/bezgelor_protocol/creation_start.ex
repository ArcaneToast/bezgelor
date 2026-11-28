defmodule BezgelorProtocol.CreationStart do
  @moduledoc """
  The start types of character creation (CharacterCreation.tbl
  `characterCreationStartEnum`): which rows may be used, their cost, the level
  they start at. The location is `BezgelorCore.Zone.starting_location/3`.

  * **Enabled rows only.** The final client's table disables every Arkship (0)
    row and enables Novice (4), Veteran (3), Level 50 (5) and a few Demo rows;
    the client lists only enabled ones, so a disabled row is refused
    (CreateFailed). NexusForever does not check.
  * **Cost.** A row's `accountCurrencyTypeIdCost` / `accountCurrencyAmountCost`
    is taken from the account when the character is created: every Level 50
    row costs 1 Character Boost Token (AccountCurrencyType 13). Without it the
    client gets CreateFailed_InsufficientFunds (NexusForever checks the same
    token, `PromotionToken`). The token is reserved before the character is
    written and given back if writing fails.
  * **Level.** The row's `xp` is the character's experience; its level is the
    highest XpPerLevel row it reaches (Veteran rows carry 1710 xp, level 3;
    Level 50 rows 26,360,090, level 50). NexusForever takes the first level
    whose minimum is at least the xp, which is the same for these rows.
  """

  alias BezgelorData.Store
  alias BezgelorDb.AccountCurrencies

  require Logger

  @names %{0 => "arkship", 1 => "demo01", 2 => "demo02", 3 => "veteran", 4 => "novice", 5 => "level50", 99 => "costume"}

  @doc "A start type's name for logs (`novice`, `veteran`, `level50`, ...)."
  def name(start), do: Map.get(@names, start, "start#{start}")

  @doc """
  Check the row may be used and take its cost: `:ok`, or `{:error, reason}`
  with a ServerCharacterCreate failure (`:create_failed`, `:insufficient_funds`).
  """
  @spec reserve(map(), integer()) :: :ok | {:error, atom()}
  def reserve(entry, account_id) do
    cond do
      field(entry, :enabled) == false ->
        {:error, :create_failed}

      cost(entry) == nil ->
        :ok

      true ->
        {currency, amount} = cost(entry)

        case AccountCurrencies.subtract(account_id, currency, amount, "character_create", []) do
          {:ok, _balance} ->
            Logger.info("[CharacterCreate] Account #{account_id}: #{amount} of account currency #{currency} taken")
            :ok

          {:error, :insufficient_funds} ->
            {:error, :insufficient_funds}

          {:error, reason} ->
            Logger.warning("[CharacterCreate] Account #{account_id}: cost not taken (#{inspect(reason)})")
            {:error, :insufficient_funds}
        end
    end
  end

  @doc "Give the row's cost back (the character could not be written)."
  @spec refund(map(), integer()) :: :ok
  def refund(entry, account_id) do
    case cost(entry) do
      nil ->
        :ok

      {currency, amount} ->
        _ = AccountCurrencies.add(account_id, currency, amount, "character_create_refund", [])
        :ok
    end
  end

  @doc """
  The CharacterCreation rows the client may offer: every enabled row (the
  Arkship rows are disabled in the table). Sent in ServerCharacterList's
  `EnabledCharacterCreationIds`, the set the client's
  `IsCharacterCreationStartAllowed` (0x1400266f0) checks before it enables a
  start type's button (NexusForever sends an empty list).
  """
  @spec enabled_ids() :: [non_neg_integer()]
  def enabled_ids do
    case :persistent_term.get({__MODULE__, :enabled_ids}, nil) do
      nil ->
        ids =
          for row <- Store.get_all_character_creations(), field(row, :enabled) == true, id = field(row, :ID) || field(row, :id), is_integer(id),
              do: id

        ids = Enum.sort(ids)
        if ids != [], do: :persistent_term.put({__MODULE__, :enabled_ids}, ids)
        ids

      ids ->
        ids
    end
  end

  @doc """
  What the creation screen offers for one start type (Novice, 4, by default), worked out
  as the client does (WildStar64.exe 0x140021d40, the set `bEnabled` reads): a row is
  offered when it is enabled (in the table or in `enabled_ids`) and its
  `entitlementIdRequired` is 0 or held with a count above 0 (`bHasEntitlement`,
  0x140025070). Returns the class ids with at least one offered row and the
  `{race, class, entitlement}` combinations held back by a missing entitlement.
  """
  @spec offered([non_neg_integer()], %{non_neg_integer() => non_neg_integer()}, non_neg_integer()) ::
          %{classes: [non_neg_integer()], blocked: [{non_neg_integer(), non_neg_integer(), non_neg_integer()}]}
  def offered(enabled_ids, entitlements, start \\ 4) do
    enabled = MapSet.new(enabled_ids)

    rows =
      for row <- Store.get_all_character_creations(),
          field(row, :characterCreationStartEnum) == start,
          MapSet.member?(enabled, field(row, :ID) || field(row, :id)),
          do: {field(row, :raceId), field(row, :classId), field(row, :entitlementIdRequired) || 0}

    {held, blocked} = Enum.split_with(rows, fn {_, _, ent} -> ent == 0 or Map.get(entitlements, ent, 0) > 0 end)

    %{
      classes: held |> Enum.map(&elem(&1, 1)) |> Enum.uniq() |> Enum.sort(),
      blocked: blocked |> Enum.uniq() |> Enum.sort()
    }
  end

  @doc "The row's account currency cost `{currency_id, amount}`, or nil."
  @spec cost(map()) :: {pos_integer(), pos_integer()} | nil
  def cost(entry) do
    case {field(entry, :accountCurrencyTypeIdCost), field(entry, :accountCurrencyAmountCost)} do
      {c, n} when is_integer(c) and c > 0 and is_integer(n) and n > 0 -> {c, n}
      _ -> nil
    end
  end

  @doc "The row's starting experience."
  @spec experience(map()) :: non_neg_integer()
  def experience(entry), do: field(entry, :xp) || 0

  @doc "The level a character with `total_xp` experience has (XpPerLevel)."
  @spec level_for_xp(non_neg_integer()) :: pos_integer()
  def level_for_xp(total_xp) do
    Enum.reduce_while(2..50, 1, fn level, acc ->
      case Store.get_xp_per_level(level) do
        {:ok, %{minXpForLevel: min}} when total_xp >= min -> {:cont, level}
        _ -> {:halt, acc}
      end
    end)
  end

  defp field(entry, key) do
    case Map.fetch(entry, key) do
      {:ok, value} -> value
      :error -> Map.get(entry, Atom.to_string(key))
    end
  end
end
