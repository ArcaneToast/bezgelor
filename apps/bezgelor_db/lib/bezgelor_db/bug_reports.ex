defmodule BezgelorDb.BugReports do
  @moduledoc """
  Player bug reports (`BezgelorDb.Schema.BugReport`): stored by the game server when a player
  files one, read by the portal, and picked up by the sync job that files a bead per report in
  the `br` tracker and mirrors the bead's status back (`BezgelorWorld.BugReport.Sync`).

  The game never depends on `br` at runtime: everything the game needs (rate limiting, a
  player's own list, the staff list, the retest queue, the known issues) is answered from this
  table and from `tracker_issues` (`BezgelorDb.Schema.TrackerIssue`), which the sync job fills.
  """

  import Ecto.Query

  alias BezgelorDb.Repo
  alias BezgelorDb.Schema.{BugReport, TrackerIssue}

  # Reports the player did not write: errors the Field Kit add-on caught in itself. They do not
  # count against the player's rate limit and are not in the player's own list or retest queue.
  @not_by_player ["field_kit_error"]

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
    |> where([r], r.account_id == ^account_id and r.source not in @not_by_player)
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
    Repo.aggregate(
      from(r in BugReport,
        where: r.account_id == ^account_id and r.inserted_at >= ^since and r.source not in @not_by_player
      ),
      :count
    )
  end

  @doc "When an account filed its earliest report at or after `since`, or nil."
  @spec first_since(integer(), DateTime.t()) :: DateTime.t() | nil
  def first_since(account_id, %DateTime{} = since) do
    Repo.one(
      from(r in BugReport,
        where: r.account_id == ^account_id and r.inserted_at >= ^since and r.source not in @not_by_player,
        select: min(r.inserted_at)
      )
    )
  end

  @doc "When an account last filed a report, or nil."
  @spec last_filed_at(integer()) :: DateTime.t() | nil
  def last_filed_at(account_id) do
    Repo.one(
      from(r in BugReport,
        where: r.account_id == ^account_id and r.source not in @not_by_player,
        select: max(r.inserted_at)
      )
    )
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

  # -- the retest queue -----------------------------------------------------------------------

  @doc """
  An account's reports with the status `fixed` filed on this realm (or before reports had one),
  newest first (the retest queue reads these, so a fix is checked on the server it was reported on).
  """
  @spec fixed_for_account(integer(), pos_integer()) :: [BugReport.t()]
  def fixed_for_account(account_id, limit \\ 20) do
    realm_id = BezgelorCore.Realm.id()

    BugReport
    |> where([r], r.account_id == ^account_id and r.status == "fixed" and r.source not in @not_by_player)
    |> where([r], is_nil(r.realm_id) or r.realm_id == ^realm_id)
    |> order_by(desc: :id)
    |> limit(^limit)
    |> Repo.all()
  end

  @doc """
  Record the player's check of a fix (`BugReport.verdict_changeset/2`): `"works"` or
  `"still_broken"` with their note. The sync job takes it to the tracker.
  """
  @spec record_verdict(BugReport.t(), String.t(), String.t() | nil, DateTime.t()) ::
          {:ok, BugReport.t()} | {:error, Ecto.Changeset.t()}
  def record_verdict(%BugReport{} = report, verdict, note, now \\ DateTime.utc_now()) do
    report
    |> BugReport.verdict_changeset(%{player_verdict: verdict, player_note: note, verdict_at: now})
    |> Repo.update()
  end

  @doc "Reports whose player verdict has not been taken to the tracker yet, oldest first."
  @spec pending_verdicts() :: [BugReport.t()]
  def pending_verdicts do
    BugReport
    |> where(
      [r],
      not is_nil(r.bead_id) and not is_nil(r.player_verdict) and is_nil(r.verdict_synced_at)
    )
    |> order_by(asc: :id)
    |> Repo.all()
  end

  # -- known issues and retest beads (written by the sync job) --------------------------------

  @doc """
  Make `tracker_issues` hold exactly `rows` (maps for `TrackerIssue.changeset/2`, one per bead):
  rows are inserted or updated by `bead_id`, beads no longer listed are deleted. One transaction.
  Returns `{:ok, %{kept: n, deleted: n}}`.
  """
  @spec replace_tracker_issues([map()]) :: {:ok, map()} | {:error, term()}
  def replace_tracker_issues(rows) do
    Repo.transaction(fn ->
      existing = TrackerIssue |> Repo.all() |> Map.new(&{&1.bead_id, &1})

      for row <- rows do
        (existing[row.bead_id] || %TrackerIssue{})
        |> TrackerIssue.changeset(row)
        |> Repo.insert_or_update!()
      end

      keep = MapSet.new(rows, & &1.bead_id)
      gone = for {id, _} <- existing, not MapSet.member?(keep, id), do: id
      {deleted, _} = Repo.delete_all(from(t in TrackerIssue, where: t.bead_id in ^gone))
      %{kept: length(rows), deleted: deleted}
    end)
  end

  @doc "Open known issues (label `known-issue`) about any of `quest_ids`, oldest bead first."
  @spec known_issues([integer()]) :: [TrackerIssue.t()]
  def known_issues([]), do: []

  def known_issues(quest_ids) when is_list(quest_ids) do
    TrackerIssue
    |> where([t], t.known_issue and t.bead_status != "closed")
    |> where([t], fragment("? && ?::integer[]", t.quest_ids, ^quest_ids))
    |> order_by(asc: :id)
    |> Repo.all()
  end

  @doc "Beads marked for a retest (label `retest`), newest first."
  @spec retest_issues(pos_integer()) :: [TrackerIssue.t()]
  def retest_issues(limit \\ 30) do
    TrackerIssue |> where([t], t.retest) |> order_by(desc: :id) |> limit(^limit) |> Repo.all()
  end
end
