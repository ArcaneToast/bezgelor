defmodule BezgelorProtocol.ClientOracle.ItemRuneUpdateTest do
  @moduledoc """
  ServerItemRuneUpdate (0x056D) checked against the client's parser: accepted whole, rejected when
  cut short. The layout (item guid u64, RandomGlyphData u32, 4 bits and that many u32 runes) was
  read from the client's unpack function 0x1400a3e40.
  """
  use ExUnit.Case, async: true

  @moduletag :client_oracle

  alias BezgelorProtocol.ClientOracle
  alias BezgelorProtocol.Packets.World.ServerItemRuneUpdate

  defp cut(payload), do: binary_part(payload, 0, byte_size(payload) - 1)

  test "an item with two rune slots, one rune installed" do
    payload =
      ClientOracle.encode(ServerItemRuneUpdate, %ServerItemRuneUpdate{
        item_guid: 859,
        random_glyph_data: 6 * 128 + 5 * 1024 + 8,
        glyphs: [78_250, 0]
      })

    assert :ok = ClientOracle.accepts?(:server_item_rune_update, payload)
    assert {:error, _} = ClientOracle.accepts?(:server_item_rune_update, cut(payload))
    # 64 + 32 + 4 + 2 * 32 bits
    assert byte_size(payload) == 21
  end

  test "an item with no rune installed carries the guid and the glyph data only" do
    payload =
      ClientOracle.encode(ServerItemRuneUpdate, %ServerItemRuneUpdate{
        item_guid: 1,
        random_glyph_data: 0,
        glyphs: []
      })

    assert :ok = ClientOracle.accepts?(:server_item_rune_update, payload)
    assert byte_size(payload) == 13
  end
end
