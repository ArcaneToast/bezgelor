defmodule BezgelorWorld.Sweep.CollectSourcesTest do
  @moduledoc """
  Every collect objective (CollectItem 4, VirtualCollect 32) of the levelling scope's quests (levels 1-15,
  `BezgelorWorld.Sweep.Scope`) has a source the server hands the item out from
  (`BezgelorWorld.Sweep.Audit.collect_sources/2`), or is on the audit's explicit gap list
  (`Audit.collect_gaps/0`, with the reason). The static coverage audit used to pass a CollectItem objective
  whose TargetGroup spawned without asking whether anything gave its item (bez-i6m5).

  "By Leaps and Bounds" (3777) needs eight Pure Loftite Fragments (6998): passing through a Loftite Crystal
  (13120, TargetGroup 7534) gives one, and the creatures the archived Jabbithole pages saw dropping it
  (Shoveljaw Boulderback 2409, Shoveljaw Crusher 61554) give one per kill (`designed_collect_drops.json`,
  docs/design/designed-values.md, "Collect item drops"; bez-0pdf).

  Offline: the client tables and the spawn data, no server and no database.
  """
  use ExUnit.Case, async: false

  alias BezgelorData.Store
  alias BezgelorWorld.Quest.{QuestLog, Relations}
  alias BezgelorWorld.Sweep.{Audit, Scope}
  alias BezgelorWorld.Zone.PlayerQuests

  @moduletag timeout: 300_000

  @quest 3777
  @objective 4859
  @fragment 6998
  @crystal 13_120
  @boulderback 2409
  @crusher 61_554

  setup_all do
    Relations.warm()
    :ok
  end

  defp no_source(audit) do
    for q <- audit.quests,
        o <- q.objectives,
        Enum.any?(o.reasons, &(&1.code == "collect_no_source")),
        do: {q.id, o.id}
  end

  describe "the levelling scope" do
    setup do
      %{audit: Audit.run()}
    end

    test "every collect objective has a source, or is on the gap list with its reason", %{
      audit: audit
    } do
      gaps = Audit.collect_gaps()
      missing = no_source(audit)
      unlisted = for {q, o} <- missing, not Map.has_key?(gaps, o), do: "quest #{q} objective #{o}"

      assert unlisted == [],
             "collect objectives with no source that are not on Audit.collect_gaps/0: #{Enum.join(unlisted, ", ")}"

      # A gap that gained a source leaves the list.
      found = MapSet.new(missing, &elem(&1, 1))
      stale = for {o, _why} <- gaps, not MapSet.member?(found, o), do: o

      assert stale == [],
             "objectives on Audit.collect_gaps/0 that have a source now: #{inspect(stale)}"
    end

    test "the collect objectives are audited for a source", %{audit: audit} do
      collect = for q <- audit.quests, o <- q.objectives, o.type in [4, 32], do: o
      assert length(collect) > 100

      # The route-less rows (data 0, no rule) are reported by no_rule; every other one has its sources listed.
      assert Enum.all?(
               collect,
               &(&1.sources != nil or Enum.any?(&1.reasons, fn r -> r.code == "no_rule" end))
             )
    end
  end

  describe "By Leaps and Bounds (3777)" do
    test "its fragments come from the crystals and from the archived droppers" do
      q = Enum.find(Scope.quests(), &(&1.id == @quest))
      o = Enum.find(q.info.objectives, &(&1.id == @objective))

      sources = Audit.collect_sources(o, q)
      assert @crystal in Keyword.fetch!(sources, :target_group)
      assert Enum.sort(Keyword.fetch!(sources, :designed_drop)) == [@boulderback, @crusher]
    end

    test "the designed table names the droppers" do
      assert Store.collect_drops(@boulderback) == [
               %{quest_id: @quest, objective_id: @objective, item_id: @fragment}
             ]

      assert [
               %{
                 objective_id: @objective,
                 item_id: @fragment,
                 creature_ids: [@boulderback, @crusher]
               }
             ] =
               Store.collect_drops_of_quest(@quest)

      assert Store.collect_drops(@crystal) == []
    end

    defp info(progress, state \\ QuestLog.state(:accepted)) do
      quest = %{id: @quest, state: state, flags: 0, objectives: progress, reset: nil}
      %{character: %{id: nil, level: 6}, quests: QuestLog.new([quest])}
    end

    test "a Boulderback's kill drops a fragment while the objective is short" do
      # A Boulderback is of a tougher rank (XpMultiplier 2): two at a time, as any quest item source of its rank.
      assert PlayerQuests.quest_drops(info([1, 1, 0]), @boulderback) == [{@fragment, 2}]
      # Never more than the objective still needs.
      assert PlayerQuests.quest_drops(info([1, 1, 7]), @boulderback) == [{@fragment, 1}]
      assert [{@fragment, n}] = PlayerQuests.quest_drops(info([1, 1, 0]), @crusher)
      assert n >= 1
      # The crystal still gives its own.
      assert PlayerQuests.quest_drops(info([1, 1, 0]), @crystal) == [{@fragment, 1}]
    end

    test "nothing drops once the objective has its eight, or without the quest" do
      assert PlayerQuests.quest_drops(info([1, 1, 8]), @boulderback) == []

      assert PlayerQuests.quest_drops(info([1, 1, 0], QuestLog.state(:achieved)), @boulderback) ==
               []

      assert PlayerQuests.quest_drops(
               %{character: %{id: nil, level: 6}, quests: QuestLog.new([])},
               @boulderback
             ) == []
    end
  end
end
