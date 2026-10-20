defmodule BezgelorWorld.Spell.StationaryCastZoneTest do
  @moduledoc """
  A stationary cast pressed while moving goes off (bez-vzd, the owner's call).

  Discharge's pulse spell 58832 is a channel interrupted by movement (Spell4Casting
  propertyFlags 0x4000042 has 0x40, the tooltip's "Stationary"), pulsing at 410, 820
  and 1230 ms. Movement in the first `stationary_cast_grace_ms` (1000) of the cast
  doesn't cancel it, nor does drift within `stationary_cast_drift_m` (1.0 m) of where
  the player stood when the grace ended. Moving further cancels it
  (`BezgelorWorld.Spell.CombatEntryCastZoneTest`).
  """
  use BezgelorDb.DataCase

  import BezgelorWorld.CombatCase

  alias BezgelorProtocol.PacketReader

  @pos {1000.0, 10.0, 1000.0}
  @discharge 38_201
  @pulse 58_832

  @moduletag timeout: 120_000

  setup do
    {zone, _world_id} = start_zone(976_000)
    {:ok, zone: zone}
  end

  # The pulse cast Discharge started, and when (the zone's monotonic clock, the test's own).
  defp pulse_cast(zone, guid) do
    {id, cast} =
      Enum.find(zone_state(zone).player_info[guid].caster.pending, fn {_id, cast} ->
        cast.spell4.id == @pulse
      end)

    {id, cast.started_at}
  end

  defp cast_id(data), do: data |> PacketReader.new() |> PacketReader.read_uint32() |> elem(1)

  defp count(packets, opcode, id),
    do: Enum.count(packets, fn {op, data} -> op == opcode and cast_id(data) == id end)

  test "moving 300 ms after pressing Discharge doesn't cancel it, and it pulses all its pulses",
       ctx do
    guid = enter_player(ctx.zone, 1, class: 4, position: @pos, health: 100_000)
    {x, y, z} = @pos
    flush_sent()

    cast(ctx.zone, guid, @discharge, guid, 1)
    {id, _started} = pulse_cast(ctx.zone, guid)

    # Still running when it pressed: 0.7 m a packet, every 100 ms, up to 300 ms in.
    for n <- 1..3 do
      Process.sleep(100)
      move(ctx.zone, guid, {x + n * 0.7, y, z})
    end

    packets = collect(1_600, 1)
    assert count(packets, :server_spell_interrupted1, id) == 0
    assert count(packets, :server_spell_go, id) == 3
  end

  test "after the grace, a 0.5 m drift doesn't cancel Discharge", ctx do
    guid = enter_player(ctx.zone, 2, class: 4, position: @pos, health: 100_000)
    {x, y, z} = @pos
    flush_sent()

    cast(ctx.zone, guid, @discharge, guid, 1)
    {id, started} = pulse_cast(ctx.zone, guid)

    # Past the 1000 ms grace, before the last pulse (1230 ms).
    Process.sleep(max(started + 1_020 - System.monotonic_time(:millisecond), 0))
    move(ctx.zone, guid, {x + 0.3, y, z + 0.4})

    packets = collect(800, 2)
    assert count(packets, :server_spell_interrupted1, id) == 0
    assert count(packets, :server_spell_go, id) == 3
  end
end
