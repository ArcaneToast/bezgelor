defmodule BezgelorProtocol.Packets.World.ServerQuestLuaEvent do
  @moduledoc """
  ServerQuestLuaEvent (0x0359): a LuaEvent for the client's UI. The event id is
  a row of the client's `LuaEvent.tbl` (name and parameter signature, for
  example `PvP_CTF_FlagSocketed` 56 with one int); the client fires the named
  Lua event with the arguments. The Walatiki mask tracker, Hold the Line's
  round and capture timers, the scoreboard displays and the adventures' UIs all
  run on it. Despite its name it is not tied to quests.

  Client layout (`docs/community/protocol/families/quests-story.md`): the id in
  14 bits (NexusForever writes 16), a count (u32), then per argument its type
  (u32) and its value by type:

  | type | value | bits |
  |---|---|---|
  | 0 `:int`, 2 `:unit` | signed 32 | 32 |
  | 1 `:string` | length (1 + 7 or 15 bits) and one byte per character (NexusForever writes UTF-16) | variable |
  | 3 `:bool` | flag | 1 |
  | 4 `:item` | Item2 id | 18 |
  | 5 `:quest` | quest id | 15 |

  `args` is a list of `{type, value}` (or a bare integer, which is `{:int, n}`,
  or a bare boolean).
  """
  @behaviour BezgelorProtocol.Packet.Writable
  alias BezgelorProtocol.PacketWriter

  defstruct event_id: 0, args: []

  @types %{int: 0, string: 1, unit: 2, bool: 3, item: 4, quest: 5}

  @impl true
  def opcode, do: :server_quest_lua_event

  @doc "The LuaEvent type number of a type atom."
  def type(name), do: Map.fetch!(@types, name)

  @impl true
  def write(%__MODULE__{event_id: id, args: args}, writer) do
    writer =
      writer
      |> PacketWriter.write_bits(id, 14)
      |> PacketWriter.write_bits(length(args), 32)

    writer = Enum.reduce(args, writer, &write_arg(&2, normalise(&1)))
    {:ok, PacketWriter.flush_bits(writer)}
  end

  defp normalise({type, value}) when is_atom(type), do: {type, value}
  defp normalise(value) when is_boolean(value), do: {:bool, value}
  defp normalise(value) when is_integer(value), do: {:int, value}
  defp normalise(value) when is_binary(value), do: {:string, value}

  defp write_arg(w, {kind, value}) when kind in [:int, :unit] do
    w
    |> PacketWriter.write_bits(@types[kind], 32)
    |> PacketWriter.write_bits(Bitwise.band(value, 0xFFFFFFFF), 32)
  end

  defp write_arg(w, {:string, value}),
    do: w |> PacketWriter.write_bits(@types.string, 32) |> PacketWriter.write_string(value)

  defp write_arg(w, {:bool, value}),
    do: w |> PacketWriter.write_bits(@types.bool, 32) |> PacketWriter.write_bits(if(value, do: 1, else: 0), 1)

  defp write_arg(w, {:item, value}),
    do: w |> PacketWriter.write_bits(@types.item, 32) |> PacketWriter.write_bits(value, 18)

  defp write_arg(w, {:quest, value}),
    do: w |> PacketWriter.write_bits(@types.quest, 32) |> PacketWriter.write_bits(value, 15)
end
