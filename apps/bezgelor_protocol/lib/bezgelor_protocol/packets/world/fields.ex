defmodule BezgelorProtocol.Packets.World.Fields do
  @moduledoc """
  Message modules from a field list, for the many small fixed-layout messages
  (cinematics, lore): `packet Name, :opcode, field: {type, default}, ...` for a
  message the server writes and `client_packet` for one it reads.

  Types: `{:uint, bits}` (up to 64), `:float`, `:bool` (1 bit). Fields are
  written in order with no byte alignment, the way the client packs them.
  Each module has `schema/0`, the `[{field, type}]` in wire order, so tests can
  walk a message field by field. A module defined in a module that imports
  these macros is nested in it (`Cinematic.Notify`).
  """

  alias BezgelorProtocol.{PacketReader, PacketWriter}

  defmacro packet(name, opcode, fields) do
    defaults = for {field, {_type, default}} <- fields, do: {field, default}
    schema = for {field, {type, _default}} <- fields, do: {field, type}

    quote do
      defmodule unquote(name) do
        @moduledoc false
        @behaviour BezgelorProtocol.Packet.Writable
        defstruct unquote(defaults)

        @schema unquote(Macro.escape(schema))

        @impl true
        def opcode, do: unquote(opcode)

        @doc "The message's fields in wire order: `[{field, type}]`."
        def schema, do: @schema

        @impl true
        def write(packet, writer) do
          {:ok, BezgelorProtocol.Packets.World.Fields.put_all(writer, @schema, packet)}
        end
      end
    end
  end

  defmacro client_packet(name, opcode, fields) do
    defaults = for {field, {_type, default}} <- fields, do: {field, default}
    schema = for {field, {type, _default}} <- fields, do: {field, type}

    quote do
      defmodule unquote(name) do
        @moduledoc false
        @behaviour BezgelorProtocol.Packet.Readable
        defstruct unquote(defaults)

        @schema unquote(Macro.escape(schema))

        @impl true
        def opcode, do: unquote(opcode)

        def schema, do: @schema

        @impl true
        def read(reader) do
          with {:ok, values, reader} <- BezgelorProtocol.Packets.World.Fields.take(reader, @schema) do
            {:ok, struct(__MODULE__, values), reader}
          end
        end
      end
    end
  end

  @doc false
  def put_all(writer, schema, packet) do
    Enum.reduce(schema, writer, fn {field, type}, w -> put(w, type, Map.fetch!(packet, field)) end)
  end

  @doc false
  def put(w, {:uint, bits}, value), do: PacketWriter.write_bits(w, value, bits)
  def put(w, :bool, true), do: PacketWriter.write_bits(w, 1, 1)
  def put(w, :bool, false), do: PacketWriter.write_bits(w, 0, 1)
  def put(w, :float, value), do: PacketWriter.write_float32_bits(w, value * 1.0)

  @doc false
  def take(reader, schema) do
    result =
      Enum.reduce_while(schema, {:ok, [], reader}, fn {field, type}, {:ok, acc, reader} ->
        case get(reader, type) do
          {:ok, value, reader} -> {:cont, {:ok, [{field, value} | acc], reader}}
          {:error, _} = error -> {:halt, error}
        end
      end)

    case result do
      {:ok, acc, reader} -> {:ok, Enum.reverse(acc), reader}
      error -> error
    end
  end

  defp get(reader, {:uint, bits}), do: PacketReader.read_bits(reader, bits)

  defp get(reader, :bool) do
    with {:ok, bit, reader} <- PacketReader.read_bits(reader, 1), do: {:ok, bit == 1, reader}
  end

  defp get(reader, :float) do
    with {:ok, bits, reader} <- PacketReader.read_bits(reader, 32) do
      <<value::little-float-32>> = <<bits::little-32>>
      {:ok, value, reader}
    end
  end
end
