defmodule BezgelorWorld.Combat.FriendlyToAllTest do
  @moduledoc """
  A player's real cast on a "Friendly To All" (Faction2 219) creature: the New
  Player Experience's Sim-Turret (73494 Exile lane, 74862 Dominion lane; an AI
  turret, EntityType 13) and Virtual Eldan Defense Construct (73499). The client
  sees 219 from the player's side, where no relationship row names it: neutral,
  attackable (`BezgelorWorld.Faction.units_hostile?/2`). Both factions.
  """
  use BezgelorDb.DataCase

  import BezgelorWorld.CombatCase

  @pos {1000.0, 10.0, 1000.0}
  # The Warrior's level 1 builder, Relentless Strikes (Spell4Base).
  @warrior_builder 18_309

  setup do
    packet_log()
    {zone, world_id} = start_zone()
    {:ok, zone: zone, world_id: world_id}
  end

  defp hit?(ctx, player, target, health) do
    cast(ctx.zone, player, @warrior_builder, target)
    Process.sleep(1_200)
    cast(ctx.zone, player, @warrior_builder, target, 2)
    eventually(fn -> creature(ctx.zone, target).entity.health < health end, 6_000, "the cast did no damage")
  end

  for {name, faction, turret} <- [{"Exile", 167, 73_494}, {"Dominion", 166, 74_862}] do
    test "#{name}: a Warrior's builder damages the Sim-Turret (AI turret, faction 219)", ctx do
      player = enter_player(ctx.zone, 1, position: @pos, class: 1, level: 1, health: 5_000, faction: unquote(faction))

      turret =
        spawn_creature(ctx.world_id, ahead(@pos, 0.0, 2.5),
          creature_id: unquote(turret),
          level: 1,
          health: 400,
          faction: 219,
          entity_type: 13
        )

      assert hit?(ctx, player, turret, 400)
    end

    test "#{name}: a Warrior's builder damages the Virtual Eldan Defense Construct (faction 219)", ctx do
      player = enter_player(ctx.zone, 2, position: @pos, class: 1, level: 1, health: 5_000, faction: unquote(faction))

      construct =
        spawn_creature(ctx.world_id, ahead(@pos, 0.0, 2.5), creature_id: 73_499, level: 1, health: 400, faction: 219)

      assert hit?(ctx, player, construct, 400)
    end
  end

  test "a neutral quest giver (Protostar) can't be hurt at default reputation; at Reviled it can", ctx do
    # 13646 Senior Security Specialist, Protostar (255): neutral to the Exiles' rows.
    player = enter_player(ctx.zone, 4, position: @pos, class: 1, level: 1, health: 5_000, faction: 167)
    on_exit(fn -> BezgelorWorld.Progress.ReputationCache.delete(4) end)
    giver = spawn_creature(ctx.world_id, ahead(@pos, 0.0, 2.5), creature_id: 13_646, level: 1, health: 400, faction: 255)

    cast(ctx.zone, player, @warrior_builder, giver)
    Process.sleep(1_200)
    cast(ctx.zone, player, @warrior_builder, giver, 2)
    Process.sleep(1_500)
    assert creature(ctx.zone, giver).entity.health == 400

    # The reputation the player's tracker holds (here written directly).
    BezgelorWorld.Progress.ReputationCache.put(4, %{255 => -40_000.0})
    assert hit?(ctx, player, giver, 400)
  end

  test "a Protostar Bot (local faction, no quests) can't be hurt at default reputation; at hostile it can", ctx do
    player = enter_player(ctx.zone, 5, position: @pos, class: 1, level: 1, health: 5_000, faction: 167)
    on_exit(fn -> BezgelorWorld.Progress.ReputationCache.delete(5) end)
    bot = spawn_creature(ctx.world_id, ahead(@pos, 0.0, 2.5), creature_id: 13_821, level: 1, health: 400, faction: 255)

    cast(ctx.zone, player, @warrior_builder, bot)
    Process.sleep(1_200)
    cast(ctx.zone, player, @warrior_builder, bot, 2)
    Process.sleep(1_500)
    assert creature(ctx.zone, bot).entity.health == 400

    # Shunned with Protostar: the client shows it hostile.
    BezgelorWorld.Progress.ReputationCache.put(5, %{255 => -10_000.0})
    assert hit?(ctx, player, bot, 400)
  end

  test "a creature of the player's own side still can't be hurt", ctx do
    # 167 (Exiles) -> 171 (Exile NPC) is Beloved.
    player = enter_player(ctx.zone, 3, position: @pos, class: 1, level: 1, health: 5_000, faction: 167)
    guard = spawn_creature(ctx.world_id, ahead(@pos, 0.0, 2.5), level: 1, health: 400, faction: 171)

    cast(ctx.zone, player, @warrior_builder, guard)
    Process.sleep(2_500)
    assert creature(ctx.zone, guard).entity.health == 400
  end
end
