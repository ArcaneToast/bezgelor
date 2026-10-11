defmodule BezgelorDb.AccountItems do
  @moduledoc """
  The account inventory: items bought, gifted or granted to an account that a
  character takes (`ClientAccountItemTake`) into its bags, entitlement or
  currency, and the pending items waiting to be claimed into it
  (`ClientPendingAccountItemClaim`).

  Taking and claiming delete the row first (one atomic statement), so two
  concurrent requests can't both succeed; the caller grants what the row says
  and re-adds it if the grant fails.
  """

  import Ecto.Query

  alias BezgelorDb.Repo
  alias BezgelorDb.Schema.{AccountItem, AccountPendingItem}

  @doc "The account inventory, oldest first."
  @spec list(integer()) :: [AccountItem.t()]
  def list(account_id) do
    AccountItem
    |> where([i], i.account_id == ^account_id)
    |> order_by([i], i.id)
    |> Repo.all()
  end

  @doc "One account inventory row."
  @spec get(integer(), integer()) :: AccountItem.t() | nil
  def get(account_id, id), do: Repo.get_by(AccountItem, account_id: account_id, id: id)

  @doc "Add an item (AccountItem.tbl id) to the account inventory."
  @spec add(integer(), integer(), keyword()) :: {:ok, AccountItem.t()} | {:error, Ecto.Changeset.t()}
  def add(account_id, account_item_id, opts \\ []) do
    %AccountItem{}
    |> AccountItem.changeset(%{
      account_id: account_id,
      account_item_id: account_item_id,
      character_id: Keyword.get(opts, :character_id)
    })
    |> Repo.insert()
  end

  @doc "Remove a row and return it, or `nil` if it was already gone."
  @spec take(integer(), integer()) :: AccountItem.t() | nil
  def take(account_id, id) do
    {_n, rows} =
      AccountItem
      |> where([i], i.account_id == ^account_id and i.id == ^id)
      |> select([i], i)
      |> Repo.delete_all()

    List.first(rows)
  end

  @doc "The pending items of an account, oldest first."
  @spec pending(integer()) :: [AccountPendingItem.t()]
  def pending(account_id) do
    AccountPendingItem
    |> where([i], i.account_id == ^account_id)
    |> order_by([i], i.id)
    |> Repo.all()
  end

  @doc """
  Add a pending item. `transaction_id` defaults to a random UUID; items given
  the same `group_id` are claimed together.
  """
  @spec add_pending(integer(), integer(), keyword()) ::
          {:ok, AccountPendingItem.t()} | {:error, Ecto.Changeset.t()}
  def add_pending(account_id, account_item_id, opts \\ []) do
    %AccountPendingItem{}
    |> AccountPendingItem.changeset(%{
      account_id: account_id,
      account_item_id: account_item_id,
      transaction_id: Keyword.get_lazy(opts, :transaction_id, &Ecto.UUID.generate/0),
      group_id: Keyword.get(opts, :group_id, 0),
      giftable: Keyword.get(opts, :giftable, false)
    })
    |> Repo.insert()
  end

  @doc """
  Claim a pending item: it leaves the pending list and joins the account
  inventory, in one transaction. Returns the new inventory row.
  """
  @spec claim_pending(integer(), String.t(), keyword()) :: {:ok, AccountItem.t()} | {:error, :not_found}
  def claim_pending(account_id, transaction_id, opts \\ []) do
    Repo.transaction(fn ->
      {_n, rows} =
        AccountPendingItem
        |> where([i], i.account_id == ^account_id and i.transaction_id == ^transaction_id)
        |> select([i], i)
        |> Repo.delete_all()

      case rows do
        [%AccountPendingItem{account_item_id: account_item_id}] ->
          {:ok, item} = add(account_id, account_item_id, opts)
          item

        [] ->
          Repo.rollback(:not_found)
      end
    end)
  end

  @doc "Remove a pending item (admin); returns how many rows went."
  @spec delete_pending(integer(), String.t()) :: non_neg_integer()
  def delete_pending(account_id, transaction_id) do
    {n, _} =
      AccountPendingItem
      |> where([i], i.account_id == ^account_id and i.transaction_id == ^transaction_id)
      |> Repo.delete_all()

    n
  end
end
