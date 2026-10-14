defmodule BezgelorWorld.FactionTest do
  use ExUnit.Case, async: true

  alias BezgelorWorld.Faction

  # Client factions (Faction2): 165 Player (parent of) 166 Dominion and 167
  # Exiles; 164 NPC (parent of) 170 Dominion NPC and 171 Exile NPC; 219
  # "Friendly To All"; 1441/1442 the New Player Experience's sim enemies.
  @dominion 166
  @exile 167

  test "hostile creatures may attack (and be attacked by) players" do
    assert Faction.disposition(171, @dominion) == :hostile
    assert Faction.can_attack?(@dominion, 171)
  end

  test "a creature's own view: Friendly To All never attacks a player first" do
    # 219 is friends (Beloved) with 165, the parent of both player factions.
    assert Faction.disposition(219, @dominion) == :friendly
    refute Faction.can_attack?(@dominion, 219)
    assert Faction.client_disposition(219, @exile) == :friendly
  end

  test "Exile and Dominion are hostile to each other" do
    assert Faction.disposition(@exile, @dominion) == :hostile
    assert Faction.disposition(@dominion, @exile) == :hostile
  end

  test "unknown factions are neutral" do
    assert Faction.disposition(0, @dominion) == :neutral
  end

  test "FactionLevel to disposition" do
    assert Faction.level_disposition(0) == :hostile
    assert Faction.level_disposition(2) == :hostile
    assert Faction.level_disposition(3) == :neutral
    assert Faction.level_disposition(7) == :neutral
    assert Faction.level_disposition(8) == :friendly
    assert Faction.level_disposition(10) == :friendly
  end

  describe "the client's rule (CFactionTable::GetFactionLevel)" do
    test "only the unit's own rows count: a player sees Friendly To All as neutral" do
      # No row of 167, 165 towards 219: Neutral (5), although 219's own row says Beloved.
      assert Faction.client_level(@exile, 219) == 5
      assert Faction.client_level(@dominion, 219) == 5
      assert Faction.client_level(219, @exile) == 10
    end

    test "rows of the unit's faction and its ancestors, towards the target and its ancestors" do
      # 167 -> 171 Beloved, 167 -> 170 Reviled, 166 -> 170 Beloved, 166 -> 171 Reviled.
      assert Faction.client_disposition(@exile, 171) == :friendly
      assert Faction.client_disposition(@exile, 170) == :hostile
      assert Faction.client_disposition(@dominion, 170) == :friendly
      assert Faction.client_disposition(@dominion, 171) == :hostile
      # 1441 -> 167 Reviled (the sims attack Exiles); the Exiles have no row towards it.
      assert Faction.client_disposition(1441, @exile) == :hostile
      assert Faction.client_disposition(@exile, 1441) == :neutral
    end

    test "no row: Beloved towards its own faction, Neutral otherwise" do
      assert Faction.client_level(1277, 1277) == 10
      assert Faction.client_level(@exile, @exile) == 10
      assert Faction.client_level(0, 12_345_678) == 5
    end
  end

  describe "units_hostile?/2" do
    @player %{type: :player, faction: @exile}

    test "a player may hit a Friendly To All creature, and it may hit back" do
      turret = %{type: :creature, faction: 219}
      assert Faction.units_hostile?(@player, turret)
      assert Faction.units_hostile?(turret, @player)
    end

    test "a player's own side's NPCs stay friendly both ways" do
      guard = %{type: :creature, faction: 171}
      refute Faction.units_hostile?(@player, guard)
      refute Faction.units_hostile?(guard, @player)
      assert Faction.units_hostile?(%{type: :player, faction: @dominion}, guard)
    end

    test "a pet takes its owner's view" do
      pet = %{type: :creature, faction: @exile, owner_guid: 42}
      assert Faction.units_hostile?(pet, %{type: :creature, faction: 219})
      refute Faction.units_hostile?(pet, %{type: :creature, faction: 171})
    end

    test "between creatures, NexusForever's target.CanAttack(caster)" do
      refute Faction.units_hostile?(%{type: :creature, faction: 1441}, %{type: :creature, faction: 219})
      assert Faction.units_hostile?(%{type: :creature, faction: 170}, %{type: :creature, faction: 171})
    end
  end
end
