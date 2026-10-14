defmodule BezgelorDb.PlayerMemories do
  @moduledoc """
  What players remember of the original game (`BezgelorDb.Schema.PlayerMemory`, `/c remember`):
  stored by the game server, read by the triage task (`mix bezgelor.memories`) and the admin
  portal. A memory is a lead for the ground-truth workflow, never a fact.
  """

  import Ecto.Query

  alias BezgelorDb.Repo
  alias BezgelorDb.Schema.PlayerMemory

  @doc "Store a new memory (status `new`)."
  @spec create(map()) :: {:ok, PlayerMemory.t()} | {:error, Ecto.Changeset.t()}
  def create(attrs), do: %PlayerMemory{} |> PlayerMemory.changeset(attrs) |> Repo.insert()

  @spec get(integer()) :: PlayerMemory.t() | nil
  def get(id), do: Repo.get(PlayerMemory, id)

  @doc "An account's own memories, newest first."
  @spec list_for_account(integer(), pos_integer()) :: [PlayerMemory.t()]
  def list_for_account(account_id, limit \\ 20) do
    PlayerMemory
    |> where([m], m.account_id == ^account_id)
    |> order_by(desc: :inserted_at, desc: :id)
    |> limit(^limit)
    |> Repo.all()
  end

  @doc """
  Memories for staff, newest first. Filters: `:status`, `:zone_id`, `:quest_id`,
  `:target_creature_id`, `:character_id`, `:before` (an id: keyset paging), `:limit` (default 50).
  """
  @spec list(keyword()) :: [PlayerMemory.t()]
  def list(filters \\ []) do
    PlayerMemory
    |> filter(filters)
    |> order_by(desc: :id)
    |> limit(^Keyword.get(filters, :limit, 50))
    |> Repo.all()
  end

  defp filter(query, filters) do
    Enum.reduce(filters, query, fn
      {:status, v}, q when v not in [nil, ""] -> where(q, [m], m.status == ^v)
      {:zone_id, v}, q when is_integer(v) -> where(q, [m], m.zone_id == ^v)
      {:quest_id, v}, q when is_integer(v) -> where(q, [m], m.quest_id == ^v)
      {:target_creature_id, v}, q when is_integer(v) -> where(q, [m], m.target_creature_id == ^v)
      {:character_id, v}, q when is_integer(v) -> where(q, [m], m.character_id == ^v)
      {:before, v}, q when is_integer(v) -> where(q, [m], m.id < ^v)
      _, q -> q
    end)
  end

  @doc "Memories nobody has reviewed, oldest first (the triage queue)."
  @spec unreviewed(pos_integer()) :: [PlayerMemory.t()]
  def unreviewed(limit \\ 500) do
    PlayerMemory |> where([m], m.status == "new") |> order_by(asc: :id) |> limit(^limit) |> Repo.all()
  end

  @doc "How many memories an account recorded since `since` (the rate limit)."
  @spec count_since(integer(), DateTime.t()) :: non_neg_integer()
  def count_since(account_id, %DateTime{} = since) do
    Repo.aggregate(from(m in PlayerMemory, where: m.account_id == ^account_id and m.inserted_at >= ^since), :count)
  end

  @doc "When an account last recorded a memory, or nil."
  @spec last_recorded_at(integer()) :: DateTime.t() | nil
  def last_recorded_at(account_id) do
    Repo.one(from(m in PlayerMemory, where: m.account_id == ^account_id, select: max(m.inserted_at)))
  end

  @doc "Record staff's review: `attrs` `status`, `review_note`, `reviewed_by`."
  @spec review(PlayerMemory.t(), map()) :: {:ok, PlayerMemory.t()} | {:error, Ecto.Changeset.t()}
  def review(%PlayerMemory{} = memory, attrs) do
    attrs = Map.put_new(attrs, :reviewed_at, DateTime.utc_now())
    memory |> PlayerMemory.review_changeset(attrs) |> Repo.update()
  end

  @doc "Memory counts per status."
  @spec status_counts() :: %{String.t() => non_neg_integer()}
  def status_counts do
    from(m in PlayerMemory, group_by: m.status, select: {m.status, count(m.id)}) |> Repo.all() |> Map.new()
  end
end
