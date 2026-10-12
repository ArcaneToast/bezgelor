defmodule BezgelorWorld.Account.TwoStepReward do
  @moduledoc """
  The 2-Step Verification reward (GitHub #119).

  Retail gave accounts with 2-Step Verification the entitlement `TwoStepVerification`
  (Entitlement.tbl id 9, a character-scope entitlement of at most 1) and, through it,
  the buff spell 70391 ("2-Factor Auth Reward - XP, Prestige, Renown Bonus", +5% to the
  XP, Prestige and Renown gain) and the title 294. The entitlement row names both
  (`spell4IdPersistentBuff`, `characterTitleId`).

  On every world entry `sync/1` mirrors the account's 2FA state (`BezgelorDb.TwoFactor`)
  into the character:

    * **on**: the entitlement is set to 1 and the title is granted (restored if it was
      revoked);
    * **off**: the entitlement goes to 0, the title is revoked (and cleared if it was the
      active one).

  Both are idempotent, so a repeated world entry changes nothing. The buff is applied by
  the zone from the entitlement (`BezgelorWorld.Zone.EntitlementHooks`): while the count is
  above 0, the entitlement's persistent buff is on the player. Turning 2FA on or off in
  the portal while the character is playing takes effect at the next world entry.
  """

  alias BezgelorData.Store
  alias BezgelorDb.{Accounts, Titles, TwoFactor}
  alias BezgelorDb.Entitlements, as: Db
  alias BezgelorWorld.Progress.Titles, as: Rules

  require Logger

  # Entitlement.tbl: TwoStepVerification
  @entitlement 9

  @doc "The entitlement id."
  def entitlement, do: @entitlement

  @doc "Does this account have 2-Step Verification turned on?"
  @spec enabled?(integer()) :: boolean()
  def enabled?(account_id) do
    case Accounts.get_by_id(account_id) do
      %{} = account -> TwoFactor.enabled?(account)
      _ -> false
    end
  end

  @doc """
  Bring the character's entitlement and title in line with its account's 2FA state.
  Returns `:granted | :revoked | :unchanged`.
  """
  @spec sync(map()) :: :granted | :revoked | :unchanged
  def sync(%{id: character_id, account_id: account_id}) when is_integer(character_id) and is_integer(account_id) do
    sync(character_id, account_id, enabled?(account_id))
  end

  def sync(_character), do: :unchanged

  @doc false
  def sync(character_id, account_id, enabled?) do
    wanted = if enabled?, do: 1, else: 0
    current = Map.get(Db.list_character(character_id), @entitlement, 0)

    title_changed? = sync_title(character_id, enabled?)

    cond do
      current != wanted ->
        Db.set_character(character_id, @entitlement, wanted)
        result = if enabled?, do: :granted, else: :revoked
        log(result, character_id, account_id)
        result

      title_changed? ->
        :unchanged

      true ->
        :unchanged
    end
  end

  # The title the entitlement names; true when a row changed.
  defp sync_title(character_id, enabled?) do
    with {:ok, %{characterTitleId: title_id}} when title_id > 0 <- Store.get_entitlement(@entitlement) do
      state = Rules.new(Titles.list(character_id), Titles.active(character_id))

      if enabled? do
        case Rules.add(state, title_id) do
          {new, {change, _}} when change in [:added, :restored] -> save(character_id, new, title_id)
          _ -> false
        end
      else
        case Rules.revoke(state, title_id) do
          {new, changes} when is_list(changes) -> save(character_id, new, title_id)
          _ -> false
        end
      end
    else
      _ -> false
    end
  end

  defp save(character_id, state, title_id) do
    Titles.save_all(character_id, Rules.rows(state))
    if state.active != Titles.active(character_id), do: Titles.set_active(character_id, state.active)
    Logger.debug("[TwoStep] title #{title_id} synced", character_id: character_id)
    true
  end

  defp log(result, character_id, account_id) do
    Logger.info("[TwoStep] entitlement #{@entitlement} #{result} from the account's 2-Step Verification state",
      character_id: character_id,
      account_id: account_id
    )

    :telemetry.execute([:bezgelor, :account, :two_step_reward], %{count: 1}, %{result: result})

    Bezgelor.Events.emit(:reward_two_step, %{
      account_id: account_id,
      character_id: character_id,
      result: result,
      entitlement_id: @entitlement
    })
  end
end
