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
end
