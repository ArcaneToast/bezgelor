defmodule BezgelorProtocol.Packets.World.ServerStoreOffersSplitTest do
  @moduledoc """
  The client drops a message over its size limit (131,070 bytes for a message without an entry
  in its size table, which ServerStoreOffers lacks; see the packet's comment), so the offer
  list goes out in packets of at most 20 groups and `limits().bytes` bytes.
  """
  use ExUnit.Case, async: true

  alias BezgelorProtocol.PacketWriter
  alias BezgelorProtocol.Packets.World.ServerStoreOffers

  @client_limit 131_070

  defp group(id, description \\ "") do
    %{
      id: id,
      name: "Offer #{id}",
      description: description,
      categories: [{31, id}],
      offers: [
        %{
          id: id,
          name: "Offer #{id}",
          price_premium: 5.0,
          price_alternative: 500.0,
          currency_data: [%{currency_id: 11, price: 5.0}, %{currency_id: 6, price: 500.0}],
          items: [%{account_item_id: id, amount: 1}]
        }
      ]
    }
  end

  defp size(packet) do
    {:ok, writer} = ServerStoreOffers.write(packet, PacketWriter.new())
    writer |> PacketWriter.to_binary() |> byte_size()
  end

  test "no groups is one empty packet" do
    assert [%ServerStoreOffers{offer_groups: []}] = ServerStoreOffers.split([])
  end

  test "20 groups at most per packet, in order, none lost" do
    groups = for id <- 1..45, do: group(id)
    packets = ServerStoreOffers.split(groups)

    assert Enum.map(packets, &length(&1.offer_groups)) == [20, 20, 5]
    assert Enum.flat_map(packets, & &1.offer_groups) == groups
  end

  test "a packet stays under the byte limit, a group over it gets a packet of its own" do
    big = String.duplicate("x", 20_000)
    groups = for id <- 1..6, do: group(id, big)
    packets = ServerStoreOffers.split(groups)

    # 20,000 characters are 40,000 bytes in UTF-16: one such group fills a packet
    assert Enum.map(packets, &length(&1.offer_groups)) == [1, 1, 1, 1, 1, 1]
    assert Enum.flat_map(packets, & &1.offer_groups) == groups

    huge = String.duplicate("y", 40_000)
    packets = ServerStoreOffers.split([group(1), group(2, huge), group(3)])
    assert Enum.map(packets, &length(&1.offer_groups)) == [1, 1, 1]
  end

  test "every packet is far under the client's limit" do
    groups = for id <- 1..500, do: group(id, String.duplicate("d", 300))

    for packet <- ServerStoreOffers.split(groups) do
      assert size(packet) <= ServerStoreOffers.limits().bytes + 4
      assert size(packet) < @client_limit
    end
  end

  test "the whole list in one packet is what the client dropped" do
    # 2,000 groups of a plain offer are over the client's limit when sent together.
    groups = for id <- 1..2_000, do: group(id, String.duplicate("d", 100))
    assert size(%ServerStoreOffers{offer_groups: groups}) > @client_limit
    assert Enum.all?(ServerStoreOffers.split(groups), &(size(&1) < @client_limit))
  end
end
