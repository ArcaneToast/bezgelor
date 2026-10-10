defmodule BezgelorCore.EntityClock do
  @moduledoc """
  Time base for entity movement (the `time` field of ServerEntityCreate and
  ServerEntityCommand).

  The client keeps a clock per entity: ServerEntityCreate sets it, and every later
  ServerEntityCommand for that entity is interpreted against it (a path command's
  time says when the path started). If creation and movement use different time
  bases, the client places the entity at the wrong point of each path, so creatures
  appear to snap between path endpoints instead of walking.

  NexusForever starts each entity's clock at 0 and advances it every world tick.
  We use one server-wide clock instead (milliseconds since the VM started), which
  satisfies the same invariant as long as every create and command for an entity
  uses it. Values wrap at 2^32 like the uint32 wire field.
  """

  @wrap 0x1_0000_0000

  @doc "Current entity time in milliseconds (uint32)."
  @spec now() :: non_neg_integer()
  def now do
    start = System.convert_time_unit(:erlang.system_info(:start_time), :native, :millisecond)
    rem(System.monotonic_time(:millisecond) - start, @wrap)
  end
end
