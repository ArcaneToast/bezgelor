defmodule BezgelorDb.GenericUnlocks do
  @moduledoc """
  Account generic unlocks (NexusForever `AccountGenericUnlockModel` /
  `GenericUnlockManager`): GenericUnlockEntry.tbl ids. All of the client's
  entries are dyes. Stored as rows, one per entry; unlocking twice is a no-op.
  """

  import Ecto.Query

  alias BezgelorDb.Repo
  alias BezgelorDb.Schema.AccountGenericUnlock

  @doc "The entry ids an account has unlocked, ascending."
  @spec list(integer()) :: [integer()]
  def list(account_id) do
    AccountGenericUnlock
    |> where([u], u.account_id == ^account_id)
    |> order_by([u], u.entry_id)
    |> select([u], u.entry_id)
    |> Repo.all()
  end

  @doc "Unlock entries. Returns the ids that were new (already unlocked ones are left out)."
  @spec unlock(integer(), [integer()]) :: [integer()]
  def unlock(account_id, entry_ids) do
    now = DateTime.utc_now() |> DateTime.truncate(:second)

    rows =
      entry_ids
      |> Enum.uniq()
      |> Enum.map(&%{account_id: account_id, entry_id: &1, inserted_at: now})

    {_count, inserted} =
      Repo.insert_all(AccountGenericUnlock, rows,
        on_conflict: :nothing,
        conflict_target: [:account_id, :entry_id],
        returning: [:entry_id]
      )

    inserted |> Enum.map(& &1.entry_id) |> Enum.sort()
  end

  @doc "Take an unlock away (admin)."
  @spec remove(integer(), integer()) :: non_neg_integer()
  def remove(account_id, entry_id) do
    {n, _} =
      AccountGenericUnlock
      |> where([u], u.account_id == ^account_id and u.entry_id == ^entry_id)
      |> Repo.delete_all()

    n
  end
end
