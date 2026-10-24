defmodule BezgelorProtocol.Packets.World.ServerStoreOffersExpiryTest do
  @moduledoc """
  The client erases every store offer whose end time is not in the future, a frame after the
  finalise (`0x14044e0d0`; see the packet's moduledoc). The u64 after an offer's display flags and
  the last u64 of a currency entry are those times, FILETIMEs. They were written as 0, which left
  every category and no offer.
  """
  use ExUnit.Case, async: true

  alias BezgelorProtocol.{PacketReader, PacketWriter}
  alias BezgelorProtocol.Packets.World.ServerStoreOffers

  @filetime_unix_epoch 116_444_736_000_000_000
  @day 864_000_000_000

  defp now_filetime, do: @filetime_unix_epoch + System.os_time(:second) * 10_000_000

  defp offer(overrides \\ %{}, currency \\ %{}) do
    Map.merge(
      %{
        id: 7,
        name: "Hoverboard",
        currency_data: [Map.merge(%{currency_id: 11, price: 5.0}, currency)],
        items: [%{account_item_id: 7, amount: 1}]
      },
      overrides
    )
  end

  # The wire values of the first offer's timestamps: {offer expiry, [{currency start, currency end}]}.
  defp times(offer) do
    group = %{id: 7, name: "Hoverboard", offers: [offer], categories: [{31, 1}]}
    {:ok, writer} = ServerStoreOffers.write(%ServerStoreOffers{offer_groups: [group]}, PacketWriter.new())
    r = PacketReader.new(PacketWriter.to_binary(writer))

    {:ok, 1, r} = PacketReader.read_uint32(r)
    {:ok, 7, r} = PacketReader.read_uint32(r)
    {:ok, _flags, r} = PacketReader.read_uint32(r)
    {:ok, _name, r} = PacketReader.read_wide_string(r)
    {:ok, _description, r} = PacketReader.read_wide_string(r)
    {:ok, _override, r} = PacketReader.read_bits(r, 14)
    {:ok, 1, r} = PacketReader.read_uint32(r)
    {:ok, 7, r} = PacketReader.read_uint32(r)
    {:ok, _name, r} = PacketReader.read_wide_string(r)
    {:ok, _description, r} = PacketReader.read_wide_string(r)
    {:ok, _premium, r} = PacketReader.read_float32(r)
    {:ok, _alternative, r} = PacketReader.read_float32(r)
    {:ok, _flags, r} = PacketReader.read_uint32(r)
    {:ok, expiry, r} = PacketReader.read_uint64(r)
    {:ok, _tier, r} = PacketReader.read_bits(r, 8)
    {:ok, count, r} = PacketReader.read_uint32(r)

    {currencies, _r} =
      Enum.map_reduce(1..count//1, r, fn _, r ->
        {:ok, _id, r} = PacketReader.read_bits(r, 5)
        {:ok, _price, r} = PacketReader.read_float32(r)
        {:ok, _type, r} = PacketReader.read_bits(r, 2)
        {:ok, _value, r} = PacketReader.read_float32(r)
        {:ok, starts_at, r} = PacketReader.read_uint64(r)
        {:ok, ends_at, r} = PacketReader.read_uint64(r)
        {{starts_at, ends_at}, r}
      end)

    {expiry, currencies}
  end

  test "an offer without times ends in the future, not at 0" do
    {expiry, [{starts_at, ends_at}]} = times(offer())

    assert expiry > now_filetime() + 13 * @day and expiry < now_filetime() + 15 * @day
    assert ends_at > now_filetime() + 13 * @day and ends_at < now_filetime() + 15 * @day
    assert starts_at == 0
  end

  test "the default stays under what the client's 32-bit timer holds (24.8 days)" do
    assert ServerStoreOffers.default_lifetime_days() < 24
  end

  test "times given are written as given, 0 included" do
    {expiry, [{starts_at, ends_at}]} =
      times(offer(%{expires_at: 123}, %{starts_at: 5, ends_at: 456}))

    assert {expiry, starts_at, ends_at} == {123, 5, 456}

    {expiry, [{_, ends_at}]} = times(offer(%{expires_at: 0}, %{ends_at: 0}))
    assert {expiry, ends_at} == {0, 0}
  end

  test "the old key names still work" do
    {_, [{starts_at, ends_at}]} =
      times(offer(%{}, %{discount_time_remaining: 86_400_000, time_since_expiry: 99}))

    assert {starts_at, ends_at} == {86_400_000, 99}
  end

  test "filetime_in_days counts from 1601" do
    unix_zero = ~U[1970-01-01 00:00:00Z]
    assert ServerStoreOffers.filetime_in_days(0, unix_zero) == @filetime_unix_epoch
    assert ServerStoreOffers.filetime_in_days(1, unix_zero) == @filetime_unix_epoch + @day
    assert ServerStoreOffers.filetime_in_days(0.5, unix_zero) == @filetime_unix_epoch + div(@day, 2)
  end
end
