defmodule BezgelorWorld.Storefront.OracleTest do
  @moduledoc """
  The catalog packets built from the real tables, checked against the client's parser. The
  offer list is many packets (the client drops a message over 131,070 bytes), each well inside
  the oracle's emulation budget, so all of them are checked.
  """
  use BezgelorDb.DataCase

  @moduletag :client_oracle

  # What the client allows a message without an entry in its size table (0x140335ec0).
  @client_message_limit 131_070

  alias BezgelorProtocol.ClientOracle
  alias BezgelorProtocol.Packets.World.{ServerStoreCategories, ServerStoreOffers}
  alias BezgelorWorld.Storefront

  test "the categories of the designed catalog" do
    [%ServerStoreCategories{} = categories | _] = Storefront.catalog_packets()
    payload = ClientOracle.encode(ServerStoreCategories, categories)
    assert :ok = ClientOracle.accepts?(:server_store_categories, payload)
    assert {:error, _} =
             ClientOracle.accepts?(
               :server_store_categories,
               binary_part(payload, 0, byte_size(payload) - 4)
             )
  end

  test "every packet of the offer list, in paid and in free mode" do
    for mode <- [:paid, :free] do
      BezgelorWorld.Storefront.Mode.put(mode)
      packets = for %ServerStoreOffers{} = p <- Storefront.catalog_packets(), do: p
      assert length(packets) > 50

      # The client's own reader takes every packet whole and reads every group in it.
      for packet <- packets do
        payload = ClientOracle.encode(ServerStoreOffers, packet)
        assert :ok = ClientOracle.accepts?(:server_store_offers, payload)
        assert byte_size(payload) < @client_message_limit
      end

      assert packets |> Enum.map(&length(&1.offer_groups)) |> Enum.sum() == Storefront.active_count()
    end

    BezgelorWorld.Storefront.Mode.put(:paid)
  end
end
