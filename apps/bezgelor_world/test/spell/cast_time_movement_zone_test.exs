defmodule BezgelorWorld.Spell.CastTimeMovementZoneTest do
  @moduledoc """
  A cast-time spell pressed while still moving goes off (bez-i8x, the owner's direction).

  Call of the Guardian (spell 34493, quest 6672's Summoning Witchgiant) is a 2 s Normal
  cast. Pressed while running, the movement packet of the player's own stopping came
  about 100 ms in and cancelled it, so it took two presses. The client neither refuses
  nor stops such a press: it sends the cast and keeps moving, and only the server cancels
  for movement. Cast-time casts now have the stationary channels' grace
  (`stationary_cast_grace_ms`, 1000) and drift (`stationary_cast_drift_m`, 1.0 m); real
  movement after the grace still cancels them. The channels themselves are pinned in
  `BezgelorWorld.Spell.StationaryCastZoneTest`.
  """
  use BezgelorDb.DataCase

  import BezgelorWorld.CombatCase

  alias BezgelorProtocol.PacketReader

  @pos {1000.0, 10.0, 1000.0}
  @call_of_the_guardian 34_493

  @moduletag timeout: 120_000

  setup do
    {zone, _world_id} = start_zone(977_000)
    {:ok, zone: zone}
  end

  defp pending_cast(zone, guid) do
    {id, cast} =
      Enum.find(zone_state(zone).player_info[guid].caster.pending, fn {_id, cast} ->
        cast.spell4.id == @call_of_the_guardian
      end)

    {id, cast}
  end

  defp cast_id(data), do: data |> PacketReader.new() |> PacketReader.read_uint32() |> elem(1)

  defp count(packets, opcode, id),
    do: Enum.count(packets, fn {op, data} -> op == opcode and cast_id(data) == id end)

  test "the real spell is a 2 s Normal cast" do
    {:ok, spell} = BezgelorData.get_spell(@call_of_the_guardian)
    assert spell.cast_time == 2_000
    assert BezgelorWorld.Spell.CastMethod.of(spell) == BezgelorWorld.Spell.CastMethod.normal()
  end

  test "a 2 s cast with a movement packet 100 ms after the press isn't cancelled, and fires",
       ctx do
    guid = enter_player(ctx.zone, 1, position: @pos, health: 100_000)
    {x, y, z} = @pos
    flush_sent()

    cast(ctx.zone, guid, {:spell4, @call_of_the_guardian}, guid, 1)
    {id, cast} = pending_cast(ctx.zone, guid)
    assert cast.spell4.cast_time == 2_000

    # The player's stop, still drifting: 0.7 m at 100 ms, 0.3 m more at 200 ms.
    Process.sleep(100)
    move(ctx.zone, guid, {x + 0.7, y, z})
    Process.sleep(100)
    move(ctx.zone, guid, {x + 1.0, y, z})

    packets = collect(2_400, 1)
    assert count(packets, :server_spell_interrupted1, id) == 0
    assert count(packets, :server_spell_go, id) == 1
  end

  test "a real 3 m move at 1 s cancels it (CasterMovement)", ctx do
    guid = enter_player(ctx.zone, 2, position: @pos, health: 100_000)
    {x, y, z} = @pos
    flush_sent()

    cast(ctx.zone, guid, {:spell4, @call_of_the_guardian}, guid, 1)
    {id, cast} = pending_cast(ctx.zone, guid)

    Process.sleep(max(cast.started_at + 1_020 - System.monotonic_time(:millisecond), 0))
    move(ctx.zone, guid, {x + 3.0, y, z})

    packets = collect(1_600, 2)

    assert [result] =
             for({:server_spell_interrupted1, data} <- packets, cast_id(data) == id, do: interrupt_result(data))

    assert result == 0x22
    assert count(packets, :server_spell_go, id) == 0
  end

  defp interrupt_result(data) do
    {:ok, _id, r} = data |> PacketReader.new() |> PacketReader.read_uint32()
    {:ok, result, _} = PacketReader.read_bits(r, 9)
    result
  end
end
