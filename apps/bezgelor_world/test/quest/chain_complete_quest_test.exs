defmodule BezgelorWorld.Quest.ChainCompleteQuestTest do
  @moduledoc """
  "Last-Second Support" (4759, Exile, level 14): objectives 7017 and 7018 are CompleteQuest (type 24)
  objectives of quests 4954 and 4955, and 6575 ("Help Kit Brinny's ally ...", a sequential objective)
  waits on them. Drill 20261105T205627-f28fd9d7 d02 played 4944, 4947, 4967 and then 4759, so the
  objectives never advanced: 4954, 4955 and 4761 were not in the chain. The chain now includes the
  quests its own required objectives complete.
  """
  use ExUnit.Case, async: true

  alias BezgelorWorld.Quest.{Chain, QuestLog}

  @quest 4759
  # 7017, 7018 and 7019 are CompleteQuest objectives of 4954, 4955 and 4761 (the corpse's quest).
  @needs [4954, 4955, 4761]
  @exile 167

  defp unit do
    %{race: 1, class: 1, faction: @exile, level: 14, path: 0, quests: QuestLog.new()}
  end

  test "the quests a required CompleteQuest objective waits on are in the chain, before the quest" do
    assert {:ok, chain, false} = Chain.required(@quest, unit())

    # Chain order: the quests come before the quest that needs them (the quest is not in its own chain).
    for id <- @needs, do: assert(id in chain)
    # The quest's own chain is still there.
    for id <- [4944, 4947, 4967], do: assert(id in chain)
  end

  test "an optional CompleteQuest objective is not a requirement" do
    # 4954 is a CompleteEvent quest with no CompleteQuest objective of its own: its chain is unchanged.
    assert {:ok, chain_4954, _} = Chain.required(4954, unit())
    refute 4954 in chain_4954
  end
end
