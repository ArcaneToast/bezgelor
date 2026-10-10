defmodule BezgelorProtocol.Packets.World.ServerStoreCategories do
  @moduledoc """
  ServerStoreCategories (0x0988): storefront categories and currency packages.

  Layout per NexusForever `ServerStoreCategories.Write` (bit-packed):

  ```
  category_count : uint32
  categories     : StoreCategory * category_count
  real_currency  : 3 bits
  package_count  : uint32
  packages       : CurrencyPackage * package_count

  StoreCategory:   Name wstring, Description wstring, CategoryId uint32,
                   ParentCategoryId uint32, Index uint32, Visible bit
  CurrencyPackage: Id uint32, Name wstring, Count uint32, Price float32,
                   Unknown9 uint32
  ```
  """

  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  defstruct categories: [],
            real_currency: 1,
            currency_packages: []

  @type category :: %{
          name: String.t(),
          description: String.t(),
          category_id: non_neg_integer(),
          parent_category_id: non_neg_integer(),
          index: non_neg_integer(),
          visible: boolean()
        }

  @type currency_package :: %{
          id: non_neg_integer(),
          name: String.t(),
          count: non_neg_integer(),
          price: float()
        }

  @type t :: %__MODULE__{
          categories: [category()],
          real_currency: non_neg_integer(),
          currency_packages: [currency_package()]
        }

  @impl true
  def opcode, do: :server_store_categories

  @impl true
  @spec write(t(), PacketWriter.t()) :: {:ok, PacketWriter.t()}
  def write(%__MODULE__{} = packet, writer) do
    categories = packet.categories || []
    packages = packet.currency_packages || []

    writer =
      writer
      |> PacketWriter.write_uint32(length(categories))
      |> then(fn w -> Enum.reduce(categories, w, &write_category/2) end)
      |> PacketWriter.write_bits(packet.real_currency, 3)
      |> PacketWriter.write_uint32(length(packages))
      |> then(fn w -> Enum.reduce(packages, w, &write_package/2) end)

    {:ok, writer}
  end

  defp write_category(category, writer) do
    writer
    |> PacketWriter.write_wide_string(category.name)
    |> PacketWriter.write_wide_string(Map.get(category, :description, ""))
    |> PacketWriter.write_uint32(category.category_id)
    |> PacketWriter.write_uint32(Map.get(category, :parent_category_id, 0))
    |> PacketWriter.write_uint32(Map.get(category, :index, 1))
    |> PacketWriter.write_bits(if(Map.get(category, :visible, true), do: 1, else: 0), 1)
  end

  defp write_package(package, writer) do
    writer
    |> PacketWriter.write_uint32(package.id)
    |> PacketWriter.write_wide_string(package.name)
    |> PacketWriter.write_uint32(package.count)
    |> PacketWriter.write_float32(package.price / 1)
    |> PacketWriter.write_uint32(0)
  end
end
