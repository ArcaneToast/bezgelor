defmodule BezgelorDb.PlayerMemoriesTest do
  @moduledoc "The player memory context: storing, the 500 character limit, staff filters, counts for the rate limit, review."
  use BezgelorDb.DataCase

  alias BezgelorDb.PlayerMemories

  defp memory(account_id, overrides \\ %{}) do
    {:ok, m} =
      PlayerMemories.create(
        Map.merge(
          %{account_id: account_id, character_id: 1, character_name: "Tester", text: "the boss cast every 30 seconds", zone_id: 648, context: %{"a" => 1}},
          overrides
        )
      )

    m
  end

  test "stores a memory as new, with its context" do
    {account, _} = account_with_character()
    m = memory(account.id, %{target_creature_id: 17160, target_name: "Blade-Wind the Invoker", quest_id: 3480})
    assert m.status == "new"
    assert PlayerMemories.get(m.id).context == %{"a" => 1}
    assert PlayerMemories.get(m.id).target_creature_id == 17160
  end

  test "the text is required and at most 500 characters" do
    {account, _} = account_with_character()
    assert {:error, cs} = PlayerMemories.create(%{account_id: account.id, text: ""})
    assert %{text: _} = errors_on(cs)
    assert {:error, cs} = PlayerMemories.create(%{account_id: account.id, text: String.duplicate("x", 501)})
    assert %{text: _} = errors_on(cs)
    assert {:ok, _} = PlayerMemories.create(%{account_id: account.id, text: String.duplicate("x", 500)})
  end

  test "an account sees its own memories, newest first, and nobody else's" do
    {a, _} = account_with_character()
    {b, _} = account_with_character()
    first = memory(a.id)
    second = memory(a.id, %{text: "another"})
    memory(b.id)
    assert Enum.map(PlayerMemories.list_for_account(a.id), & &1.id) == [second.id, first.id]
  end

  test "staff filter by status, zone, quest and creature; the triage queue is the unreviewed ones" do
    {a, _} = account_with_character()
    one = memory(a.id, %{zone_id: 1, quest_id: 5, target_creature_id: 9})
    two = memory(a.id, %{zone_id: 2})
    {:ok, _} = PlayerMemories.review(two, %{status: "reviewed", review_note: "checked", reviewed_by: 1})

    assert Enum.map(PlayerMemories.unreviewed(), & &1.id) == [one.id]
    assert Enum.map(PlayerMemories.list(status: "reviewed"), & &1.id) == [two.id]
    assert Enum.map(PlayerMemories.list(zone_id: 1), & &1.id) == [one.id]
    assert Enum.map(PlayerMemories.list(quest_id: 5), & &1.id) == [one.id]
    assert Enum.map(PlayerMemories.list(target_creature_id: 9), & &1.id) == [one.id]
    assert PlayerMemories.status_counts() == %{"new" => 1, "reviewed" => 1}
  end

  test "counts and the last time, for the rate limit" do
    {a, _} = account_with_character()
    assert PlayerMemories.last_recorded_at(a.id) == nil
    memory(a.id)
    memory(a.id)
    assert PlayerMemories.count_since(a.id, DateTime.add(DateTime.utc_now(), -3600, :second)) == 2
    assert PlayerMemories.count_since(a.id, DateTime.add(DateTime.utc_now(), 60, :second)) == 0
    assert %DateTime{} = PlayerMemories.last_recorded_at(a.id)
  end

  test "a review records the status, the note and the reviewer" do
    {a, _} = account_with_character()
    m = memory(a.id)
    assert {:ok, m} = PlayerMemories.review(m, %{status: "used", review_note: "matches the guide", reviewed_by: 7})
    assert m.status == "used" and m.reviewed_by == 7 and m.reviewed_at
    assert {:error, _} = PlayerMemories.review(m, %{status: "bogus"})
  end
end
