defmodule BezgelorProtocol.Packets.World.ActionSetClientPacketsTest do
  @moduledoc """
  Readers for the Limited Action Set messages the client sends, built from the
  layouts of the client's own pack functions (decompiled `Msg_xxxx_*_pack`):
  fields are bit-packed with no byte alignment.
  """
  use ExUnit.Case, async: true
  @moduletag :no_client_data

  alias BezgelorProtocol.{PacketReader, PacketWriter}

  alias BezgelorProtocol.Packets.World.{
    ClientCommitAmpSpec,
    ClientNonSpellActionSetChanges,
    ClientRequestActionSetChanges,
    ClientRespecAmps,
    ClientSetSpec,
    ClientSetStance
  }

  defp bits(fields) do
    fields
    |> Enum.reduce(PacketWriter.new(), fn {value, width}, w -> PacketWriter.write_bits(w, value, width) end)
    |> PacketWriter.to_binary()
  end

  test "ClientSetSpec: 3 bits (0x0174)" do
    assert {:ok, %ClientSetSpec{spec_index: 2}, _} = ClientSetSpec.read(PacketReader.new(bits([{2, 3}])))
    assert {:error, _} = ClientSetSpec.read(PacketReader.new(<<>>))
  end

  test "ClientSetStance: 8 bits (0x016F)" do
    assert {:ok, %ClientSetStance{innate_index: 1}, _} = ClientSetStance.read(PacketReader.new(bits([{1, 8}])))
  end

  test "ClientRespecAmps: 3 + 3 + 32 bits (0x0151)" do
    payload = bits([{1, 3}, {2, 3}, {4242, 32}])

    assert {:ok, %ClientRespecAmps{spec_index: 1, respec_type: 2, value: 4242}, _} =
             ClientRespecAmps.read(PacketReader.new(payload))
  end

  test "ClientCommitAmpSpec: a 7 bit count, then 16 bits each (0x01A2)" do
    payload = bits([{3, 7}, {23, 16}, {24, 16}, {25, 16}])
    assert {:ok, %ClientCommitAmpSpec{amps: [23, 24, 25]}, _} = ClientCommitAmpSpec.read(PacketReader.new(payload))

    assert {:ok, %ClientCommitAmpSpec{amps: []}, _} = ClientCommitAmpSpec.read(PacketReader.new(bits([{0, 7}])))
    assert {:error, _} = ClientCommitAmpSpec.read(PacketReader.new(bits([{3, 7}, {23, 16}])))
  end

  test "ClientNonSpellActionSetChanges: 6 + 4 + 32 + 3 bits (0x016A)" do
    payload = bits([{13, 6}, {3, 4}, {26, 32}, {2, 3}])

    assert {:ok,
            %ClientNonSpellActionSetChanges{action_bar_index: 13, shortcut_type: 3, object_id: 26, spec_index: 2},
            _} = ClientNonSpellActionSetChanges.read(PacketReader.new(payload))
  end

  test "ClientRequestActionSetChanges: actions, set, tiers (18 + 8 bits), AMPs (0x00B1)" do
    payload =
      bits(
        [{3, 4}, {18309, 32}, {0, 32}, {38017, 32}, {1, 3}] ++
          [{2, 5}, {18309, 18}, {4, 8}, {38017, 18}, {1, 8}] ++
          [{2, 7}, {23, 16}, {24, 16}]
      )

    assert {:ok,
            %ClientRequestActionSetChanges{
              actions: [18309, 0, 38017],
              action_set_index: 1,
              action_tiers: [{18309, 4}, {38017, 1}],
              amps: [23, 24]
            }, _} = ClientRequestActionSetChanges.read(PacketReader.new(payload))
  end
end
