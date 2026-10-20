defmodule BezgelorWorld.Spell.TurnInPlaceZoneTest do
  @moduledoc """
  A player who turns without moving faces where it turned (bez-vnq, bez-j29).

  The client sends only the entity commands whose value changed since its last
  packet (WildStar64.exe 0x140799e80 drops a command equal to the last one sent in
  its group), so a turn on the spot is a ClientEntityCommand with SetRotation and no
  SetPosition. Such a packet used to be ignored: the zone kept the old yaw and a
  Medic's Discharge (a long cone) missed a creature 6 m in front of the player
  until the player moved. `SetRotationFaceUnit` (0x14046bb00: the client faces a
  unit and sends no SetRotation while it does) resolves to the yaw towards that unit.
  """
  use BezgelorDb.DataCase

  import BezgelorWorld.CombatCase
  import ExUnit.CaptureLog

  alias BezgelorProtocol.Handler.EntityCommandHandler
  alias BezgelorProtocol.PacketWriter
  alias BezgelorWorld.Zone.Instance

  require Logger

  @pos {1000.0, 10.0, 1000.0}
  # The Medic's Discharge (Spell4Base 38201): a channel whose pulses (58832) hit a
  # long cone, 1 to 15 m, 50 degrees (TelegraphDamage 2462).
  @discharge 38_201

  @moduletag timeout: 120_000

  setup do
    {zone, world_id} = start_zone(970_000)
    previous = Logger.level()
    on_exit(fn -> Logger.configure(level: previous) end)
    {:ok, zone: zone, world_id: world_id}
  end

  defp vec3(w, {x, y, z}),
    do:
      w
      |> PacketWriter.write_float32(x)
      |> PacketWriter.write_float32(y)
      |> PacketWriter.write_float32(z)

  # SetTime + SetRotation: a turn on the spot as the client sends it (26 bytes).
  defp turn_payload(yaw) do
    PacketWriter.new()
    |> PacketWriter.write_uint32(1)
    |> PacketWriter.write_uint32(2)
    |> PacketWriter.write_bits(0, 5)
    |> PacketWriter.write_uint32(1)
    |> PacketWriter.write_bits(14, 5)
    |> vec3({yaw, 0.0, 0.0})
    |> PacketWriter.write_bits(0, 1)
    |> PacketWriter.flush_bits()
    |> PacketWriter.to_binary()
  end

  # SetTime + SetPosition (a move with no new facing).
  defp move_payload(position) do
    PacketWriter.new()
    |> PacketWriter.write_uint32(1)
    |> PacketWriter.write_uint32(2)
    |> PacketWriter.write_bits(0, 5)
    |> PacketWriter.write_uint32(1)
    |> PacketWriter.write_bits(2, 5)
    |> vec3(position)
    |> PacketWriter.write_bits(0, 1)
    |> PacketWriter.flush_bits()
    |> PacketWriter.to_binary()
  end

  # The connection's state as the world handlers see it.
  defp connection_state({world_id, instance}, guid, position, yaw) do
    %{
      session_data: %{
        world_id: world_id,
        instance_id: instance,
        entity_guid: guid,
        entity: %BezgelorCore.Entity{
          guid: guid,
          type: :player,
          position: position,
          rotation: {yaw, 0.0, 0.0}
        }
      }
    }
  end

  defp yaw(zone, guid), do: elem(player(zone, guid).rotation, 0)

  test "a rotation-only entity command turns the player in the zone; its position stays", ctx do
    guid = enter_player(ctx.zone, 1, position: @pos, yaw: 0.0)
    state = connection_state(ctx.zone, guid, @pos, 0.0)

    {:ok, state} = EntityCommandHandler.handle(turn_payload(2.0), state)

    eventually(
      fn -> abs(yaw(ctx.zone, guid) - 2.0) < 1.0e-6 end,
      2_000,
      "the zone kept the old yaw"
    )

    assert player(ctx.zone, guid).position == @pos
    # The connection's own copy turned too.
    assert state.session_data.entity.rotation == {2.0, 0.0, 0.0}
    assert state.session_data.entity.position == @pos
  end

  test "Discharge misses a creature behind the player, and hits it after a turn on the spot",
       ctx do
    Logger.configure(level: :debug)
    # Facing away (yaw pi) from a creature 6 m along yaw 0.
    guid = enter_player(ctx.zone, 2, class: 4, position: @pos, yaw: :math.pi(), health: 100_000)
    creature = spawn_creature(ctx.world_id, ahead(@pos, 0.0, 6.0), health: 100_000)
    health = fn -> creature(ctx.zone, creature).entity.health end

    log =
      capture_log([level: :debug], fn ->
        cast(ctx.zone, guid, @discharge, guid, 1)
        Process.sleep(1_800)
      end)

    Logger.configure(level: :warning)

    assert health.() == 100_000, "the cone hit a creature behind the player"

    # The zero-target line says where the caster faced and where the creature was.
    assert log =~ "spell4 58832 selected no target"
    assert log =~ "caster at (1000.0, 10.0, 1000.0) yaw 3.1"
    assert log =~ ~r/nearest hostile #{creature} at 6\.0 m, -?180\.0 deg off facing/

    # The client turns to face the creature without moving: SetRotation, no SetPosition.
    state = connection_state(ctx.zone, guid, @pos, :math.pi())
    {:ok, _state} = EntityCommandHandler.handle(turn_payload(0.0), state)

    eventually(
      fn -> abs(yaw(ctx.zone, guid)) < 1.0e-6 end,
      2_000,
      "the turn didn't reach the zone"
    )

    cast(ctx.zone, guid, @discharge, guid, 2)
    eventually(fn -> health.() < 100_000 end, 4_000, "Discharge missed after the turn")
    assert player(ctx.zone, guid).position == @pos
  end

  test "SetRotationFaceUnit faces the unit, and keeps facing it when the player moves", ctx do
    guid = enter_player(ctx.zone, 3, position: @pos, yaw: :math.pi())
    creature = spawn_creature(ctx.world_id, ahead(@pos, 0.0, 6.0), health: 100_000)

    Instance.player_turned(ctx.zone, guid, {:face_unit, creature})
    eventually(fn -> abs(yaw(ctx.zone, guid)) < 1.0e-3 end, 2_000, "not facing the unit")
    assert player(ctx.zone, guid).position == @pos

    # A step to the side with no SetRotation: still facing the creature.
    {x, y, z} = @pos
    side = {x + 6.0, y, z}
    state = connection_state(ctx.zone, guid, @pos, 0.0)
    {:ok, _state} = EntityCommandHandler.handle(move_payload(side), state)
    {cx, _, cz} = creature(ctx.zone, creature).entity.position
    want = BezgelorCore.Telegraph.angle_to(side, {cx, y, cz})

    eventually(
      fn -> abs(yaw(ctx.zone, guid) - want) < 1.0e-3 end,
      2_000,
      "the lock didn't follow the move"
    )

    # A SetRotation ends the lock.
    {:ok, _state} = EntityCommandHandler.handle(turn_payload(1.0), state)
    eventually(fn -> abs(yaw(ctx.zone, guid) - 1.0) < 1.0e-6 end)
    {:ok, _state} = EntityCommandHandler.handle(move_payload(@pos), state)
    eventually(fn -> player(ctx.zone, guid).position == @pos end)
    assert abs(yaw(ctx.zone, guid) - 1.0) < 1.0e-6
  end
end
