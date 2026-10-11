defmodule BezgelorProtocol.Packets.World.ServerAchievementList do
  @moduledoc """
  ServerAchievementInit (opcode alias `:server_achievement_list`):
  the character's achievements at login (NexusForever `ServerAchievementInit`).

  ```
  count        : uint32
  achievements : Achievement * count

  Achievement: AchievementId 15 bits, Data0 uint32 (counter, or checklist flags
  0-31), Data1 uint32 (checklist flags 32-63), DateCompleted uint64 (Windows
  FILETIME, UTC; 0 if not completed)
  ```

  `achievements` are maps with `:achievement_id`, `:progress` (Data0), optional
  `:data1`, and `:completed_at` (DateTime or nil). `total_points` isn't part of
  the packet (the client sums achievement points itself).
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  defstruct total_points: 0, achievements: []

  # 100 ns intervals between 1601-01-01 and the Unix epoch.
  @filetime_unix_epoch 116_444_736_000_000_000

  @impl true
  def opcode, do: :server_achievement_list

  @impl true
  def write(%__MODULE__{achievements: achievements}, writer) do
    writer = PacketWriter.write_uint32(writer, length(achievements))

    {:ok,
     Enum.reduce(achievements, writer, fn ach, w ->
       w
       |> PacketWriter.write_bits(ach.achievement_id, 15)
       |> PacketWriter.write_uint32(Map.get(ach, :progress) || 0)
       |> PacketWriter.write_uint32(Map.get(ach, :data1) || 0)
       |> PacketWriter.write_uint64(filetime(Map.get(ach, :completed_at)))
     end)}
  end

  @doc "A DateTime as a Windows FILETIME (NexusForever ToFileTimeUtc); 0 for nil."
  def filetime(nil), do: 0
  def filetime(%DateTime{} = dt), do: DateTime.to_unix(dt, :microsecond) * 10 + @filetime_unix_epoch
end
