defmodule BezgelorProtocol.Packets.World.BuybackItem do
  @moduledoc """
  NexusForever shared `BuybackItem` (items sold to a vendor that can be bought
  back):

  ```
  UniqueId u32, ItemId 18, Quantity u32, Unk3 u64, Unk4 u32, Unk5 u64, Unk6 u64,
  Unk7 18, Unk8 20 bytes, Unk9 32 bytes, CurrencyAmount[2] u64,
  CurrencyTypeId[2] 4 bits, UnkE u32
  ```

  A buyback item is `%{unique_id, item_id, quantity, currencies}` where
  `currencies` is up to two `{currency_type_id, amount}` (the price paid when
  sold, charged again on buyback).
  """

  alias BezgelorProtocol.PacketWriter

  @spec write(PacketWriter.t(), map()) :: PacketWriter.t()
  def write(writer, item) do
    currencies = Enum.take(item.currencies ++ [{0, 0}, {0, 0}], 2)

    writer =
      writer
      |> PacketWriter.write_uint32(item.unique_id)
      |> PacketWriter.write_bits(item.item_id, 18)
      |> PacketWriter.write_uint32(item.quantity)
      |> PacketWriter.write_uint64(0)
      |> PacketWriter.write_uint32(0)
      |> PacketWriter.write_uint64(0)
      |> PacketWriter.write_uint64(0)
      |> PacketWriter.write_bits(0, 18)
      |> PacketWriter.write_bytes(<<0::160>>)
      |> PacketWriter.write_bytes(<<0::256>>)

    writer =
      Enum.reduce(currencies, writer, fn {_type, amount}, w ->
        PacketWriter.write_uint64(w, amount)
      end)

    writer =
      Enum.reduce(currencies, writer, fn {type, _amount}, w ->
        PacketWriter.write_bits(w, type, 4)
      end)

    PacketWriter.write_uint32(writer, 0)
  end
end

defmodule BezgelorProtocol.Packets.World.ServerBuybackItems do
  @moduledoc "ServerBuybackItems (0x00BC): the whole buyback list (`Count u32, BuybackItem[]`)."
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter
  alias BezgelorProtocol.Packets.World.BuybackItem

  defstruct items: []

  @impl true
  def opcode, do: :server_buyback_items

  @impl true
  def write(%__MODULE__{items: items}, writer) do
    writer = PacketWriter.write_uint32(writer, length(items))
    {:ok, Enum.reduce(items, writer, &BuybackItem.write(&2, &1))}
  end
end

defmodule BezgelorProtocol.Packets.World.ServerBuybackItemUpdated do
  @moduledoc "ServerBuybackItemUpdated (0x00BA): an item sold to a vendor (`BuybackItem`)."
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.Packets.World.BuybackItem

  defstruct [:item]

  @impl true
  def opcode, do: :server_buyback_item_updated

  @impl true
  def write(%__MODULE__{item: item}, writer), do: {:ok, BuybackItem.write(writer, item)}
end

defmodule BezgelorProtocol.Packets.World.ServerBuybackItemRemoved do
  @moduledoc "ServerBuybackItemRemoved (0x00BD): bought back or expired (`UniqueId u32`)."
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  defstruct [:unique_id]

  @impl true
  def opcode, do: :server_buyback_item_removed

  @impl true
  def write(%__MODULE__{unique_id: id}, writer), do: {:ok, PacketWriter.write_uint32(writer, id)}
end
