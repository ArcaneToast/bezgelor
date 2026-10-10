defmodule BezgelorWorld.FactionTest do
  use ExUnit.Case, async: true

  alias BezgelorWorld.Faction

  # Client factions: 166 Exile (players), 167 Dominion, 171 a hostile creature
  # faction in Northern Wilds, 219 a friendly NPC faction.
  @exile 166
  @dominion 167

  test "hostile creatures may attack (and be attacked by) Exiles" do
    assert Faction.disposition(171, @exile) == :hostile
    assert Faction.can_attack?(@exile, 171)
  end

  test "friendly NPCs can't be attacked by Exiles" do
    # 219 is friends (Beloved) with 165, the parent of both player factions.
    assert Faction.disposition(219, @exile) == :friendly
    refute Faction.can_attack?(@exile, 219)
  end

  test "Exile and Dominion are hostile to each other" do
    assert Faction.disposition(@exile, @dominion) == :hostile
    assert Faction.disposition(@dominion, @exile) == :hostile
  end

  test "unknown factions are neutral" do
    assert Faction.disposition(0, @exile) == :neutral
  end

  test "FactionLevel to disposition" do
    assert Faction.level_disposition(0) == :hostile
    assert Faction.level_disposition(2) == :hostile
    assert Faction.level_disposition(3) == :neutral
    assert Faction.level_disposition(7) == :neutral
    assert Faction.level_disposition(8) == :friendly
    assert Faction.level_disposition(10) == :friendly
  end
end
