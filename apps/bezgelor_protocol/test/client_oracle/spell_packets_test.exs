defmodule BezgelorProtocol.ClientOracle.SpellPacketsTest do
  @moduledoc "Cast loop packets (M3), checked against the client's parser."
  use ExUnit.Case, async: true

  @moduletag :client_oracle

  alias BezgelorProtocol.ClientOracle

  alias BezgelorProtocol.Packets.World.{
    ServerSpellCastResult,
    ServerSpellCooldownStart,
    ServerSpellFinish,
    ServerSpellGo,
    ServerSpellInterrupted1,
    ServerSpellStart,
    ServerSpellThresholdClear,
    ServerSpellThresholdStart,
    ServerSpellThresholdUpdate
  }

  @caster 0x2000_0001
  @pos {4106.0, -683.9, -5235.0}
  @initial [%{unit_id: @caster, position: @pos, yaw: 1.25}]
  @telegraph [%{telegraph_id: 1234, attached_unit_id: @caster, position: @pos, yaw: 1.25}]

  defp accepts(opcode, module, packet),
    do: ClientOracle.accepts?(opcode, ClientOracle.encode(module, packet))

  test "ServerSpellCastResult" do
    assert :ok =
             accepts(:server_spell_cast_result, ServerSpellCastResult, %ServerSpellCastResult{
               client_spell_cast_unique_id: 7,
               spell4_id: 58524,
               cast_result: 0x16
             })
  end

  test "ServerSpellStart without and with a telegraph" do
    for telegraphs <- [[], @telegraph] do
      packet = %ServerSpellStart{
        server_unique_id: 42,
        spell4_id: 58524,
        caster_id: @caster,
        primary_target_id: @caster,
        field_position: @pos,
        yaw: 1.25,
        initial_positions: @initial,
        telegraph_positions: telegraphs
      }

      assert :ok = accepts(:server_spell_start, ServerSpellStart, packet)
    end
  end

  test "ServerSpellGo" do
    packet = %ServerSpellGo{
      server_unique_id: 42,
      primary_destination: @pos,
      initial_positions: @initial,
      telegraph_positions: @telegraph
    }

    assert :ok = accepts(:server_spell_go, ServerSpellGo, packet)
  end

  test "ServerSpellCooldownStart" do
    assert :ok =
             accepts(
               :server_spell_cooldown_start,
               ServerSpellCooldownStart,
               %ServerSpellCooldownStart{
                 spell4_id: 58524,
                 time_remaining_ms: 8000
               }
             )
  end

  test "ServerSpellFinish" do
    assert :ok =
             accepts(:server_spell_finish, ServerSpellFinish, %ServerSpellFinish{
               server_unique_id: 42
             })
  end

  test "ServerSpellInterrupted1" do
    assert :ok =
             accepts(
               :server_spell_interrupted1,
               ServerSpellInterrupted1,
               %ServerSpellInterrupted1{
                 server_unique_id: 42,
                 cast_result: 0x16,
                 cancel_cast: true
               }
             )
  end
  test "threshold packets (multi-tap spells)" do
    assert :ok =
             accepts(:server_spell_threshold_start, ServerSpellThresholdStart, %ServerSpellThresholdStart{
               spell4_id: 32078,
               root_spell4_id: 32078,
               server_unique_id: 42
             })

    assert :ok =
             accepts(
               :server_spell_threshold_update,
               ServerSpellThresholdUpdate,
               %ServerSpellThresholdUpdate{spell4_id: 32078, current_threshold: 1}
             )

    assert :ok =
             accepts(
               :server_spell_threshold_clear,
               ServerSpellThresholdClear,
               %ServerSpellThresholdClear{spell4_id: 32078, process_cooldown: true}
             )

    # A truncated update (no CurrentThreshold byte) is rejected.
    assert {:error, _} =
             ClientOracle.accepts?(:server_spell_threshold_update, <<0x4E, 0x7D, 0x00>>)
  end
end
