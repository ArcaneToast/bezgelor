defmodule BezgelorWorld.Account.Tier do
  @moduledoc """
  An account's tier (NexusForever `Account.AccountTier`): 1 Signature when the
  account has the `account.signature` permission, otherwise 0 Basic. The
  character list sends it (ServerAccountTier) and the reward properties
  (`BezgelorWorld.Account.Rewards`) are chosen by it.
  """

  alias BezgelorDb.Authorization

  @doc "0 (Basic) or 1 (Signature)."
  @spec of(integer()) :: 0 | 1
  def of(account_id) do
    if Authorization.has_permission?(account_id, "account.signature"), do: 1, else: 0
  rescue
    _ -> 0
  end
end
