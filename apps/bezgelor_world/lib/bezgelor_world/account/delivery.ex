defmodule BezgelorWorld.Account.Delivery do
  @moduledoc """
  Getting account-layer packets to a client. The rules modules return packet
  structs; a handler replies with them (`BezgelorWorld.Handler.InventoryHandler.reply/2`),
  and anything that happens outside the player's own request (a GM or portal
  grant, an item arriving) pushes them to the live connection here.

  Pushes to an offline account or character are dropped: whatever changed is
  already stored, and the next login sends the full state.
  """

  alias BezgelorProtocol.{Connection, PacketWriter}
  alias BezgelorWorld.WorldManager

  require Logger

  @doc "A packet struct as `{opcode, payload}`."
  @spec encode(struct()) :: {atom(), binary()}
  def encode(%module{} = packet) do
    {:ok, writer} = module.write(packet, PacketWriter.new())
    {module.opcode(), PacketWriter.to_binary(writer)}
  end

  @doc "Send packets to a connection process."
  @spec push(pid() | nil, [struct()]) :: :ok
  def push(nil, _packets), do: :ok

  def push(pid, packets) when is_pid(pid) do
    Enum.each(packets, fn packet ->
      {opcode, payload} = encode(packet)
      Connection.send_packet(pid, opcode, payload)
    end)
  end

  @doc "Send packets to an account's live connection, if it is online."
  @spec push_to_account(integer(), [struct()]) :: :ok
  def push_to_account(account_id, packets) do
    case WorldManager.get_session(account_id) do
      %{connection_pid: pid} -> push(pid, packets)
      _ -> :ok
    end
  end

  @doc "Send packets to a character's live connection, if it is online."
  @spec push_to_character(integer(), [struct()]) :: :ok
  def push_to_character(character_id, packets) do
    case WorldManager.get_session_by_character(character_id) do
      %{connection_pid: pid} -> push(pid, packets)
      _ -> :ok
    end
  end

  @doc "Is the account in the world (its session is registered)?"
  @spec online?(integer()) :: boolean()
  def online?(account_id), do: WorldManager.get_session(account_id) != nil
end
