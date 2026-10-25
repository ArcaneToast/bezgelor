defmodule BezgelorWorld.Quest.ChainTest do
  @moduledoc """
  The chain `/c quest prep` completes (`BezgelorWorld.Quest.Chain`) where a quest accepts any one of
  several earlier quests, on real data: "5856" accepts 5855 or "Lighting the Way" (6780), and 5855 is
  for Mechari only (its Prerequisite entry 16 is Race Equal 12, not its `preq_race` column). The
  alternative taken is the first that suits the character; without one, the one that suits the most
  characters.
  """
  use ExUnit.Case, async: true

  alias BezgelorWorld.Quest.{Chain, QuestLog}

  @quest 5856
  @mechari_only 5855
  @open 6780
  @dominion 166

  defp unit(race, class \\ 1) do
    %{race: race, class: class, faction: @dominion, level: 1, path: 0, quests: QuestLog.new()}
  end

  test "a Cassian gets the alternative open to every race, never the Mechari one" do
    assert {:ok, chain, false} = Chain.required(@quest, unit(1))
    assert @open in chain
    refute @mechari_only in chain
  end

  test "a Mechari may take the Mechari alternative, listed first" do
    assert {:ok, chain, false} = Chain.required(@quest, unit(12))
    assert @mechari_only in chain
    refute @open in chain
  end

  test "without a character, the alternative that suits the most characters" do
    assert {:ok, chain, false} = Chain.required(@quest)
    assert @open in chain
    refute @mechari_only in chain
    assert Chain.required(@quest, nil) == Chain.required(@quest)
  end

  test "the choice carries through a longer chain (Skeech Incursion, 5960)" do
    assert {:ok, cassian, false} = Chain.required(5960, unit(1))
    assert [@open, @quest | _] = cassian

    assert {:ok, mechari, false} = Chain.required(5960, unit(12))
    assert [@mechari_only, @quest | _] = mechari
    assert tl(cassian) == tl(mechari)
  end

  test "an Exile quest whose alternatives split by race, in its fields and its OR entry (6298)" do
    # 6298 takes 7499 (Prerequisite 11250: Race Equal 16, Mordesh) or 8804 (11405: Race NotEqual
    # 16), in its preq_quest fields and again in its entry 18815 (QuestState 7499 or 8804 Completed).
    human = %{unit(1) | faction: 167}
    mordesh = %{unit(16) | faction: 167}

    assert {:ok, chain, false} = Chain.required(6298, human)
    assert 8804 in chain
    refute 7499 in chain

    assert {:ok, chain, false} = Chain.required(6298, mordesh)
    assert 7499 in chain
    refute 8804 in chain

    assert {:ok, chain, false} = Chain.required(6298)
    assert 8804 in chain
    refute 7499 in chain
  end

  test "direct/2 reads the same choice" do
    {:ok, info} = BezgelorWorld.Quest.Info.get(@quest)
    assert Chain.direct(info, unit(1)) == [@open]
    assert Chain.direct(info, unit(12)) == [@mechari_only]
    assert Chain.direct(info) == [@open]
  end
end
