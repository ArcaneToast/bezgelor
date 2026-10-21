defmodule BezgelorWorld.Combat.MissileImpactTest do
  @moduledoc """
  A missile's hit in a real zone instance (real timers): Mind Burst's damage, its combat log
  and its threat come when the psychic bird reaches the creature (99 ms, a 500 ms birth, then
  175 m/s: 684 ms at 15 m), not at ServerSpellGo; a creature that dies on the way takes nothing
  and the zone stays consistent. Every packet is checked by the client's parser.
  """
  use BezgelorDb.DataCase

  import BezgelorWorld.CombatCase

  alias BezgelorWorld.Zone.Instance

  @moduletag timeout: 120_000

  @pos {1000.0, 10.0, 1000.0}
  @mind_burst 19019

  setup do
    packet_log()
    {zone, world_id} = start_zone()
    {:ok, zone: zone, world_id: world_id}
  end

  defp conn(zone, guid), do: zone_state(zone).player_info[guid].connection

  defp health(zone, guid), do: creature(zone, guid).entity.health

  defp wait_go(id) do
    eventually(
      fn -> Enum.any?(collect(20, id), &match?({:server_spell_go, _}, &1)) end,
      3_000,
      "no ServerSpellGo"
    )
  end

  test "Mind Burst's damage lands when its missile arrives, not at the Go", ctx do
    yaw = 0.0

    player =
      enter_player(ctx.zone, 1, class: 3, level: 15, position: @pos, yaw: yaw, health: 1_000_000)

    target = spawn_creature(ctx.world_id, ahead(@pos, yaw, 15.0), health: 100_000)
    view(target, conn(ctx.zone, player))
    Instance.change_vital(ctx.zone, player, 6, 5)

    flush_sent()
    cast(ctx.zone, player, @mind_burst, target)
    wait_go(1)

    # The Go is out; the bird is still flying (684 ms at 15 m).
    assert health(ctx.zone, target) == 100_000, "the damage landed with ServerSpellGo"
    refute Map.has_key?(creature(ctx.zone, target).ai.threat_table, player)

    eventually(fn -> health(ctx.zone, target) < 100_000 end, 3_000, "the missile never landed")
    assert Map.has_key?(creature(ctx.zone, target).ai.threat_table, player)
    assert_consistent(ctx.zone)
  end

  test "a creature that dies before the missile arrives takes nothing; no crash", ctx do
    yaw = 0.0

    player =
      enter_player(ctx.zone, 2, class: 3, level: 15, position: @pos, yaw: yaw, health: 1_000_000)

    target = spawn_creature(ctx.world_id, ahead(@pos, yaw, 15.0), health: 10_000)
    view(target, conn(ctx.zone, player))
    Instance.change_vital(ctx.zone, player, 6, 5)

    flush_sent()
    cast(ctx.zone, player, @mind_burst, target)
    wait_go(2)

    # Someone else kills it while the bird flies.
    Instance.damage_creature(ctx.zone, target, 0, 10_000)
    assert creature(ctx.zone, target).ai.state == :dead

    packets = collect(1_500, 2)

    refute Enum.any?(packets, &match?({:server_combat_log, _}, &1)),
           "a combat log for a dead target"

    assert health(ctx.zone, target) == 0
    assert_consistent(ctx.zone)
  end
end
