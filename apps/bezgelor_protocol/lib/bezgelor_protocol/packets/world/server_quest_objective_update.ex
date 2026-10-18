defmodule BezgelorProtocol.Packets.World.ServerQuestObjectiveUpdate do
  @moduledoc """
  ServerQuestObjectiveUpdate (0x0361): an active quest objective's progress.

  Layout (NexusForever `ServerQuestObjectiveUpdate`, bit-packed):

  ```
  quest_id        : 15 bits
  objective_index : uint32 - index in the quest's objective list (not a QuestObjective id)
  completed       : uint32 - progress: a count, 0..1000 for "dynamic" kill objectives, or a
                             bitmask for checklist objectives (one bit per unit's
                             QuestChecklistIdx; the client shows the number of set bits)
  ```
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  @type t :: %__MODULE__{
          quest_id: non_neg_integer(),
          objective_index: non_neg_integer(),
          completed: non_neg_integer()
        }

  defstruct quest_id: 0, objective_index: 0, completed: 0

  @impl true
  def opcode, do: :server_quest_objective_update

  @impl true
  def write(%__MODULE__{} = p, writer) do
    {:ok,
     writer
     |> PacketWriter.write_bits(p.quest_id, 15)
     |> PacketWriter.write_uint32(p.objective_index)
     |> PacketWriter.write_uint32(p.completed)}
  end
end
