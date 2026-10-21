defmodule BezgelorProtocol.ClientOracle.ClientCastPacketsTest do
  @moduledoc """
  The client->server casts that carry a ground point, written by the client's own pack functions
  (`ClientOracle.pack/2`) and read by our readers.
  """
  use ExUnit.Case, async: true

  @moduletag :client_oracle

  alias BezgelorProtocol.ClientOracle
  alias BezgelorProtocol.Handler.CastSpellHandler
  alias BezgelorProtocol.PacketReader
  alias BezgelorProtocol.Packets.World.ClientCastObjectiveAbility

  # Fear Fetish Mojo, placed 12 m from a player at (4106.0, -683.9, -5235.0).
  @point {4118.0, -683.5, -5235.25}

  # The struct 0x140093f80 packs: +0 client cast id, +4 Spell4 id (18 bits sent), +8 target unit,
  # +0xC position (0x1400a89e0: three floats).
  test "ClientCastObjectiveAbility: the client's 178 bits read back with the ground point" do
    {x, y, z} = @point

    struct =
      <<9::little-32, 34_610::little-32, 0::little-32, x::little-float-32, y::little-float-32,
        z::little-float-32>>

    assert {:ok, payload, 178} = ClientOracle.pack(:client_cast_objective_ability, struct)
    # The dev server's log: "Recv: ClientCastObjectiveAbility (23 bytes)".
    assert byte_size(payload) == 23

    assert {:ok,
            %ClientCastObjectiveAbility{
              client_cast_id: 9,
              spell4_id: 34_610,
              target_unit_id: 0,
              position: position
            }, _} =
             ClientCastObjectiveAbility.read(PacketReader.new(payload))

    assert position == @point
  end

  # The struct 0x140093950 packs: +0 client cast id, +4 bag index (16 bits sent), +8 position.
  test "ClientMoveToCast: the client's bytes read back with the bag index and the ground point" do
    {x, y, z} = @point

    struct =
      <<7::little-32, 3::little-32, x::little-float-32, y::little-float-32, z::little-float-32>>

    assert {:ok, payload, 144} = ClientOracle.pack(:client_move_to_cast, struct)

    assert {:ok,
            %{
              client_cast_id: 7,
              bag_index: 3,
              target_id: 0,
              button_pressed: true,
              ground_position: @point
            }} =
             CastSpellHandler.read(:client_move_to_cast, payload)
  end
end
