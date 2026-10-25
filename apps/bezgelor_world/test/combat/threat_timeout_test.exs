defmodule BezgelorWorld.Combat.ThreatTimeoutTest do
  @moduledoc """
  Out-of-combat regeneration and the creatures that hold a player in combat, in a real zone
  instance (real timers, the creature AI and the regeneration tick):

    * a creature that cannot reach its target (the player stands on a ledge above it) gives the
      player up after the threat timeout and evades; the player leaves combat and regenerates.
      Before, it chased on the spot for as long as the player stayed within the 200 m view
      range, and the player never regenerated (the levelling bots' 90 s rests that gained
      nothing, 2026-10-24);
    * so does a creature held by a crowd control that never ends;
    * a plain world object (a relic node) never enters combat, hit or not;
    * the other way round: a creature that keeps hitting the player, or that the player keeps
      hitting, keeps the player in combat, with no regeneration, past the timeout.
  """
  use BezgelorDb.DataCase

  import BezgelorWorld.CombatCase

  alias BezgelorWorld.CreatureManager
  alias BezgelorWorld.Zone.{CreatureCombat, Instance}

  @pos {1000.0, 10.0, 1000.0}
  # Relentless Strikes, the Warrior's first attack (a melee swing).
  @relentless_strikes 18309

  setup do
    packet_log(false)
    {zone, world_id} = start_zone()
    {:ok, zone: zone, world_id: world_id}
  end

  defp in_combat?(zone, guid), do: MapSet.member?(zone_state(zone).players_in_combat, guid)

  # Half its health gone, once entering the zone has set its health from its properties (a level 3
  # Warrior: 600). Returns the health left.
  defp hurt(zone, guid, id) do
    assert_receive {:sent, ^id, :server_player_health_update, _}, 5_000
    health = div(player(zone, guid).max_health, 2)
    :ok = Instance.update_entity(zone, guid, &%{&1 | health: health})
    health
  end

  # Past the threat timeout, with a margin for the creature ticks and the zone's call queue.
  defp timeout, do: CreatureCombat.threat_timeout_ms() + 4_000

  test "a creature that cannot reach the player gives it up after the threat timeout: the player regenerates",
       ctx do
    player = enter_player(ctx.zone, 1, position: {1001.0, 22.0, 1000.0})
    creature = spawn_creature(ctx.world_id, @pos, health: 5_000)

    # It takes the player on, 12 m below it: it runs in, but a swing needs it level with its
    # target (within 3 m up or down), so it never swings.
    :ok = Instance.creature_enter_combat(ctx.zone, creature, player)
    health = hurt(ctx.zone, player, 1)
    eventually(fn -> in_combat?(ctx.zone, player) end)

    # Nothing changes hands: no regeneration for now.
    Process.sleep(2_000)
    assert in_combat?(ctx.zone, player)
    assert player(ctx.zone, player).health == health
    assert creature(ctx.zone, creature).ai.state == :combat

    # After the threat timeout it gives the player up and goes home; the player regenerates.
    eventually(
      fn -> not in_combat?(ctx.zone, player) end,
      timeout(),
      "the player never left combat"
    )

    eventually(fn -> player(ctx.zone, player).health > health end, 3_000, "no regeneration")

    c =
      eventually(fn ->
        (c = creature(ctx.zone, creature)) && c.ai.state in [:idle, :evade] && c
      end)

    assert c.ai.threat_table == %{}
    assert_consistent(ctx.zone)
  end

  test "a creature under a crowd control that never ends gives the player up too", ctx do
    player = enter_player(ctx.zone, 2, position: @pos)
    creature = spawn_creature(ctx.world_id, ahead(@pos, 0.0, 4.0), health: 5_000)

    :ok = Instance.creature_enter_combat(ctx.zone, creature, player)

    # Stunned until removed (CCState 0, no expiry): it neither acts nor ticks its threat list.
    :ok =
      Instance.update_creature(ctx.zone, creature, fn c ->
        aura = %{
          effect_unique_id: 900_001,
          cast_key: 1,
          spell4_id: 1,
          cc_state: 0,
          expires_at: nil,
          caster_guid: player
        }

        Map.put(c, :auras, %{900_001 => aura})
      end)

    health = hurt(ctx.zone, player, 2)
    eventually(fn -> in_combat?(ctx.zone, player) end)

    eventually(
      fn -> not in_combat?(ctx.zone, player) end,
      timeout(),
      "the player never left combat"
    )

    eventually(fn -> player(ctx.zone, player).health > health end, 3_000, "no regeneration")
    assert creature(ctx.zone, creature).ai.threat_table == %{}
  end

  # A Standard Relic Node (Creature2 26369, a HarvestUnit, 167 of them in world 22 and 169 in world
  # 51): its model has an auto-attack (Spikehorde), so a hit (a Warrior's cleave, a Spellslinger's
  # telegraph) used to put it in combat, and plain objects get no AI tick, so it never left: the
  # levelling bots "fought" relic nodes that had them on their threat list, taking no damage, and
  # did not regenerate after.
  test "a harvest node never enters combat, hit or not: the player keeps regenerating", ctx do
    player = enter_player(ctx.zone, 3, position: @pos)

    node =
      spawn_creature(ctx.world_id, ahead(@pos, 0.0, 3.0),
        health: 5_000,
        entity_type: 5,
        creature_id: 26369
      )

    health = hurt(ctx.zone, player, 3)

    {:ok, :damaged, _} = CreatureManager.damage_creature(ctx.world_id, node, player, 100)
    :ok = Instance.creature_enter_combat(ctx.zone, node, player)

    c = creature(ctx.zone, node)
    assert c.ai.state == :idle
    assert c.ai.threat_table == %{}
    refute in_combat?(ctx.zone, player)
    eventually(fn -> player(ctx.zone, player).health > health end, 3_000, "no regeneration")
  end

  test "a creature that keeps hitting the player keeps it in combat past the timeout, with no regeneration",
       ctx do
    player = enter_player(ctx.zone, 4, position: @pos, level: 20)
    creature = spawn_creature(ctx.world_id, ahead(@pos, 0.0, 3.0), health: 1_000_000)

    :ok = Instance.creature_enter_combat(ctx.zone, creature, player)
    health = hurt(ctx.zone, player, 4)
    eventually(fn -> in_combat?(ctx.zone, player) end)

    # Every half second for longer than the timeout: in combat, health only ever going down.
    deadline = System.monotonic_time(:millisecond) + CreatureCombat.threat_timeout_ms() + 4_000

    healths =
      Stream.repeatedly(fn ->
        Process.sleep(500)
        h = player(ctx.zone, player).health

        assert in_combat?(ctx.zone, player),
               "the player left combat while being hit (health #{h}, creature #{inspect(creature(ctx.zone, creature).ai.state)})"

        h
      end)
      |> Enum.take_while(fn _ -> System.monotonic_time(:millisecond) < deadline end)

    assert Enum.sort(healths, :desc) == healths,
           "health went up while being hit: #{inspect(healths)}"

    assert List.last(healths) < health, "the creature never hit"
    assert creature(ctx.zone, creature).ai.state == :combat
  end

  test "a player who keeps hitting a creature that cannot hit back stays in combat; once it stops, it is released",
       ctx do
    player = enter_player(ctx.zone, 5, position: @pos)
    creature = spawn_creature(ctx.world_id, ahead(@pos, 0.0, 3.0), health: 1_000_000)
    # No attacks at all (a script turning them off).
    :ok = Instance.update_creature(ctx.zone, creature, &Map.put(&1, :auto_attack, false))

    health = hurt(ctx.zone, player, 5)
    cast(ctx.zone, player, @relentless_strikes, creature, 1)
    eventually(fn -> in_combat?(ctx.zone, player) end)

    # A hit every 3 s for longer than the timeout: in combat all along, no regeneration.
    for n <- 2..6 do
      Process.sleep(3_000)
      cast(ctx.zone, player, @relentless_strikes, creature, n)
      assert in_combat?(ctx.zone, player), "the player left combat while hitting"
    end

    assert player(ctx.zone, player).health == health

    # It stops: after the timeout the creature gives up and the player regenerates.
    eventually(
      fn -> not in_combat?(ctx.zone, player) end,
      timeout(),
      "the player never left combat"
    )

    eventually(fn -> player(ctx.zone, player).health > health end, 3_000, "no regeneration")
  end
end
