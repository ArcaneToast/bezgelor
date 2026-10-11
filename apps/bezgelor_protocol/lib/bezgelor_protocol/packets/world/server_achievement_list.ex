defmodule BezgelorProtocol.Packets.World.ServerAchievementList do
  @moduledoc """
  ServerAchievementInit (0x00AE; opcode alias `:server_achievement_list`): the
  character's achievements at login (NexusForever `ServerAchievementInit`).

  ```
  count        : uint32
  achievements : Achievement * count

  Achievement: AchievementId 15 bits, Data0 uint32 (counter, or checklist flags
  0-31), Data1 uint32 (checklist flags 32-63), DateCompleted uint64 (Windows
  FILETIME, UTC; 0 if not completed)
  ```

  `achievements` are maps with `:achievement_id`, `:data0` (or `:progress`),
  optional `:data1`, and `:date_completed` (or `:completed_at`; a DateTime or
  nil). The client sums achievement points itself, so there is no total.
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  defstruct achievements: []

  # 100 ns intervals between 1601-01-01 and the Unix epoch.
  @filetime_unix_epoch 116_444_736_000_000_000

  @impl true
  def opcode, do: :server_achievement_list

  @impl true
  def write(%__MODULE__{achievements: achievements}, writer) do
    writer = PacketWriter.write_bits(writer, length(achievements), 32)
    {:ok, Enum.reduce(achievements, writer, &write_achievement(&2, &1))}
  end

  @doc "One Achievement structure (143 bits), shared with ServerAchievementUpdate."
  @spec write_achievement(PacketWriter.t(), map()) :: PacketWriter.t()
  def write_achievement(writer, ach) do
    writer
    |> PacketWriter.write_bits(ach.achievement_id, 15)
    |> PacketWriter.write_bits(Map.get(ach, :data0) || Map.get(ach, :progress) || 0, 32)
    |> PacketWriter.write_bits(Map.get(ach, :data1) || 0, 32)
    |> PacketWriter.write_bits(
      filetime(Map.get(ach, :date_completed) || Map.get(ach, :completed_at)),
      64
    )
  end

  @doc "A DateTime as a Windows FILETIME (NexusForever ToFileTimeUtc); 0 for nil."
  def filetime(nil), do: 0

  def filetime(%DateTime{} = dt),
    do: DateTime.to_unix(dt, :microsecond) * 10 + @filetime_unix_epoch
end
