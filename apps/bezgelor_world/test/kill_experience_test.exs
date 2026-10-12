defmodule BezgelorWorld.KillExperienceTest do
  use ExUnit.Case, async: true

  alias BezgelorWorld.KillExperience

  # Famished Boreal Snowstalker: Creature2Difficulty 4 (standard, weight 0.8).
  @snowstalker 11441

  test "a same-level standard creature: a fifth of a quest at its level, weighted" do
    # XpPerLevel[3].baseQuestXpPerLevel = 152: 152 x 0.2 x 0.8
    assert KillExperience.for_kill(@snowstalker, 3, 3) == 24
  end

  test "higher creatures are worth more, lower ones less, grey ones nothing" do
    same = KillExperience.for_kill(@snowstalker, 5, 5)
    assert KillExperience.for_kill(@snowstalker, 5, 3) > KillExperience.for_kill(@snowstalker, 5, 5)
    assert KillExperience.for_kill(@snowstalker, 5, 7) < same
    assert KillExperience.for_kill(@snowstalker, 5, 11) == 0
    # The client's grey con starts four levels below.
    assert KillExperience.for_kill(@snowstalker, 5, 9) == 0
    assert KillExperience.for_kill(@snowstalker, 5, 8) > 0
  end

  test "the client's bands: -4 and below is \"No XP\", -3 is the smallest award, +4 the largest" do
    # Player level 10; creatures 10 + diff.
    xp = fn diff -> KillExperience.for_kill(@snowstalker, 10 + diff, 10) end

    assert xp.(-4) == 0
    assert xp.(-5) == 0
    assert xp.(-9) == 0
    assert xp.(-3) > 0
    assert KillExperience.grey?(-4)
    refute KillExperience.grey?(-3)

    # Strictly rising from -3 to +4 (the nine bands), then flat above the last.
    values = for diff <- -3..4, do: xp.(diff)
    assert values == Enum.sort(values)
    assert values == Enum.uniq(values)
    assert xp.(5) > 0
  end

  test "the modifier: 40% at -3, 80% at -1, 100% at 0, 140% from +4" do
    assert_in_delta KillExperience.level_modifier(-3), 0.4, 1.0e-9
    assert_in_delta KillExperience.level_modifier(-1), 0.8, 1.0e-9
    assert KillExperience.level_modifier(0) == 1.0
    assert_in_delta KillExperience.level_modifier(2), 1.2, 1.0e-9
    assert_in_delta KillExperience.level_modifier(4), 1.4, 1.0e-9
    assert_in_delta KillExperience.level_modifier(9), 1.4, 1.0e-9
  end

  test "a level 3 player gets nothing for level 3-4 creatures only above the grey line" do
    # A level 8 player killing level 4 creatures (-4): grey; level 5 (-3): small.
    assert KillExperience.for_kill(@snowstalker, 4, 8) == 0
    assert KillExperience.for_kill(@snowstalker, 5, 8) > 0
  end

  test "creatures without data are worth nothing" do
    assert KillExperience.for_kill(nil, 3, 3) == 0
    assert KillExperience.for_kill(999_999_999, 3, 3) == 0
  end
end
