defmodule BezgelorProtocol.Packets.World.Chat.Formats do
  @moduledoc """
  Chat formats: the item, quest, archive and other links inside a chat line,
  and the markers for alien and roleplay text. The client sends them with a
  line (ClientChat, ClientChatWhisper); the server sends them back with it
  (ServerChat). The layout is the same both ways, bit-packed:

      type 4 bits | start index 16 | stop index 16 | model (by type)

  | Type | Name | Model |
  |---|---|---|
  | 0, 2, 3 | Format0, Roleplay, Format3 | 1 bit |
  | 1, 7, 11 | Alien, Profanity, Loot | uint32 |
  | 4 | ItemId | item2 id, 18 bits |
  | 5 | QuestId | quest2 id, 15 bits |
  | 6 | ArchiveArticle | 14 bits |
  | 8 | ItemFull | see `item_full` below |
  | 9 | ItemGuid | item guid, uint64 (client to server only) |
  | 10 | NavPoint | map zone id 14 bits, x and y floats |

  Layouts: `docs/community/protocol/structs.md` (ChatFormat, Struct_140085af0,
  Struct_140085510 and Struct_140085790) and NexusForever
  `NexusForever.Network.World/Chat/Model/*`. A format is
  `%{type: t, start: n, stop: n, model: model}`; the model is `{:bit, 0 | 1}`,
  `{:u32, n}`, `{:item_id, id}`, `{:quest_id, id}`, `{:archive_article, id}`,
  `{:item_guid, guid}`, `{:nav_point, zone, x, y}` or `{:item_full, map}`.
  """

  alias BezgelorProtocol.{PacketReader, PacketWriter}

  @type format :: %{type: 0..11, start: non_neg_integer(), stop: non_neg_integer(), model: tuple()}

  @item_full_defaults %{
    guid: 0,
    item2_id: 0,
    maker_character_id: 0,
    circuit_data: 0,
    rune_data: 0,
    threshold_data: 0,
    unknown1: 0,
    world_requirements: 0,
    unknown2: 0,
    world_requirement_item2_id: 0,
    charge_amounts: [],
    rune_slot_item2_ids: []
  }

  @doc "An ItemFull model with the unknown parts zeroed."
  def item_full(attrs), do: {:item_full, Map.merge(@item_full_defaults, Map.new(attrs))}

  @doc "Read `count` formats."
  @spec read_list(PacketReader.t(), non_neg_integer()) ::
          {:ok, [format()], PacketReader.t()} | {:error, term()}
  def read_list(reader, count), do: read_list(reader, count, [])

  defp read_list(reader, 0, acc), do: {:ok, Enum.reverse(acc), reader}

  defp read_list(reader, n, acc) do
    with {:ok, format, reader} <- read(reader), do: read_list(reader, n - 1, [format | acc])
  end

  @doc "Read one format."
  def read(reader) do
    with {:ok, type, reader} <- PacketReader.read_bits(reader, 4),
         {:ok, start, reader} <- PacketReader.read_bits(reader, 16),
         {:ok, stop, reader} <- PacketReader.read_bits(reader, 16),
         {:ok, model, reader} <- read_model(type, reader) do
      {:ok, %{type: type, start: start, stop: stop, model: model}, reader}
    end
  end

  defp read_model(type, reader) when type in [0, 2, 3] do
    with {:ok, bit, reader} <- PacketReader.read_bit(reader), do: {:ok, {:bit, bit}, reader}
  end

  defp read_model(type, reader) when type in [1, 7, 11] do
    with {:ok, v, reader} <- PacketReader.read_bits(reader, 32), do: {:ok, {:u32, v}, reader}
  end

  defp read_model(4, reader) do
    with {:ok, v, reader} <- PacketReader.read_bits(reader, 18), do: {:ok, {:item_id, v}, reader}
  end

  defp read_model(5, reader) do
    with {:ok, v, reader} <- PacketReader.read_bits(reader, 15), do: {:ok, {:quest_id, v}, reader}
  end

  defp read_model(6, reader) do
    with {:ok, v, reader} <- PacketReader.read_bits(reader, 14),
         do: {:ok, {:archive_article, v}, reader}
  end

  defp read_model(9, reader) do
    with {:ok, v, reader} <- PacketReader.read_uint64(reader), do: {:ok, {:item_guid, v}, reader}
  end

  defp read_model(10, reader) do
    with {:ok, zone, reader} <- PacketReader.read_bits(reader, 14),
         {:ok, x, reader} <- PacketReader.read_float32(reader),
         {:ok, y, reader} <- PacketReader.read_float32(reader) do
      {:ok, {:nav_point, zone, x, y}, reader}
    end
  end

  defp read_model(8, reader) do
    with {:ok, guid, reader} <- PacketReader.read_uint64(reader),
         {:ok, item2_id, reader} <- PacketReader.read_bits(reader, 18),
         {:ok, maker, reader} <- PacketReader.read_uint64(reader),
         {:ok, circuit, reader} <- PacketReader.read_uint64(reader),
         {:ok, rune, reader} <- PacketReader.read_uint32(reader),
         {:ok, threshold, reader} <- PacketReader.read_uint64(reader),
         {:ok, unknown1, reader} <- PacketReader.read_uint32(reader),
         {:ok, world_req, reader} <- PacketReader.read_uint32(reader),
         {:ok, unknown2, reader} <- PacketReader.read_byte(reader),
         {:ok, world_item, reader} <- PacketReader.read_bits(reader, 18),
         {:ok, charges, reader} <- read_floats(reader, 3),
         {:ok, slots, reader} <- read_uint32s(reader, 4) do
      {:ok,
       {:item_full,
        %{
          guid: guid,
          item2_id: item2_id,
          maker_character_id: maker,
          circuit_data: circuit,
          rune_data: rune,
          threshold_data: threshold,
          unknown1: unknown1,
          world_requirements: world_req,
          unknown2: unknown2,
          world_requirement_item2_id: world_item,
          charge_amounts: charges,
          rune_slot_item2_ids: slots
        }}, reader}
    end
  end

  # Types 12-15 don't exist: the client rejects the packet.
  defp read_model(type, _reader), do: {:error, {:unknown_chat_format, type}}

  defp read_floats(reader, count_bits) do
    with {:ok, count, reader} <- PacketReader.read_bits(reader, count_bits),
         do: read_n(reader, count, &PacketReader.read_float32/1)
  end

  defp read_uint32s(reader, count_bits) do
    with {:ok, count, reader} <- PacketReader.read_bits(reader, count_bits),
         do: read_n(reader, count, &PacketReader.read_uint32/1)
  end

  defp read_n(reader, count, fun), do: read_n(reader, count, fun, [])
  defp read_n(reader, 0, _fun, acc), do: {:ok, Enum.reverse(acc), reader}

  defp read_n(reader, n, fun, acc) do
    with {:ok, v, reader} <- fun.(reader), do: read_n(reader, n - 1, fun, [v | acc])
  end

  @doc "Write a list of formats (without the count)."
  def write_list(writer, formats), do: Enum.reduce(formats, writer, &write(&2, &1))

  @doc "Write one format."
  def write(writer, %{type: type, start: start, stop: stop, model: model}) do
    writer
    |> PacketWriter.write_bits(type, 4)
    |> PacketWriter.write_bits(start, 16)
    |> PacketWriter.write_bits(stop, 16)
    |> write_model(model)
  end

  @doc "Write a format's model (the part after the type and indices)."
  def write_model(writer, {:bit, v}), do: PacketWriter.write_bits(writer, v, 1)
  def write_model(writer, {:u32, v}), do: PacketWriter.write_bits(writer, v, 32)
  def write_model(writer, {:item_id, v}), do: PacketWriter.write_bits(writer, v, 18)
  def write_model(writer, {:quest_id, v}), do: PacketWriter.write_bits(writer, v, 15)
  def write_model(writer, {:archive_article, v}), do: PacketWriter.write_bits(writer, v, 14)
  def write_model(writer, {:item_guid, v}), do: PacketWriter.write_uint64(writer, v)

  def write_model(writer, {:nav_point, zone, x, y}) do
    writer
    |> PacketWriter.write_bits(zone, 14)
    |> PacketWriter.write_float32(x * 1.0)
    |> PacketWriter.write_float32(y * 1.0)
  end

  def write_model(writer, {:item_full, m}) do
    m = Map.merge(@item_full_defaults, m)

    writer
    |> PacketWriter.write_uint64(m.guid)
    |> PacketWriter.write_bits(m.item2_id, 18)
    |> PacketWriter.write_uint64(m.maker_character_id)
    |> PacketWriter.write_uint64(m.circuit_data)
    |> PacketWriter.write_uint32(m.rune_data)
    |> PacketWriter.write_uint64(m.threshold_data)
    |> PacketWriter.write_uint32(m.unknown1)
    |> PacketWriter.write_uint32(m.world_requirements)
    |> PacketWriter.write_byte(m.unknown2)
    |> PacketWriter.write_bits(m.world_requirement_item2_id, 18)
    |> PacketWriter.write_bits(length(m.charge_amounts), 3)
    |> then(fn w -> Enum.reduce(m.charge_amounts, w, &PacketWriter.write_float32(&2, &1 * 1.0)) end)
    |> PacketWriter.write_bits(length(m.rune_slot_item2_ids), 4)
    |> then(fn w -> Enum.reduce(m.rune_slot_item2_ids, w, &PacketWriter.write_uint32(&2, &1)) end)
  end

  @doc """
  What the server sends other players for a format the client sent. An item
  link by guid becomes the item id (NexusForever `ItemGuidChatFormatter`,
  "TODO: replace with ItemFull"); `resolve_item` maps a guid to an item2 id or
  nil. Formats that can't be resolved are dropped.
  """
  @spec relay([format()], (non_neg_integer() -> non_neg_integer() | nil)) :: [format()]
  def relay(formats, resolve_item) do
    Enum.flat_map(formats, fn
      %{model: {:item_guid, guid}} = f ->
        case resolve_item.(guid) do
          nil -> []
          item2_id -> [%{f | type: 4, model: {:item_id, item2_id}}]
        end

      %{model: {:u32, _}, type: 7} ->
        # Profanity marks are the client's own business.
        []

      f ->
        [f]
    end)
  end

  @doc "Formats must lie inside the text (the client indexes the string with them)."
  @spec valid?([format()], String.t()) :: boolean()
  def valid?(formats, text) do
    length = String.length(text)
    Enum.all?(formats, fn %{start: start, stop: stop} -> start <= stop and stop <= length end)
  end
end
