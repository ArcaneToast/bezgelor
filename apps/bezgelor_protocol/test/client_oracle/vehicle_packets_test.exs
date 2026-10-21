defmodule BezgelorProtocol.ClientOracle.VehiclePacketsTest do
  @moduledoc """
  A world vehicle (the Exile Stinger of "Pack Your Bags", Creature2 20169, CreationTypeEnum 9,
  UnitVehicle 288) as the creature view creates it: EntityType 9 or 3 with the client's Vehicle
  model, which the client needs to offer its "Vehicle" activation (BezgelorWorld.Zone.VehicleSeats).
  Checked against the client's parser.
  """
  use ExUnit.Case, async: true

  @moduletag :client_oracle

  alias BezgelorCore.Entity
  alias BezgelorProtocol.{ClientOracle, PacketReader}
  alias BezgelorProtocol.Packets.World.ServerEntityCreate

  @stinger 0x4000_6A3B
  @player 0x2000_0001

  defp cut(payload), do: binary_part(payload, 0, byte_size(payload) - 1)

  defp stinger(entity_type, passengers \\ []) do
    %{
      entity: %Entity{
        guid: @stinger,
        type: :creature,
        name: "Exile Stinger",
        display_info: 23_984,
        faction: 171,
        level: 14,
        position: {4619.56, -846.473, -2291.065},
        rotation: {0.0, 0.0, 0.0},
        creature_id: 20_169,
        health: 3192,
        max_health: 3192
      },
      template: %{id: 20_169, display_info: 23_984, max_health: 3192, level: 14},
      spawn_def: %{entity_type: entity_type, unit_vehicle_id: 288, faction1: 171, faction2: 171},
      passengers: passengers
    }
  end

  defp whole(payload) do
    assert :ok = ClientOracle.accepts?(:server_entity_create, payload)
    assert {:error, _} = ClientOracle.accepts?(:server_entity_create, cut(payload))
    assert {:ok, %{consumed_bits: bits}} = ClientOracle.unpack(:server_entity_create, payload)
    assert bits > byte_size(payload) * 8 - 8
  end

  defp model(payload) do
    <<guid::little-32, rest::bitstring>> = payload
    reader = PacketReader.new(rest)
    {:ok, type, reader} = PacketReader.read_bits(reader, 6)
    {:ok, creature, reader} = PacketReader.read_bits(reader, 18)
    {:ok, vehicle, reader} = PacketReader.read_bits(reader, 14)
    {:ok, count, _} = PacketReader.read_bits(reader, 3)
    {guid, type, creature, vehicle, count}
  end

  for type <- [9, 3] do
    test "EntityType #{type}: creature, UnitVehicle and no passengers" do
      payload =
        ClientOracle.encode(
          ServerEntityCreate,
          ServerEntityCreate.from_creature(stinger(unquote(type)))
        )

      assert {@stinger, unquote(type), 20_169, 288, 0} = model(payload)
      whole(payload)
    end
  end

  test "with its pilot, as a later viewer sees it" do
    payload =
      ClientOracle.encode(
        ServerEntityCreate,
        ServerEntityCreate.from_creature(
          stinger(9, [%{seat_type: 0, seat_position: 0, unit_id: @player}])
        )
      )

    assert {@stinger, 9, 20_169, 288, 1} = model(payload)
    whole(payload)
  end

  test "a vehicle spawn without a UnitVehicle is a plain unit" do
    state = put_in(stinger(9).spawn_def.unit_vehicle_id, 0)
    assert %{entity_type: 0} = ServerEntityCreate.from_creature(state)
  end
end
