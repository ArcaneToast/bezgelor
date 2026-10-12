defmodule BezgelorWorld.Combat.HealCreatureTest do
  @moduledoc """
  A player's real heal on a friendly creature (the Combat Training Room's M.A.C.:
  Support Training: Healing, #103): the heal ability of each healing class
  raises the creature's health, without damaging or aggroing it.
  """
  use BezgelorDb.DataCase

  import BezgelorWorld.CombatCase

  alias BezgelorWorld.Zone.Instance

  @pos {1000.0, 10.0, 1000.0}

  setup do
    packet_log()
    {zone, world_id} = start_zone()
    {:ok, zone: zone, world_id: world_id}
  end

  # {class, name, Spell4Base of a heal that is slotted at level 8}
  for {class, name, base} <- [{3, "Esper", 19_030}, {4, "Medic", 16_336}, {7, "Spellslinger", 23_418}] do
    test "#{name}: the level 6-9 heal ability heals a friendly creature", ctx do
      player = enter_player(ctx.zone, 1, position: @pos, class: unquote(class), level: 8, health: 5_000, faction: 167)

      mac =
        spawn_creature(ctx.world_id, ahead(@pos, 0.0, 3.0),
          creature_id: 70_967,
          level: 8,
          health: 2_000,
          faction: 171
        )

      :ok = Instance.update_creature(ctx.zone, mac, &put_in(&1.entity.health, 500))

      cast(ctx.zone, player, unquote(base), mac)

      assert eventually(
               fn ->
                 c = creature(ctx.zone, mac)
                 c.entity.health > 500
               end,
               6_000,
               "the heal did not reach the creature"
             )

      c = creature(ctx.zone, mac)
      assert c.entity.health <= c.entity.max_health
    end
  end

  test "a heal doesn't reach a creature the caster can attack", ctx do
    # Faction 171 is hostile to Dominion players (166).
    player = enter_player(ctx.zone, 2, position: @pos, class: 3, level: 8, health: 5_000, faction: 166)

    enemy =
      spawn_creature(ctx.world_id, ahead(@pos, 0.0, 3.0), creature_id: 70_967, level: 8, health: 2_000, faction: 171)

    :ok = Instance.update_creature(ctx.zone, enemy, &put_in(&1.entity.health, 500))
    cast(ctx.zone, player, 19_030, enemy)
    Process.sleep(2_500)
    assert creature(ctx.zone, enemy).entity.health <= 500
  end
end
