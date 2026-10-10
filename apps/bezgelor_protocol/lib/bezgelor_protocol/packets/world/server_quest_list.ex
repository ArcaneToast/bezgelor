defmodule BezgelorProtocol.Packets.World.ServerQuestList do
  @moduledoc """
  ServerQuestInit (0x035F): the full quest log, sent on world entry.

  Layout verified against the client's own unpack function (WildStar64.exe
  0x14008f2d0) and NexusForever `ServerQuestInit.Write`; all fields bit-packed:

  ```
  completed_count : uint32
  completed       : [QuestId(15), CompletedToday(1)] * completed_count
  inactive_count  : uint32
  inactive        : [QuestId(15), State(4)] * inactive_count
  active_count    : uint32
  active          : [QuestActive] * active_count
  daily_seed      : uint64

  QuestActive:
    QuestId(15), State(4), QuestObjectiveId uint32, Flags uint32,
    objective_count uint32, Progress uint32 * objective_count,
    QuestTimeElapsed uint32, TimeElapsed uint32 * objective_count
  ```

  `State` is NexusForever's QuestState: 1 Accepted, 2 Achieved, 3 Completed,
  4 Botched.
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  @type active_quest :: %{
          required(:quest_id) => non_neg_integer(),
          required(:state) => atom(),
          optional(:objectives) => [%{current: non_neg_integer()}]
        }

  @type t :: %__MODULE__{
          completed: [non_neg_integer()],
          active: [active_quest()],
          daily_random_seed: non_neg_integer()
        }

  defstruct completed: [], active: [], daily_random_seed: 0

  @impl true
  def opcode, do: :server_quest_list

  @impl true
  def write(%__MODULE__{} = packet, writer) do
    writer =
      writer
      |> PacketWriter.write_uint32(length(packet.completed))
      |> then(fn w ->
        Enum.reduce(packet.completed, w, fn quest_id, w ->
          w |> PacketWriter.write_bits(quest_id, 15) |> PacketWriter.write_bits(0, 1)
        end)
      end)
      # Inactive quests (mentioned/abandoned) aren't tracked server-side yet.
      |> PacketWriter.write_uint32(0)
      |> PacketWriter.write_uint32(length(packet.active))
      |> then(fn w -> Enum.reduce(packet.active, w, &write_active/2) end)
      |> PacketWriter.write_uint64(packet.daily_random_seed)

    {:ok, writer}
  end

  defp write_active(quest, writer) do
    objectives = Map.get(quest, :objectives, [])

    writer =
      writer
      |> PacketWriter.write_bits(quest.quest_id, 15)
      |> PacketWriter.write_bits(quest_state(quest.state), 4)
      # QuestObjectiveId and Flags aren't tracked yet.
      |> PacketWriter.write_uint32(0)
      |> PacketWriter.write_uint32(0)
      |> PacketWriter.write_uint32(length(objectives))

    writer =
      Enum.reduce(objectives, writer, fn obj, w ->
        PacketWriter.write_uint32(w, Map.get(obj, :current, 0))
      end)

    writer = PacketWriter.write_uint32(writer, 0)
    Enum.reduce(objectives, writer, fn _obj, w -> PacketWriter.write_uint32(w, 0) end)
  end

  # Session quest state -> NexusForever QuestState
  defp quest_state(:accepted), do: 1
  defp quest_state(:complete), do: 2
  defp quest_state(:failed), do: 4
  defp quest_state(_), do: 1
end
