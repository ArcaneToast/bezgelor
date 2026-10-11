defmodule BezgelorProtocol.ClientOracle.InstancePacketsTest do
  @moduledoc """
  Instanced maps (F4): the instance family's server messages and the
  InstancePortal entity, checked against the client's parser (accepted whole,
  rejected when cut short, values found in the struct the client unpacked);
  the client messages' readers from their pack layouts.
  """
  use ExUnit.Case, async: true

  @moduletag :client_oracle

  alias BezgelorProtocol.{ClientOracle, PacketWriter}

  alias BezgelorProtocol.Packets.World.{
    ClientInstance,
    ServerEntityCreate,
    ServerHideInstanceGameModeDialog,
    ServerInstanceResetFailed,
    ServerInstanceResetResult,
    ServerInstanceSettings,
    ServerPendingWorldRemoval,
    ServerPendingWorldRemovalCancel,
    ServerRaidInfoResponse,
    ServerShowInstanceGameModeDialog
  }

  defp cut(payload), do: binary_part(payload, 0, byte_size(payload) - 1)

  defp check(packet) do
    module = packet.__struct__
    payload = ClientOracle.encode(module, packet)
    assert :ok = ClientOracle.accepts?(module.opcode(), payload), "#{inspect(module)} rejected"
    if byte_size(payload) > 0, do: assert({:error, _} = ClientOracle.accepts?(module.opcode(), cut(payload)))
    {:ok, %{struct: struct}} = ClientOracle.unpack(module.opcode(), payload)
    {payload, struct || ""}
  end

  defp hex32(n), do: <<n::little-32>> |> Base.encode16(case: :lower)

  test "ServerInstanceSettings (0x00F1): veteran, prime 3, level scaling" do
    {payload, _struct} =
      check(%ServerInstanceSettings{difficulty: 1, prime_level: 3, flags: 1, client_entity_send_update_interval: 125})

    # 2 + 32 + 8 + 32 bits
    assert byte_size(payload) == 10
  end

  test "ServerShowInstanceGameModeDialog (0x0164): a dungeon portal, both difficulties, prime levels" do
    {payload, struct} =
      check(%ServerShowInstanceGameModeDialog{
        instance_portal_unit_id: 0x0102_0304,
        difficulty: 3,
        parameters: 0x201,
        existing_difficulty: 2,
        max_prime_level_world: 15,
        max_prime_level_group: 15,
        scaling_level: 20,
        existing_scaling: false,
        existing_prime_level: 0,
        is_raid: false,
        prime_allowed: true
      })

    # 82 bits
    assert byte_size(payload) == 11
    assert String.contains?(struct, hex32(0x0102_0304))
  end

  test "ServerShowInstanceGameModeDialog: a raid with an existing veteran instance" do
    check(%ServerShowInstanceGameModeDialog{
      instance_portal_unit_id: 7,
      difficulty: 2,
      parameters: 1,
      existing_difficulty: 1,
      existing_scaling: true,
      existing_prime_level: 4,
      is_raid: true
    })
  end

  test "ServerHideInstanceGameModeDialog (0x00D3) carries the u32 the client reads" do
    {payload, _} = check(%ServerHideInstanceGameModeDialog{})
    assert byte_size(payload) == 4
    assert {:error, _} = ClientOracle.accepts?(:server_hide_instance_game_mode_dialog, <<>>)
  end

  test "ServerInstanceResetResult (0x0155): world and success" do
    {payload, _} = check(%ServerInstanceResetResult{world_id: 382, success: true})
    assert byte_size(payload) == 2
    check(%ServerInstanceResetResult{world_id: 0, success: false})
  end

  test "ServerInstanceResetFailed (0x0154) carries the u32 the client reads" do
    {payload, _} = check(%ServerInstanceResetFailed{})
    assert byte_size(payload) == 4
  end

  test "ServerPendingWorldRemoval (0x0689): reason GroupMembership" do
    {payload, _} = check(%ServerPendingWorldRemoval{reason: 0})
    assert payload == <<0>>
    check(%ServerPendingWorldRemoval{reason: 3})
  end

  test "ServerPendingWorldRemovalCancel (0x0688) has no fields" do
    payload = ClientOracle.encode(ServerPendingWorldRemovalCancel, %ServerPendingWorldRemovalCancel{})
    assert payload == <<>>
    assert {:ok, %{consumed_bits: 0}} = ClientOracle.unpack(:server_pending_world_removal_cancel, payload)
  end

  describe "ServerRaidInfoResponse (0x071A)" do
    test "no lockouts" do
      {payload, _} = check(%ServerRaidInfoResponse{raids: []})
      assert payload == <<0, 0, 0, 0>>
    end

    test "two lockouts" do
      {payload, struct} =
        check(%ServerRaidInfoResponse{
          raids: [
            %{saved_instance_id: 42, world_id: 1462, date_expire_utc: 1_792_058_400, days_until_expire: 2.9, prime_level: 0},
            %{saved_instance_id: 0x1_0000_0001, world_id: 1333, date_expire_utc: 1_792_058_400, days_until_expire: 0.5, prime_level: 5}
          ]
        })

      # 32 + 2 * 207 bits
      assert byte_size(payload) == 56
      assert is_binary(struct)
    end
  end

  test "ServerEntityCreate: an InstancePortal entity (type 14, Stormtalon's Lair's entrance)" do
    creature = %{
      entity: %BezgelorCore.Entity{guid: 0x0400_0001, type: :creature, creature_id: 23_700, position: {5597.29, -997.71, -1787.27}, health: 1, max_health: 1, level: 1},
      template: %BezgelorCore.CreatureTemplate{id: 23_700, name: "Stormtalon's Lair", level: 1, max_health: 1, display_info: 0},
      spawn_def: %{creature_id: 23_700, entity_type: 14, display_info: 0, rotation: [-0.58, 0.0, 0.0], position: [5597.29, -997.71, -1787.27]}
    }

    packet = ServerEntityCreate.from_creature(creature)
    assert packet.entity_type == ServerEntityCreate.instance_portal_type()
    assert packet.stats == []
    check(packet)
  end

  describe "client messages" do
    test "ClientSetInstanceSettings (0x0163): portal, difficulty, prime level, rally" do
      payload =
        PacketWriter.new()
        |> PacketWriter.write_bits(0x0400_0001, 32)
        |> PacketWriter.write_bits(1, 2)
        |> PacketWriter.write_bits(7, 8)
        |> PacketWriter.write_bits(1, 11)
        |> PacketWriter.flush_bits()
        |> PacketWriter.to_binary()

      assert {:ok, %{instance_portal_unit_id: 0x0400_0001, difficulty: 1, prime_level: 7, rally: 1}} =
               ClientInstance.read(:client_set_instance_settings, payload)

      assert {:error, _} = ClientInstance.read(:client_set_instance_settings, <<1, 2, 3>>)
    end

    test "ClientClosedInstanceSettings (0x00D2) and ClientResetSingleInstance (0x0153): the portal unit" do
      for opcode <- [:client_closed_instance_settings, :client_reset_single_instance] do
        assert {:ok, %{instance_portal_unit_id: 99}} = ClientInstance.read(opcode, <<99::little-32>>)
      end
    end

    test "the empty ones" do
      for opcode <- [:client_leave_pending_removal_instance, :client_raid_info_request, :client_reset_instances] do
        assert {:ok, %{}} = ClientInstance.read(opcode, <<>>)
      end
    end
  end
end
