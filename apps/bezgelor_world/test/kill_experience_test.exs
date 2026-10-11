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
  end

  test "creatures without data are worth nothing" do
    assert KillExperience.for_kill(nil, 3, 3) == 0
    assert KillExperience.for_kill(999_999_999, 3, 3) == 0
  end
end
