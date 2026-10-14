defmodule BezgelorDb.BugReports do
  @moduledoc """
  Player bug reports (`BezgelorDb.Schema.BugReport`): stored by the game server when a player
  files one, read by the portal, and picked up by the sync job that files a bead per report in
  the `br` tracker and mirrors the bead's status back (`BezgelorWorld.BugReport.Sync`).

  The game never depends on `br` at runtime: everything the game needs (rate limiting, a
  player's own list, the staff list) is answered from this table.
  """

  import Ecto.Query

  alias BezgelorDb.Repo
  alias BezgelorDb.Schema.BugReport

  @doc "Store a new report (status `received`)."
  @spec create(map()) :: {:ok, BugReport.t()} | {:error, Ecto.Changeset.t()}
  def create(attrs), do: %BugReport{} |> BugReport.changeset(attrs) |> Repo.insert()

  @spec get(integer()) :: BugReport.t() | nil
  def get(id), do: Repo.get(BugReport, id)

  @spec get_by_bead(String.t()) :: BugReport.t() | nil
  def get_by_bead(bead_id), do: Repo.get_by(BugReport, bead_id: bead_id)

  @doc "An account's own reports, newest first."
  @spec list_for_account(integer(), pos_integer()) :: [BugReport.t()]
  def list_for_account(account_id, limit \\ 20) do
    BugReport
    |> where([r], r.account_id == ^account_id)
    |> order_by(desc: :inserted_at, desc: :id)
    |> limit(^limit)
    |> Repo.all()
  end

  @doc """
  Reports for staff, newest first. Filters: `:status`, `:area`, `:source`, `:quest_id`,
  `:character_id`, `:before` (a report id: keyset paging), `:limit` (default 50).
  """
  @spec list(keyword()) :: [BugReport.t()]
  def list(filters \\ []) do
    BugReport
    |> filter(filters)
    |> order_by(desc: :id)
    |> limit(^Keyword.get(filters, :limit, 50))
    |> Repo.all()
  end

  defp filter(query, filters) do
    Enum.reduce(filters, query, fn
      {:status, v}, q when v not in [nil, ""] -> where(q, [r], r.status == ^v)
      {:area, v}, q when v not in [nil, ""] -> where(q, [r], r.area == ^v)
      {:source, v}, q when v not in [nil, ""] -> where(q, [r], r.source == ^v)
      {:quest_id, v}, q when is_integer(v) -> where(q, [r], r.quest_id == ^v)
      {:character_id, v}, q when is_integer(v) -> where(q, [r], r.character_id == ^v)
      {:before, v}, q when is_integer(v) -> where(q, [r], r.id < ^v)
      _, q -> q
    end)
  end

  @doc "How many reports an account filed since `since` (the rate limit)."
  @spec count_since(integer(), DateTime.t()) :: non_neg_integer()
  def count_since(account_id, %DateTime{} = since) do
    Repo.aggregate(from(r in BugReport, where: r.account_id == ^account_id and r.inserted_at >= ^since), :count)
  end

  @doc "When an account filed its earliest report at or after `since`, or nil."
  @spec first_since(integer(), DateTime.t()) :: DateTime.t() | nil
  def first_since(account_id, %DateTime{} = since) do
    Repo.one(from(r in BugReport, where: r.account_id == ^account_id and r.inserted_at >= ^since, select: min(r.inserted_at)))
  end

  @doc "When an account last filed a report, or nil."
  @spec last_filed_at(integer()) :: DateTime.t() | nil
  def last_filed_at(account_id) do
    Repo.one(from(r in BugReport, where: r.account_id == ^account_id, select: max(r.inserted_at)))
  end

  @doc "Reports with no bead yet, oldest first."
  @spec unfiled(pos_integer()) :: [BugReport.t()]
  def unfiled(limit \\ 100) do
    BugReport |> where([r], is_nil(r.bead_id)) |> order_by(asc: :id) |> limit(^limit) |> Repo.all()
  end

  @doc "Reports that have a bead (their status is mirrored from it)."
  @spec with_bead() :: [BugReport.t()]
  def with_bead, do: BugReport |> where([r], not is_nil(r.bead_id)) |> order_by(asc: :id) |> Repo.all()

  @doc "Change the sync-owned fields of a report (`BugReport.update_changeset/2`)."
  @spec update(BugReport.t(), map()) :: {:ok, BugReport.t()} | {:error, Ecto.Changeset.t()}
  def update(%BugReport{} = report, attrs), do: report |> BugReport.update_changeset(attrs) |> Repo.update()

  @doc "Reports about one quest, to see how many players hit the same problem."
  @spec count_by_quest(integer()) :: non_neg_integer()
  def count_by_quest(quest_id), do: Repo.aggregate(from(r in BugReport, where: r.quest_id == ^quest_id), :count)

  @doc "Report counts per status."
  @spec status_counts() :: %{String.t() => non_neg_integer()}
  def status_counts do
    from(r in BugReport, group_by: r.status, select: {r.status, count(r.id)}) |> Repo.all() |> Map.new()
  end
end
