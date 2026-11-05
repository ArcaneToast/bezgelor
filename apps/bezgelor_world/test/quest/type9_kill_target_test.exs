defmodule BezgelorWorld.Quest.Type9KillTargetTest do
  @moduledoc """
  "Kill Truthbound cultists" (Purging the Truth(bound) 5397, objective 7941): KillTargetGroups (type 8)
  over TargetGroup 2362, a creature list of TargetGroup type 9. Creature 22807 (Friendly To All, faction
  219, "Holdout: Moodie Mysticism") is a member. The drill (20261105T120747-03194d17, d04) fought it for
  10 s at a time with 19 casts and dealt 0: a Friendly To All creature is at peace unless it is a kill
  target (`Faction.kill_target?/1`), and the kill targets were built from the type 1 groups only
  (`BezgelorData.Paths.target_group_creatures/1` skipped type 9, which `Relations` reads as a creature
  list). The same holds for every quest kill objective over a type 9 group.
  """
  use ExUnit.Case, async: true

  alias BezgelorData.Paths
  alias BezgelorWorld.Faction

  @group 2362
  @friendly_to_all_member 22_807
  @dominion 166
  @exile 167

  test "a type 9 TargetGroup lists its creatures" do
    members = Paths.target_group_creatures(@group)
    assert @friendly_to_all_member in members
    assert 23_051 in members
  end

  test "a Friendly To All member of a quest's type 9 kill group is a kill target and can be hit" do
    assert Faction.kill_target?(@friendly_to_all_member)
    creature = %{type: :creature, faction: 219, creature_id: @friendly_to_all_member}
    assert Faction.units_hostile?(%{type: :player, faction: @dominion}, creature)
    assert Faction.units_hostile?(%{type: :player, faction: @exile}, creature)
  end
end
