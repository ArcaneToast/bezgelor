defmodule BezgelorWorld.Combat.SleepBreakTest do
  @moduledoc """
  Sleep breaks when the sleeper takes damage, in a real zone instance (CCStates.defaultBreakProbability
  is 1.0 for Sleep and 0 for the other states; the client's tooltips, texts 14341, 77509 and 192082, say
  any damage wakes). A direct hit and a damage-over-time tick both wake it, well before the Sleep would end.
  """
  use BezgelorDb.DataCase

  import BezgelorWorld.CombatCase

  alias BezgelorProtocol.PacketReader
  alias BezgelorWorld.Spell.Auras
  alias BezgelorWorld.Zone.Instance

  # "[Debilitator] Eeklu - Sleep [30]": CCStateSet Sleep (1) on the target for 4 s.
  @sleep 6232
  # "[TEST] Basic DoT instant spell": damage every 1.5 s for 12 s, no direct hit.
  @dot 20
  # Relentless Strikes (Warrior): a direct hit.
  @relentless_strikes 18_309
  @pos {1000.0, 10.0, 1000.0}

  setup do
    {zone, world_id} = start_zone()
    {:ok, zone: zone, world_id: world_id}
  end

  defp cc_states(zone, guid), do: Auras.cc_states(Map.get(creature(zone, guid), :auras, %{}))

  # When the client is told that `mob` went to sleep (ServerEntityCCStateSet) or woke
  # (ServerEntityCCStateRemove): uint32 unit, then the CCState in 5 bits.
  defp await_cc(mob, opcode, timeout) do
    receive do
      {:sent, _id, ^opcode, data} ->
        {:ok, unit, reader} = PacketReader.read_uint32(PacketReader.new(data))
        {:ok, state, _reader} = PacketReader.read_bits(reader, 5)

        if unit == mob and state == 1,
          do: System.monotonic_time(:millisecond),
          else: await_cc(mob, opcode, timeout)
    after
      timeout -> flunk("no #{opcode} for the Sleep within #{timeout} ms")
    end
  end

  defp put_to_sleep(zone, player, mob) do
    cast(zone, player, {:spell4, @sleep}, mob)
    eventually(fn -> 1 in cc_states(zone, mob) end, 3_000, "the Sleep never landed")
    System.monotonic_time(:millisecond)
  end

  test "a direct hit wakes a sleeping creature", ctx do
    player = enter_player(ctx.zone, 1, position: @pos, health: 100_000)
    mob = spawn_creature(ctx.world_id, ahead(@pos, 0.0, 3.0), health: 50_000)

    asleep_at = put_to_sleep(ctx.zone, player, mob)
    cast(ctx.zone, player, @relentless_strikes, mob, 2)

    eventually(fn -> 1 not in cc_states(ctx.zone, mob) end, 3_000, "still asleep after the hit")
    assert creature(ctx.zone, mob).entity.health < 50_000
    assert System.monotonic_time(:millisecond) - asleep_at < 4_000
  end

  test "a damage-over-time tick wakes a sleeping creature", ctx do
    player = enter_player(ctx.zone, 2, position: @pos, health: 100_000)
    mob = spawn_creature(ctx.world_id, ahead(@pos, 0.0, 3.0), health: 50_000)
    # The test DoT costs 10 Kinetic Energy.
    Instance.change_vital(ctx.zone, player, 6, 100)

    view(mob, zone_state(ctx.zone).player_info[player].connection)

    # The DoT first (no hit of its own; a tick every 1.5 s), then the Sleep (4 s): the next tick wakes it.
    cast(ctx.zone, player, {:spell4, @dot}, mob, 2)

    eventually(
      fn -> @dot in Enum.map(Map.values(Map.get(creature(ctx.zone, mob), :auras, %{})), & &1.spell4_id) end,
      3_000,
      "the DoT never landed"
    )

    # The client is told when the Sleep lands and when it goes (a tick may wake it before a poll sees it).
    flush_sent()
    cast(ctx.zone, player, {:spell4, @sleep}, mob, 3)
    slept_at = await_cc(mob, :server_entity_cc_state_set, 4_000)
    woke_at = await_cc(mob, :server_entity_cc_state_remove, 4_000)
    assert woke_at - slept_at < 3_000, "woke only when the Sleep ran out"
    assert creature(ctx.zone, mob).entity.health < 50_000
    assert_consistent(ctx.zone)
  end
end
