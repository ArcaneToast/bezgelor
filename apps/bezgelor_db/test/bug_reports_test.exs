defmodule BezgelorDb.BugReportsTest do
  @moduledoc "The bug report context: storing, the player's list, staff filters, the rate-limit counts, sync fields."
  use BezgelorDb.DataCase

  alias BezgelorDb.BugReports
  alias BezgelorDb.Schema.BugReport

  defp report(account_id, overrides \\ %{}) do
    {:ok, r} =
      BugReports.create(
        Map.merge(
          %{account_id: account_id, character_id: 1, character_name: "Tester", source: "chat", area: "quest", description: "it broke", context: %{"a" => 1}},
          overrides
        )
      )

    r
  end

  test "stores a report as received, with its context" do
    {account, _} = account_with_character()
    r = report(account.id, %{quest_id: 3480, issue: "didnt_count"})
    assert r.status == "received"
    assert r.bead_id == nil
    assert BugReports.get(r.id).context == %{"a" => 1}
  end

  test "validates source and the 500 character limit of the client window" do
    {account, _} = account_with_character()
    assert {:error, cs} = BugReports.create(%{account_id: account.id, source: "carrier pigeon", area: "quest"})
    assert %{source: _} = errors_on(cs)
    assert {:error, cs} = BugReports.create(%{account_id: account.id, source: "chat", area: "quest", description: String.duplicate("x", 501)})
    assert %{description: _} = errors_on(cs)
    assert {:ok, _} = BugReports.create(%{account_id: account.id, source: "chat", area: "quest", description: String.duplicate("x", 500)})
  end

  test "an account sees its own reports, newest first, and nobody else's" do
    {a, _} = account_with_character()
    {b, _} = account_with_character()
    first = report(a.id)
    second = report(a.id)
    _other = report(b.id)
    assert Enum.map(BugReports.list_for_account(a.id), & &1.id) == [second.id, first.id]
    assert length(BugReports.list_for_account(b.id)) == 1
  end

  test "staff filters by status, area, source and quest; pages by id" do
    {a, _} = account_with_character()
    r1 = report(a.id, %{area: "quest", quest_id: 5})
    r2 = report(a.id, %{area: "combat", source: "client_window"})
    {:ok, r2} = BugReports.update(r2, %{status: "fixed"})

    assert [r2.id] == Enum.map(BugReports.list(status: "fixed"), & &1.id)
    assert [r1.id] == Enum.map(BugReports.list(area: "quest"), & &1.id)
    assert [r2.id] == Enum.map(BugReports.list(source: "client_window"), & &1.id)
    assert [r1.id] == Enum.map(BugReports.list(quest_id: 5), & &1.id)
    assert [r1.id] == Enum.map(BugReports.list(before: r2.id), & &1.id)
    assert BugReports.count_by_quest(5) == 1
    assert %{"fixed" => 1, "received" => 1} = BugReports.status_counts()
  end

  test "counts reports since a time, and finds the last one (the rate limit)" do
    {a, _} = account_with_character()
    assert BugReports.last_filed_at(a.id) == nil
    report(a.id)
    report(a.id)
    assert BugReports.count_since(a.id, DateTime.add(DateTime.utc_now(), -3600, :second)) == 2
    assert BugReports.count_since(a.id, DateTime.add(DateTime.utc_now(), 60, :second)) == 0
    assert %DateTime{} = BugReports.last_filed_at(a.id)
  end

  test "unfiled and with_bead split the reports; a bead id is unique" do
    {a, _} = account_with_character()
    r1 = report(a.id)
    r2 = report(a.id)
    assert Enum.map(BugReports.unfiled(), & &1.id) |> Enum.sort() == Enum.sort([r1.id, r2.id])

    {:ok, r1} = BugReports.update(r1, %{bead_id: "bz-abc", status: "filed"})
    assert [r1.id] == Enum.map(BugReports.with_bead(), & &1.id)
    assert BugReports.get_by_bead("bz-abc").id == r1.id
    assert r2.id in Enum.map(BugReports.unfiled(), & &1.id)

    assert {:error, cs} = BugReports.update(r2, %{bead_id: "bz-abc"})
    assert %{bead_id: _} = errors_on(cs)
  end

  test "only known statuses are accepted" do
    {a, _} = account_with_character()
    r = report(a.id)
    assert {:error, _} = BugReports.update(r, %{status: "vanished"})
    for s <- BugReport.statuses(), do: assert({:ok, _} = BugReports.update(r, %{status: s}))
  end

  test "status_text is plain language for every status" do
    for s <- BugReport.statuses(), do: assert(BugReport.status_text(s) =~ ~r/^[a-z]/)
  end

  describe "the retest queue" do
    test "a verdict is recorded with its time; a new one waits for the sync again" do
      {a, _} = account_with_character()
      r = report(a.id, %{quest_id: 7})

      {:ok, r} =
        BugReports.update(r, %{bead_id: "bz-1", status: "fixed", fixed_at: DateTime.utc_now()})

      assert BugReports.fixed_for_account(a.id) |> Enum.map(& &1.id) == [r.id]

      {:ok, r} = BugReports.record_verdict(r, "works", nil)
      assert r.player_verdict == "works" and r.verdict_at != nil
      assert Enum.map(BugReports.pending_verdicts(), & &1.id) == [r.id]

      {:ok, r} = BugReports.update(r, %{verdict_synced_at: DateTime.utc_now()})
      assert BugReports.pending_verdicts() == []

      {:ok, r} = BugReports.record_verdict(r, "still_broken", "the yeti still does not count")
      assert r.verdict_synced_at == nil
      assert [%{player_note: "the yeti still does not count"}] = BugReports.pending_verdicts()
    end

    test "only works and still_broken are verdicts, and the note has a limit" do
      {a, _} = account_with_character()
      r = report(a.id)
      assert {:error, cs} = BugReports.record_verdict(r, "meh", nil)
      assert %{player_verdict: _} = errors_on(cs)
      long = String.duplicate("x", BugReport.max_note() + 1)
      assert {:error, cs} = BugReports.record_verdict(r, "still_broken", long)
      assert %{player_note: _} = errors_on(cs)
    end

    test "a report without a bead has no verdict to sync" do
      {a, _} = account_with_character()
      {:ok, _} = a.id |> report() |> BugReports.record_verdict("works", nil)
      assert BugReports.pending_verdicts() == []
    end
  end

  describe "tracker issues" do
    defp issue(bead_id, attrs) do
      Map.merge(%{bead_id: bead_id, bead_status: "open", synced_at: DateTime.utc_now()}, attrs)
    end

    test "the sync's rows replace the table: kept, updated and deleted by bead" do
      assert {:ok, %{kept: 2, deleted: 0}} =
               BugReports.replace_tracker_issues([
                 issue("bz-a", %{
                   known_issue: true,
                   quest_ids: [3480],
                   summary: "The yetis may not count."
                 }),
                 issue("bz-b", %{retest: true, quest_ids: [5960]})
               ])

      assert {:ok, %{kept: 1, deleted: 1}} =
               BugReports.replace_tracker_issues([
                 issue("bz-a", %{known_issue: true, quest_ids: [3480], summary: "Fixed text."})
               ])

      assert [%{bead_id: "bz-a", summary: "Fixed text."}] = BugReports.known_issues([3480])
      assert BugReports.retest_issues() == []
    end

    test "known issues: open beads labelled known-issue about any of the quests" do
      {:ok, _} =
        BugReports.replace_tracker_issues([
          issue("bz-a", %{known_issue: true, quest_ids: [1, 2]}),
          issue("bz-b", %{known_issue: true, quest_ids: [2], bead_status: "closed"}),
          issue("bz-c", %{retest: true, quest_ids: [2]}),
          issue("bz-d", %{known_issue: true, quest_ids: [3]})
        ])

      assert BugReports.known_issues([2]) |> Enum.map(& &1.bead_id) == ["bz-a"]
      assert BugReports.known_issues([3, 9]) |> Enum.map(& &1.bead_id) == ["bz-d"]
      assert BugReports.known_issues([]) == []
      assert BugReports.retest_issues() |> Enum.map(& &1.bead_id) == ["bz-c"]
    end
  end
end
