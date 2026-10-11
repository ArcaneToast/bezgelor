defmodule BezgelorDb.Entitlements do
  @moduledoc """
  Entitlement counts (NexusForever `AccountEntitlementModel` and
  `CharacterEntitlementModel`). Which entitlement belongs to which scope
  (Entitlement.tbl `flags` bit 0: character) and the maximum counts are rules
  in `BezgelorWorld.Account.Entitlements`; this module stores the counts.
  Writes are upserts of the final count, so a retried write is harmless.
  """

  import Ecto.Query

  alias BezgelorDb.Repo
  alias BezgelorDb.Schema.{AccountEntitlement, CharacterEntitlement}

  @doc "An account's entitlements, `%{entitlement_id => amount}`."
  @spec list_account(integer()) :: %{integer() => non_neg_integer()}
  def list_account(account_id) do
    AccountEntitlement
    |> where([e], e.account_id == ^account_id)
    |> select([e], {e.entitlement_id, e.amount})
    |> Repo.all()
    |> Map.new()
  end

  @doc "A character's entitlements, `%{entitlement_id => amount}`."
  @spec list_character(integer()) :: %{integer() => non_neg_integer()}
  def list_character(character_id) do
    CharacterEntitlement
    |> where([e], e.character_id == ^character_id)
    |> select([e], {e.entitlement_id, e.amount})
    |> Repo.all()
    |> Map.new()
  end

  @doc "Store an account entitlement count."
  @spec set_account(integer(), integer(), non_neg_integer()) :: :ok
  def set_account(account_id, entitlement_id, amount) do
    now = now()

    Repo.insert_all(
      AccountEntitlement,
      [%{account_id: account_id, entitlement_id: entitlement_id, amount: amount, inserted_at: now, updated_at: now}],
      on_conflict: {:replace, [:amount, :updated_at]},
      conflict_target: [:account_id, :entitlement_id]
    )

    :ok
  end

  @doc "Store a character entitlement count."
  @spec set_character(integer(), integer(), non_neg_integer()) :: :ok
  def set_character(character_id, entitlement_id, amount) do
    now = now()

    Repo.insert_all(
      CharacterEntitlement,
      [%{character_id: character_id, entitlement_id: entitlement_id, amount: amount, inserted_at: now, updated_at: now}],
      on_conflict: {:replace, [:amount, :updated_at]},
      conflict_target: [:character_id, :entitlement_id]
    )

    :ok
  end

  @doc "Remove an account entitlement row altogether (admin)."
  @spec delete_account(integer(), integer()) :: non_neg_integer()
  def delete_account(account_id, entitlement_id) do
    {n, _} =
      AccountEntitlement
      |> where([e], e.account_id == ^account_id and e.entitlement_id == ^entitlement_id)
      |> Repo.delete_all()

    n
  end

  @doc "Remove a character entitlement row altogether (admin)."
  @spec delete_character(integer(), integer()) :: non_neg_integer()
  def delete_character(character_id, entitlement_id) do
    {n, _} =
      CharacterEntitlement
      |> where([e], e.character_id == ^character_id and e.entitlement_id == ^entitlement_id)
      |> Repo.delete_all()

    n
  end

  defp now, do: DateTime.utc_now() |> DateTime.truncate(:second)
end
