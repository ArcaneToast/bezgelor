defmodule BezgelorWorld.Lore.ArchiveTest do
  @moduledoc """
  The Galactic Archive: entries unlocked by quests, path missions and
  achievements, the flag words the client reads, and the title rewards.
  """
  use ExUnit.Case, async: true

  import Bitwise

  alias BezgelorProtocol.Packets.World.Lore.ArchiveUpdate
  alias BezgelorWorld.Lore.Archive

  @article_bit 1 <<< 31

  describe "unlocking by rule" do
    test "a quest opens the entry it names (rule 2): entry 8, bit 0 of article 3" do
      # (the same quest opens entries of two more articles)
      {state, changes} = Archive.on_event(%{}, :quest, 3780)
      change = Enum.find(changes, &(&1.article_id == 3))

      assert change.new_entries == [8]
      assert change.unlocked == (1 ||| @article_bit)
      assert Archive.entry_unlocked?(state, 8)
      refute Archive.entry_unlocked?(state, 9)
    end

    test "any of an entry's quests opens it; the second one adds nothing for it" do
      {state, _} = Archive.on_event(%{}, :quest, 3780)
      {state, changes} = Archive.on_event(state, :quest, 9710)
      assert Archive.entry_unlocked?(state, 8)
      refute Enum.any?(changes, &(8 in &1.new_entries))
    end

    test "a quest that opens nothing" do
      assert {%{}, []} = Archive.on_event(%{}, :quest, 1)
    end

    test "an achievement opens an entry (rule 0) and a path mission one (rule 1)" do
      # entry 3 by achievement 1049 (article 2, bit 0); entry 53 by path mission 71
      {state, [change]} = Archive.on_event(%{}, :achievement, 1049)
      assert change.new_entries == [3]
      assert change.article_id == 2

      {_state, [change]} = Archive.on_event(state, :path_mission, 71)
      assert change.new_entries == [53]
    end

    test "an event can open entries in several articles, in article order" do
      {_state, changes} = Archive.unlock(%{}, [8, 3, 4])
      assert Enum.map(changes, & &1.article_id) == [2, 3]
    end
  end

  describe "the flag words" do
    test "bit i is the article's entry i; bit 31 the article" do
      {state, _} = Archive.unlock(%{}, [4, 5])
      # article 2 lists 3, 4, 5: entries 4 and 5 are bits 1 and 2
      assert Archive.flags(state, 2) == %{unlocked: 0b110 ||| @article_bit, viewed: 0}
    end

    test "viewing marks everything unlocked as viewed" do
      {state, _} = Archive.unlock(%{}, [3, 4])
      assert {:ok, state, change} = Archive.view(state, 2)
      assert change.viewed == change.unlocked
      assert Archive.flags(state, 2).viewed == Archive.flags(state, 2).unlocked
      assert Archive.view(state, 2) == :unchanged
      assert Archive.view(state, 99) == {:error, :not_unlocked}
    end

    test "a new entry after viewing leaves the viewed flags behind" do
      {state, _} = Archive.unlock(%{}, [3])
      {:ok, state, _} = Archive.view(state, 2)
      {state, [change]} = Archive.unlock(state, [4])
      assert change.viewed == (1 ||| @article_bit)
      assert change.unlocked == (0b11 ||| @article_bit)
      assert Archive.flags(state, 2).viewed != Archive.flags(state, 2).unlocked
    end
  end

  describe "rewards" do
    test "an article's title comes with its last entry" do
      # article 2 (three entries) rewards title 47
      {state, [first]} = Archive.unlock(%{}, [3])
      refute first.article_complete?
      assert first.titles == []

      {state, [second]} = Archive.unlock(state, [4, 5])
      assert second.article_complete?
      assert 47 in second.titles
      assert Archive.entry_unlocked?(state, 5)
    end
  end

  describe "storage and packets" do
    test "rows round trip" do
      {state, _} = Archive.unlock(%{}, [3, 8])
      {:ok, state, _} = Archive.view(state, 3)
      assert Archive.new(Archive.rows(state)) == state
    end

    test "revoke forgets an article" do
      {state, _} = Archive.unlock(%{}, [3])
      assert {:ok, %{}} = Archive.revoke(state, 2)
      assert Archive.revoke(state, 2) == {:ok, %{}}
      assert Archive.revoke(%{}, 2) == {:error, :not_found}
    end

    test "update packets carry the flags" do
      {state, _} = Archive.unlock(%{}, [3])
      assert [%ArchiveUpdate{article_id: 2, unlocked_flags: flags, viewed_flags: 0}] = Archive.list_packets(state)
      assert flags == (1 ||| @article_bit)
    end

    test "totals" do
      {state, _} = Archive.unlock(%{}, [3, 4, 8])
      assert Archive.totals(state) == %{articles: 2, entries: 3}
      assert Enum.sort(Archive.unlocked_entries(state)) == [3, 4, 8]
    end
  end
end
