defmodule BezgelorWorld.Combat.AoePeaceTest do
  @moduledoc """
  Report 26 (bez-tlb): a Medic's Discharge at a yeti in Northern Wilds also hit
  the Crash Survivor standing 3.7 m from it, which fought back. Who a spell's
  effects may hurt is one rule for every ability (`Spell.Caster.damageable?/2`,
  `Faction.units_hostile?/2`; hostile auras and forced moves ask the same): a
  creature the player sees as friendly is never hit, nor one at peace with the
  player, which Friendly To All (219) now is unless some content asks the player
  to kill it (`Faction.at_peace?/3`, `Faction.kill_target?/1`).

  The units are the report's: Bruiser - Survivor 51126 (faction 1208, the yeti
  the player shot) and Crash Survivor 11172 (faction 219, spawn 47 of The Magnos,
  as captured), with an Exile guard (171) in the cone as well.
  """
  use BezgelorDb.DataCase

  import BezgelorWorld.CombatCase

  alias BezgelorWorld.Faction
  alias BezgelorWorld.Spell.Caster

  @pos {1000.0, 10.0, 1000.0}
  # The Medic's Discharge (Spell4Base 38201): a channelled cone, three pulses.
  @discharge 38_201
  @yeti 51_126
  @survivor 11_172

  @moduletag timeout: 120_000

  setup do
    packet_log()
    {zone, world_id} = start_zone()
    {:ok, zone: zone, world_id: world_id}
  end

  for {name, faction} <- [{"Exile", 167}, {"Dominion", 166}] do
    test "#{name}: Discharge at the yeti hurts the yeti, not the Crash Survivor or a friendly guard",
         ctx do
      medic =
        enter_player(ctx.zone, 1,
          class: 4,
          level: 3,
          position: @pos,
          health: 100_000,
          faction: unquote(faction)
        )

      guard_faction = if unquote(faction) == 167, do: 171, else: 170

      yeti =
        spawn_creature(ctx.world_id, ahead(@pos, 0.0, 3.0),
          creature_id: @yeti,
          level: 3,
          health: 5_000,
          faction: 1208
        )

      survivor =
        spawn_creature(ctx.world_id, ahead(@pos, 0.25, 3.5),
          creature_id: @survivor,
          level: 3,
          health: 5_000,
          faction: 219
        )

      guard =
        spawn_creature(ctx.world_id, ahead(@pos, -0.25, 3.5),
          level: 3,
          health: 5_000,
          faction: guard_faction
        )

      cast(ctx.zone, medic, @discharge, yeti)

      eventually(
        fn -> creature(ctx.zone, yeti).entity.health < 5_000 end,
        6_000,
        "Discharge did not hurt the yeti"
      )

      # The channel's last pulse is 1.25 s in; give it time to land everywhere.
      Process.sleep(2_000)

      for {who, guid} <- [survivor: survivor, guard: guard] do
        c = creature(ctx.zone, guid)
        assert c.entity.health == 5_000, "Discharge hurt the #{who}"
        assert c.ai.threat_table == %{}, "the #{who} took threat from the player"
        refute c.ai.state == :combat, "the #{who} went into combat"
      end
    end
  end

  test "the rule every ability asks: the yeti may be hurt, the survivor and the guard may not" do
    medic = %{type: :player, faction: 167, guid: 1, alive?: true}

    unit = fn creature_id, faction ->
      %{
        type: :creature,
        entity_type: 0,
        creature_id: creature_id,
        faction: faction,
        alive?: true,
        health: 100
      }
    end

    assert Caster.damageable?(unit.(@yeti, 1208), medic)
    refute Caster.damageable?(unit.(@survivor, 219), medic)
    refute Caster.damageable?(unit.(nil, 171), medic)

    # The medic's side is what is at peace: a 219 unit's own scripted spells (mines, traps)
    # still reach players (`Faction.units_hostile?/2`).
    assert Faction.units_hostile?(unit.(@survivor, 219), medic)
  end
end
