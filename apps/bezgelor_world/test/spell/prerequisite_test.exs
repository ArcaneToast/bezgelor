defmodule BezgelorWorld.Spell.PrerequisiteTest do
  use ExUnit.Case, async: true

  alias BezgelorWorld.Spell.Prerequisite

  # Warrior auto-attack (Spell4 55543) proxy prerequisites, all AND, type 221:
  #   23082: 18309 (Relentless Strikes) and 39339 (Menacing Strike) not on the LAS
  #   23083: 18309 on the LAS
  #   23084: 18309 not on the LAS, 39339 on it
  @relentless 18309
  @menacing 39339

  test "no prerequisite is always met" do
    assert Prerequisite.met?(0, %{})
    assert Prerequisite.met?(nil, %{})
  end

  test "type 221 checks the Limited Action Set, with Equal/NotEqual and AND" do
    with_relentless = %{action_set: [@relentless, @menacing]}
    with_menacing = %{action_set: [@menacing]}
    neither = %{action_set: []}

    assert Prerequisite.met?(23083, with_relentless)
    refute Prerequisite.met?(23084, with_relentless)
    refute Prerequisite.met?(23082, with_relentless)

    refute Prerequisite.met?(23083, with_menacing)
    assert Prerequisite.met?(23084, with_menacing)
    refute Prerequisite.met?(23082, with_menacing)

    assert Prerequisite.met?(23082, neither)
  end

  test "type 221 is the action set, not known abilities" do
    refute Prerequisite.met?(23083, %{abilities: [@relentless], action_set: []})
  end

  # Comparison 3 is "greater than" in the client's evaluator (FUN_1404a2090:
  # `cmp r8d, r9d; seta`), not NexusForever's "greater than or equal".
  test "type 73 compares a vital: Rampage's 19411 is Kinetic Energy > 250 OR under 42908" do
    refute Prerequisite.met?(19411, %{vitals: %{}, auras: []})
    refute Prerequisite.met?(19411, %{vitals: %{6 => 250.0}, auras: []})
    assert Prerequisite.met?(19411, %{vitals: %{6 => 251.0}, auras: []})
    # The OR's other branch (type 15).
    assert Prerequisite.met?(19411, %{vitals: %{}, auras: [42908]})
  end

  test "type 15 is the spells a unit is under (none tracked yet)" do
    # Relentless Strikes' Kinetic Energy grant: not under 42908.
    assert Prerequisite.met?(24581, %{auras: []})
    refute Prerequisite.met?(24581, %{auras: [42908]})
    # Under 42908.
    refute Prerequisite.met?(19750, %{})
    assert Prerequisite.met?(19750, %{auras: [42908]})
  end

  test "unknown prerequisites and unhandled types fail, as in NexusForever" do
    refute Prerequisite.met?(999_999_999, %{action_set: []})

    # Find an entry using only an unhandled type (e.g. Level, 2).
    {:ok, entry} =
      BezgelorData.Store.list(:prerequisites)
      |> Enum.find(
        &(&1.prerequisiteTypeId0 == 2 and &1.prerequisiteTypeId1 == 0 and
            Map.get(&1, :flags, 0) == 0)
      )
      |> then(&{:ok, &1})

    refute Prerequisite.met?(entry.id, %{action_set: [], abilities: []})
  end

  # The fixes the semantic registry's client reading proved
  # (apps/bezgelor_data/priv/semantics/prerequisites.json; WildStar64.exe
  # 1.7.8.16042, evaluator FUN_1404a1ca0 / FUN_1404a2100).
  describe "as the client evaluates" do
    alias BezgelorWorld.Quest.QuestLog

    test "comparisons 3-6 are >, >=, <, <= (627: level 4/50, 391: 3/8, 76: 6/5, 4106: 5/1)" do
      assert Prerequisite.met?(627, %{level: 50})
      refute Prerequisite.met?(627, %{level: 49})
      refute Prerequisite.met?(391, %{level: 8})
      assert Prerequisite.met?(391, %{level: 9})
      assert Prerequisite.met?(76, %{level: 5})
      refute Prerequisite.met?(76, %{level: 6})
      # "level < 1" never holds; NexusForever's "<= 1" would at level 1.
      refute Prerequisite.met?(4106, %{level: 1})
    end

    test "QuestState 0 is a quest not taken, or botched, mentioned, abandoned or ignored (13264: 4834 Equal 0)" do
      assert Prerequisite.met?(13264, %{quests: QuestLog.new()})
      refute Prerequisite.met?(13264, %{quests: QuestLog.new([%{id: 4834, state: 1}])})
      refute Prerequisite.met?(13264, %{quests: QuestLog.new([%{id: 4834, state: 3}])})

      for state <- 4..7 do
        assert Prerequisite.met?(13264, %{quests: QuestLog.new([%{id: 4834, state: state}])}),
               "state #{state} reads as 0"
      end
    end

    test "OtherPrerequisite with comparison 0 is Equal (707: 705 OR 706, quest 2506 achieved or completed)" do
      done = %{quests: QuestLog.new([%{id: 2506, state: 3}])}
      assert Prerequisite.met?(705, done)
      assert Prerequisite.met?(707, done)
      refute Prerequisite.met?(707, %{quests: QuestLog.new()})
    end

    test "Path NotEqual (8910: path != 2)" do
      assert Prerequisite.met?(8910, %{path: 1})
      refute Prerequisite.met?(8910, %{path: 2})
    end

    test "TradeSkillProfession compares the unit's tier with the tier row's (8825: comparison 5, row 28)" do
      %{tradeSkillId: ts, tier: tier} = BezgelorData.Tradeskills.tier_row(28)
      assert Prerequisite.met?(8825, %{tradeskills: %{ts => tier - 1}})
      refute Prerequisite.met?(8825, %{tradeskills: %{ts => tier}})
    end

    test "trace/2 reports unhandled conditions without changing met?/2" do
      assert {:ok, 0, [{{2, _, _, _}, :unhandled}]} =
               Prerequisite.trace(
                 BezgelorData.Store.list(:prerequisites)
                 |> Enum.find(&(&1.prerequisiteTypeId0 == 2 and &1.prerequisiteTypeId1 == 0 and &1.flags == 0))
                 |> Map.fetch!(:id),
                 %{}
               )
    end
  end
end
