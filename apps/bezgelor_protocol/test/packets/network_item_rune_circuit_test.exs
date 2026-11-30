defmodule BezgelorProtocol.NetworkItemRuneCircuitTest do
  @moduledoc """
  The client keeps the rune slots of an armour or weapon item only when the item's circuit data
  counts as present, that is when the top byte of RandomCircuitData is at least 1 (the client's
  item initialiser at 0x14056a6f6 sets the count from that byte, and the merge at 0x140412900 clears
  the slot types of an item whose count is 0; docs/research/2026-11-30-rune-crash-circuit-count.md).
  A cleared block made the rune window list no runes and crashed the client on "add slot"
  (bez-x8q7, bez-78a2). So every rune-carrying armour and weapon is sent with that byte set, and
  nothing else about the circuit data changes.
  """
  use ExUnit.Case, async: true

  import Bitwise

  alias BezgelorProtocol.Packets.World.NetworkItem

  @present 1 <<< 56
  # Rune Rundown shoulders: Item2 family 1 (armour), a fixed Life socket.
  @rundown 84_804
  # An armour piece (family 1) and a weapon (family 2) with random slot types, and a family 26 item.
  @armour 66_464
  @weapon 80_565
  @family26 25_561

  defp stored(item_id, extra \\ %{}) do
    Map.merge(
      %{
        id: 9_000 + item_id,
        item_id: item_id,
        container_type: :bag,
        slot: 1,
        quantity: 1,
        charges: 0,
        durability: 100
      },
      extra
    )
  end

  test "armour and weapons with rune slots carry the circuit-present marker" do
    for id <- [@rundown, @armour, @weapon] do
      item = NetworkItem.from_db(stored(id))
      assert item.random_glyph_data != 0, "item #{id} should carry rune slot types"
      assert item.random_circuit_data == @present, "item #{id}"
      assert item.random_circuit_data >>> 56 >= 1
    end
  end

  test "the slot types and the glyph entries are unchanged by the marker" do
    item = NetworkItem.from_db(stored(@rundown))
    assert item.random_glyph_data == 6 <<< 7
    assert item.glyphs == [0]
  end

  test "other families need no marker: the client counts their circuit data as present already" do
    item = NetworkItem.from_db(stored(@family26))
    assert item.random_glyph_data != 0
    assert Map.get(item, :random_circuit_data, 0) == 0
  end

  test "an item without rune slots keeps its circuit data as it was" do
    # A plain item with no rune data: nothing is added.
    plain = NetworkItem.from_db(stored(7_311))
    refute Map.has_key?(plain, :random_glyph_data)
    assert Map.get(plain, :random_circuit_data, 0) == 0
  end

  test "crafted gear keeps its circuit properties and gains the marker" do
    circuit = %{"props" => [3, 4, 5, 6, 7], "apsp" => 50, "apsp_max" => 100, "mults" => [1.0], "core" => 12}
    item = NetworkItem.from_db(stored(@armour, %{circuit: circuit}))
    base = NetworkItem.circuit_fields(circuit).random_circuit_data

    assert item.random_circuit_data == Bitwise.bor(base, @present)
    assert (item.random_circuit_data &&& 0x00FF_FFFF_FFFF_FFFF) == base
  end
end
