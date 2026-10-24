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

  # The Featured Items page: the client attaches a group to a category only when the category is
  # in the categories message (0x14044b750), so the categories packet names 76 and the page's groups
  # carry a second {76, position} entry. The client's reader must take both shapes.
  test "the featured category and the groups that name it are read by the client" do
    featured = Storefront.Catalog.featured_category_id()
    [%ServerStoreCategories{categories: cats} = categories | rest] = Storefront.catalog_packets()

    assert [%{parent_category_id: 0, visible: true}] = Enum.filter(cats, &(&1.category_id == featured))
    assert :ok = ClientOracle.accepts?(:server_store_categories, ClientOracle.encode(ServerStoreCategories, categories))

    groups = for %ServerStoreOffers{offer_groups: gs} <- rest, group <- gs, do: group
    page = Enum.filter(groups, &Enum.any?(&1.categories, fn {cat, _} -> cat == featured end))
    assert length(page) in 8..12
    assert Enum.any?(page, &(length(&1.categories) == 2))

    for %ServerStoreOffers{} = packet <- rest do
      assert :ok = ClientOracle.accepts?(:server_store_offers, ClientOracle.encode(ServerStoreOffers, packet))
    end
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

  # The client's catalog sweep (0x14044e0d0, run a frame after the finalise) on the times our
  # catalog carries: `tools/community/oracle/store_sweep_probe.py` executes the client's own
  # instructions on a store holding two groups with these values.
  describe "the client's catalog sweep" do
    @probe Path.expand("../../../../../tools/community/oracle/store_sweep_probe.py", __DIR__)
    @filetime_unix_epoch 116_444_736_000_000_000

    defp sweep(expiry, ends_at, currencies) do
      now = @filetime_unix_epoch + System.os_time(:second) * 10_000_000

      args = [
        "-I",
        @probe,
        ClientOracle.exe_path(),
        "--expiry",
        "#{expiry}",
        "--end",
        "#{ends_at}",
        "--currencies",
        "#{currencies}",
        "--now",
        "#{now}"
      ]

      {out, 0} = System.cmd(ClientOracle.python(), args, stderr_to_stdout: false)
      out |> String.split("\n", trim: true) |> List.last() |> Jason.decode!()
    end

    setup do
      on_exit(fn -> Application.delete_env(:bezgelor_world, :storefront_offer_lifetime_days) end)
    end

    defp first_wire do
      [%{offers: [wire]} | _] =
        for %ServerStoreOffers{offer_groups: groups} <- Storefront.catalog_packets(), group <- groups, do: group

      wire
    end

    test "keeps every offer of the catalog we send" do
      wire = first_wire()
      kept = sweep(wire.expires_at, hd(wire.currency_data).ends_at, length(wire.currency_data))

      assert %{"groups_kept" => 2, "offers_kept" => 2, "per_category" => [2, 1, 0]} = kept
    end

    test "erased every offer when the times were 0 (the empty store of the live client)" do
      Application.put_env(:bezgelor_world, :storefront_offer_lifetime_days, 0)
      wire = first_wire()
      assert {wire.expires_at, hd(wire.currency_data).ends_at} == {0, 0}

      swept = sweep(wire.expires_at, hd(wire.currency_data).ends_at, length(wire.currency_data))
      assert %{"groups_kept" => 0, "offers_kept" => 0, "per_category" => [0, 0, 0]} = swept
    end
  end
end
