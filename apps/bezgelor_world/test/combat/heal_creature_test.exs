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
  for {class, name, base} <- [
        {3, "Esper", 19_030},
        {4, "Medic", 16_336},
        {7, "Spellslinger", 23_418}
      ] do
    test "#{name}: the level 6-9 heal ability heals a friendly creature", ctx do
      player =
        enter_player(ctx.zone, 1,
          position: @pos,
          class: unquote(class),
          level: 8,
          health: 5_000,
          faction: 167
        )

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

  # Report 58 (2026-10-22, Combat Training Room): "Mending probes spawned - appeared to heal me -
  # but didn't attach to allies and heal them." Mending Probes (Spell4Base 25530, tier 1 Spell4
  # 41333) proxies its HoT (41334: Heal every 2 s for 12 s) at the caster and at the units of its
  # telegraph (TelegraphDamage 2312, a 21.2 m square round the caster); the HoT lands on the
  # allies among them. Its ticks on a creature were dropped: the zone healed players only.
  test "Medic: Mending Probes attaches to the allies round the medic and heals them over time",
       ctx do
    medic =
      enter_player(ctx.zone, 3, position: @pos, class: 4, level: 8, health: 5_000, faction: 167)

    hurt = fn guid ->
      :ok = Instance.update_creature(ctx.zone, guid, &put_in(&1.entity.health, 500))
    end

    mac = fn d ->
      spawn_creature(ctx.world_id, ahead(@pos, 0.0, d),
        creature_id: 70_967,
        level: 8,
        health: 2_000,
        faction: 171
      )
    end

    near = for d <- [3.0, 6.0, 9.0], do: mac.(d)
    # Out of the probes' reach: it gets back only what any creature does by itself.
    control = mac.(40.0)
    # An enemy beside the medic (Dominion, 166) is in the square, but not an ally.
    enemy =
      spawn_creature(ctx.world_id, ahead(@pos, 0.0, 2.0), level: 8, health: 2_000, faction: 166)

    Enum.each([control, enemy | near], hurt)

    cast(ctx.zone, medic, 25_530, medic)

    assert eventually(
             fn -> Enum.all?(near, &probed?(ctx.zone, &1)) end,
             3_000,
             "the probes did not attach to the allies"
           )

    assert hot?(zone_state(ctx.zone).player_info[medic][:auras]),
           "the probes are not on the medic"

    refute probed?(ctx.zone, control)
    refute probed?(ctx.zone, enemy), "an enemy has probes"

    # And they heal: each ally gains more than the control.
    assert eventually(
             fn ->
               baseline = creature(ctx.zone, control).entity.health
               Enum.all?(near, &(creature(ctx.zone, &1).entity.health > baseline))
             end,
             8_000,
             "the probes did not heal the allies"
           )
  end

  # bez-l2d4: "yourself and $(spell=41333.aoeTc) allies" - Spell4AoeTargetConstraints 454,
  # targetCount 4, targetSelection 1 (Closest). The HoT is an aura on each unit the cast took: its
  # ticks stay on them, and a unit that comes nearer later gets none (Spell.AoeTargets).
  test "Medic: Mending Probes takes the medic and the 4 nearest of 6 allies, and its probes stay on them",
       ctx do
    medic =
      enter_player(ctx.zone, 4, position: @pos, class: 4, level: 8, health: 5_000, faction: 167)

    macs =
      for d <- [2.0, 3.0, 4.0, 5.0, 6.0, 7.0] do
        guid =
          spawn_creature(ctx.world_id, ahead(@pos, 0.0, d),
            creature_id: 70_967,
            level: 8,
            health: 2_000,
            faction: 171
          )

        :ok = Instance.update_creature(ctx.zone, guid, &put_in(&1.entity.health, 500))
        guid
      end

    {near, far} = Enum.split(macs, 4)

    cast(ctx.zone, medic, 25_530, medic)

    assert eventually(
             fn -> Enum.all?(near, &probed?(ctx.zone, &1)) end,
             3_000,
             "the probes did not attach to the 4 nearest allies"
           )

    assert hot?(zone_state(ctx.zone).player_info[medic][:auras]), "the probes are not on the medic"
    for guid <- far, do: refute(probed?(ctx.zone, guid), "a fifth or sixth ally has probes")

    # The farthest comes to the medic's side: the probes do not move to it.
    [last | _] = Enum.reverse(far)
    :ok = Instance.update_creature(ctx.zone, last, &put_in(&1.entity.position, ahead(@pos, 0.0, 1.0)))

    assert eventually(
             fn ->
               baseline = Enum.max(Enum.map(far, &creature(ctx.zone, &1).entity.health))
               Enum.all?(near, &(creature(ctx.zone, &1).entity.health > baseline))
             end,
             8_000,
             "the probes did not heal the 4 allies they took"
           )

    for guid <- far, do: refute(probed?(ctx.zone, guid), "the probes moved to another ally")
  end

  defp probed?(zone, guid), do: hot?(Map.get(creature(zone, guid), :auras))

  defp hot?(auras), do: Enum.any?(Map.values(auras || %{}), &(&1[:spell4_id] == 41_334))

  test "a heal doesn't reach a creature the caster can attack", ctx do
    # Faction 171 is hostile to Dominion players (166).
    player =
      enter_player(ctx.zone, 2, position: @pos, class: 3, level: 8, health: 5_000, faction: 166)

    enemy =
      spawn_creature(ctx.world_id, ahead(@pos, 0.0, 3.0),
        creature_id: 70_967,
        level: 8,
        health: 2_000,
        faction: 171
      )

    :ok = Instance.update_creature(ctx.zone, enemy, &put_in(&1.entity.health, 500))
    cast(ctx.zone, player, 19_030, enemy)
    Process.sleep(2_500)
    assert creature(ctx.zone, enemy).entity.health <= 500
  end
end
