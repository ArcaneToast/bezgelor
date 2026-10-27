defmodule BezgelorWorld.DayOne.BotHealKindTest do
  @moduledoc """
  The day-one bot presses a heal below half health (`rotation_cast_v2/3`) and while resting
  (`rest_heal/1`), and aims it at itself. A heal whose effect targets only the telegraph (Spell4
  targetFlags 4) never reaches the caster: NexusForever's telegraph search skips the caster
  (`SearchCheckTelegraph`), and so does ours. Runic Healing (base 23012, a 25 m cone in front of
  the caster) heals only the allies in that cone. A bot alone against a creature pressed it at
  half health, each press cost Focus and healed nothing, and it never attacked: 111 of the 114
  zero-damage fights of the exile spellslinger lane of build b3095e60 began below half health.
  """
  use ExUnit.Case, async: true

  alias BezgelorWorld.DayOne.Bot

  # Runic Healing: its heal is a telegraph-only effect (targetFlags 4), so it is not a self heal.
  @runic_healing 23_012

  # Medic Small Heal (2767, targetFlags 2: the primary target, which is the caster when named
  # as itself) and Medic PBAE Heal (2768, targetFlags 6): heals that reach the caster.
  @medic_small_heal 2_767
  @medic_pbae_heal 2_768

  test "Runic Healing is not a self heal: the bot does not press it at half health" do
    refute Bot.ability_kind_of(@runic_healing) == :heal
    assert Bot.ability_kind_of(@runic_healing) == :support
  end

  test "a heal that reaches the caster is still a heal" do
    assert Bot.ability_kind_of(@medic_small_heal) == :heal
    assert Bot.ability_kind_of(@medic_pbae_heal) == :heal
  end
end
