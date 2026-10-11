defmodule BezgelorProtocol.ClientOracle.AuraPacketsTest do
  @moduledoc "Crowd-control and buff packets, checked against the client's parser."
  use ExUnit.Case, async: true

  @moduletag :client_oracle

  alias BezgelorProtocol.ClientOracle

  alias BezgelorProtocol.Packets.World.{
    ServerEntityCCStateRemove,
    ServerEntityCCStateSet,
    ServerSpellBuffRemove
  }

  defp check(opcode, module, packet) do
    payload = ClientOracle.encode(module, packet)
    assert :ok = ClientOracle.accepts?(opcode, payload)
    assert {:error, _} = ClientOracle.accepts?(opcode, binary_part(payload, 0, byte_size(payload) - 1))
  end

  test "ServerEntityCCStateSet (Knockdown)" do
    check(:server_entity_cc_state_set, ServerEntityCCStateSet, %ServerEntityCCStateSet{
      unit_id: 0x4000_0001,
      cc_type: 8,
      spell_effect_unique_id: 77
    })
  end

  test "ServerEntityCCStateRemove" do
    check(:server_entity_cc_state_remove, ServerEntityCCStateRemove, %ServerEntityCCStateRemove{
      unit_id: 0x4000_0001,
      cc_type: 8,
      spell_cast_unique_id: 12,
      spell_effect_unique_id: 77
    })
  end

  test "ServerSpellBuffRemove" do
    check(:server_spell_buff_remove, ServerSpellBuffRemove, %ServerSpellBuffRemove{
      server_unique_id: 12,
      targets: [0x4000_0001, 0x2000_0001]
    })
  end
end
