defmodule BezgelorDb.NoticesTest do
  @moduledoc "Login notices: validation, the active set by status and dates, versions, which windows an account saw."
  use BezgelorDb.DataCase

  alias BezgelorDb.Notices
  alias BezgelorDb.Repo
  alias BezgelorDb.Schema.Notice

  defp notice(attrs) do
    {:ok, n} = Notices.create(Map.merge(%{title: "Hello", body: "World", status: "published"}, attrs))
    n
  end

  defp clear, do: Repo.delete_all(Notice)

  test "the migrations seed the release notes draft, the /c bug reminder and the community reminder" do
    seeded = Notices.list()
    assert [%{kind: "release_notes", status: "draft", delivery: "window"} | _] = seeded
    assert Enum.any?(seeded, &(&1.kind == "reminder" and &1.title =~ "/c bug" and &1.status == "published"))
    assert Enum.any?(seeded, &(&1.kind == "community" and &1.title =~ "excellent" and &1.status == "published"))
    # The draft never reaches the game.
    refute Enum.any?(Notices.active(), &(&1.status == "draft"))
  end

  test "active: published, inside its dates, in position order" do
    clear()
    now = DateTime.utc_now()
    later = notice(%{title: "Second", position: 20})
    first = notice(%{title: "First", position: 10})
    _draft = notice(%{title: "Draft", status: "draft", position: 0})
    _future = notice(%{title: "Future", starts_at: DateTime.add(now, 3600)})
    _over = notice(%{title: "Over", starts_at: DateTime.add(now, -7200), ends_at: DateTime.add(now, -3600)})
    running = notice(%{title: "Running", position: 30, starts_at: DateTime.add(now, -60), ends_at: DateTime.add(now, 60)})

    assert Enum.map(Notices.active(now), & &1.id) == [first.id, later.id, running.id]
    assert Notice.active?(running, now)
    refute Notice.active?(running, DateTime.add(now, 120))
  end

  test "rejects markup characters, bad links, unknown values and an end before the start" do
    assert {:error, cs} = Notices.create(%{title: "Use <b>bold</b>", status: "published"})
    assert %{title: [_]} = errors_on(cs)
    assert {:error, cs} = Notices.create(%{title: "Fish & chips"})
    assert %{title: [_]} = errors_on(cs)
    assert {:error, cs} = Notices.create(%{title: "Link", link: "ftp://example.org"})
    assert %{link: [_]} = errors_on(cs)
    assert {:error, cs} = Notices.create(%{title: "Kind", kind: "spam", delivery: "popup"})
    assert %{kind: [_], delivery: [_]} = errors_on(cs)

    now = DateTime.utc_now()
    assert {:error, cs} = Notices.create(%{title: "Dates", starts_at: now, ends_at: DateTime.add(now, -1)})
    assert %{ends_at: [_]} = errors_on(cs)

    assert {:error, cs} = Notices.create(%{title: String.duplicate("x", Notice.max_title() + 1)})
    assert %{title: [_]} = errors_on(cs)
    assert {:ok, %{link: nil, body: ""}} = Notices.create(%{title: "  Plain  ", link: "  ", body: nil})
  end

  test "changing the text bumps the version; other edits keep it" do
    n = notice(%{title: "v1"})
    assert n.version == 1
    {:ok, n} = Notices.update(n, %{position: 5, status: "draft"})
    assert n.version == 1
    {:ok, n} = Notices.update(n, %{body: "new text"})
    assert n.version == 2
    {:ok, n} = Notices.update(n, %{link: "https://bezgelor.example/notes"})
    assert n.version == 3
  end

  test "seen versions and mark_seen (idempotent, follows the version)" do
    n = notice(%{delivery: "window"})
    other = notice(%{delivery: "window"})
    assert Notices.seen_versions(7, [n.id, other.id]) == %{}

    :ok = Notices.mark_seen(n, 7)
    :ok = Notices.mark_seen(n, 7)
    assert Notices.seen_versions(7, [n.id, other.id]) == %{n.id => 1}
    assert Notices.seen_versions(8, [n.id]) == %{}

    {:ok, n} = Notices.update(n, %{title: "edited"})
    :ok = Notices.mark_seen(n, 7)
    assert Notices.seen_versions(7, [n.id]) == %{n.id => 2}

    # Deleting a notice deletes its views.
    {:ok, _} = Notices.delete(n)
    assert Notices.seen_versions(7, [n.id]) == %{}
  end
end
