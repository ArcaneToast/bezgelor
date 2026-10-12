defmodule BezgelorProtocol.PacketEvents do
  @moduledoc """
  Client messages on the event stream (F12), from the connection process.

  - `packet.unhandled` (tier 1): a client message with no handler, once per
    opcode per connection (a client repeating a message we ignore must not
    become a row per packet).
  - `debug.packet` (tier 3): every client message, only while the
    character's debug recording is on (`Bezgelor.Events.debug?/1`, a
    `:persistent_term` read when nothing is toggled).
  """

  alias Bezgelor.Events

  @seen :bezgelor_unhandled_opcodes

  @doc "A message with no handler."
  @spec unhandled(map(), atom()) :: :ok
  def unhandled(state, opcode) do
    seen = Process.get(@seen, MapSet.new())

    unless MapSet.member?(seen, opcode) do
      Process.put(@seen, MapSet.put(seen, opcode))

      Events.emit(:packet_unhandled, %{
        opcode: opcode,
        server: Map.get(state, :connection_type),
        account_id: get_in(state, [Access.key(:session_data, %{}), :account_id])
      })
    end

    :ok
  end

  @doc "A message received (debug tier only)."
  @spec received(map(), atom(), non_neg_integer()) :: :ok
  def received(state, opcode, bytes) do
    cid = get_in(state, [Access.key(:session_data, %{}), :character_id])

    if is_integer(cid) and Events.debug?(cid),
      do: Events.emit(:debug_packet, %{character_id: cid, opcode: opcode, bytes: bytes})

    :ok
  end
end
