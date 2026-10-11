defmodule BezgelorWorld.CombatEdgeCasesTest do
  @moduledoc """
  Edge case tests for combat systems.

  Tests extreme scenarios:
  - Level difference XP scaling (gray mobs, high level targets)
  - Multi-level ups from large XP gains
  - Overkill damage handling
  - Simultaneous damage from multiple sources
  - AI evade and leash mechanics
  """
  use ExUnit.Case, async: false

  alias BezgelorCore.{AI, CreatureTemplate, Experience}

  describe "XP edge cases" do
    test "gray mob (5+ levels below) gives 10% XP" do
      # Player level 10, creature level 4 = -6 level diff
      base_xp = 100
      xp = Experience.xp_from_kill(10, 4, base_xp)

      assert xp == 10  # 10% of 100
    end

    test "much higher level creature gives 120% XP" do
      # Player level 5, creature level 12 = +7 level diff
      base_xp = 100
      xp = Experience.xp_from_kill(5, 12, base_xp)

      assert xp == 120  # 120% of 100
    end

    test "same level creature gives 100% XP" do
      base_xp = 100
      xp = Experience.xp_from_kill(10, 10, base_xp)

      assert xp == 100
    end

    test "slightly higher level gives 110% XP" do
      # +3 level diff
      base_xp = 100
      xp = Experience.xp_from_kill(10, 13, base_xp)

      assert xp == 110
    end

    test "slightly lower level gives 50% XP" do
      # -3 level diff
      base_xp = 100
      xp = Experience.xp_from_kill(10, 7, base_xp)

      assert xp == 50
    end
  end

  describe "level-up edge cases" do
    test "multi-level up from large XP gain" do
      # At level 1 with enough XP to reach level 5
      # Level 2 needs 400 XP, Level 3 needs 900, etc
      # Total for level 5: 100 * 5^2 = 2500
      huge_xp = 5000

      {new_level, remaining_xp, leveled_up?} = Experience.apply_xp(1, 0, huge_xp)

      assert leveled_up?
      assert new_level > 2  # Should have leveled up multiple times
    end

    test "max level prevents overflow" do
      max_level = Experience.max_level()

      # At max level, should not level up regardless of XP
      {new_level, _xp, leveled_up?} = Experience.apply_xp(max_level, 0, 999_999)

      refute leveled_up?
      assert new_level == max_level
    end

    test "XP carries over after level up" do
      # Need 400 XP for level 2
      {level, remaining_xp, _} = Experience.apply_xp(1, 0, 450)

      assert level == 2
      assert remaining_xp == 50  # 450 - 400
    end
  end

  # Creature damage, threat and respawn edge cases: test/bezgelor_world/zone/creatures_test.exs.

  describe "boundary conditions" do
    test "level 1 player gains correct XP" do
      xp = Experience.xp_from_kill(1, 1, 100)
      assert xp == 100
    end

    test "max level player still calculates XP (but won't level)" do
      max_level = Experience.max_level()
      xp = Experience.xp_from_kill(max_level, max_level, 100)
      assert xp == 100
    end
  end
end
