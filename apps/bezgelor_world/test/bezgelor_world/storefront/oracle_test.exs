defmodule BezgelorWorld.Storefront.OracleTest do
  @moduledoc """
  The catalog packets built from the real tables, checked against the client's parser. The
  whole offer list is longer than the oracle's emulation budget (10 million instructions), so
  slices of it are checked: the first groups, a window of the middle and the last.
  """
  use BezgelorDb.DataCase

  @moduletag :client_oracle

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

  test "slices of the offer list, in paid and in free mode" do
    for mode <- [:paid, :free] do
      BezgelorWorld.Storefront.Mode.put(mode)
      [_, %ServerStoreOffers{offer_groups: groups}, _] = Storefront.catalog_packets()

      slices = [Enum.take(groups, 15), groups |> Enum.drop(div(length(groups), 2)) |> Enum.take(15), Enum.take(groups, -15)]

      for slice <- slices do
        payload = ClientOracle.encode(ServerStoreOffers, %ServerStoreOffers{offer_groups: slice})
        assert :ok = ClientOracle.accepts?(:server_store_offers, payload)
      end
    end

    BezgelorWorld.Storefront.Mode.put(:paid)
  end
end
