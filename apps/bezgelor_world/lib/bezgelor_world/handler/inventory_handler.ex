defmodule BezgelorWorld.Handler.InventoryHandler do
  @moduledoc """
  Shared runner for the item message handlers (NexusForever
  `WorldServer/Network/Message/Handler/Item`): load the character's
  inventory, apply one `BezgelorWorld.Inventory` operation, persist it, send
  the resulting packets, and refresh the zone's view of the player when the
  equipment changed (properties, default attack, visuals).

  Handlers aren't told their opcode, so each message has its own module:
  `ItemMoveHandler` (ClientItemMove), `ItemSplitHandler` (ClientItemSplit),
  `ItemDeleteHandler` (ClientItemDelete).
  """

  alias BezgelorProtocol.PacketWriter
  alias BezgelorProtocol.Packets.World.ServerItemError
  alias BezgelorWorld.Inventory
  alias BezgelorWorld.Zone.Instance, as: ZoneInstance

  require Logger

  @doc """
  Run `operation` (model -> `{:ok, model}` | `{:error, %ServerItemError{}}` |
  `{:ignore, reason}`) for the session's character.
  """
  @spec run(map(), String.t(), (Inventory.t() -> term())) :: {:ok, map()} | tuple()
  def run(state, label, operation) do
    session = state.session_data

    case session[:character_id] do
      nil ->
        {:ok, state}

      character_id ->
        result =
          try do
            operation.(Inventory.load(character_id))
          rescue
            # NexusForever logs the exception and leaves the inventory as is.
            error -> {:ignore, Exception.message(error)}
          end

        case result do
          {:ok, model} ->
            case Inventory.commit(model) do
              {:ok, packets} ->
                if Inventory.equipment_changed?(model), do: refresh_equipment(session)
                reply(packets, state)

              {:error, reason} ->
                Logger.warning("[Inventory] #{label} failed to save: #{inspect(reason)}")
                {:ok, state}
            end

          {:error, %ServerItemError{} = error} ->
            reply([error], state)

          {:ignore, reason} ->
            Logger.warning("[Inventory] #{label} ignored: #{inspect(reason)}")
            {:ok, state}
        end
    end
  end

  @doc "Reply with packet structs, world-encrypted, in order."
  def reply([], state), do: {:ok, state}

  def reply(packets, state) do
    encoded =
      Enum.map(packets, fn packet ->
        module = packet.__struct__
        {:ok, writer} = module.write(packet, PacketWriter.new())
        {module.opcode(), PacketWriter.to_binary(writer)}
      end)

    {:reply_multi_world_encrypted, encoded, state}
  end

  defp refresh_equipment(session) do
    with world_id when not is_nil(world_id) <- session[:world_id],
         guid when not is_nil(guid) <- session[:entity_guid] do
      ZoneInstance.refresh_equipment({world_id, session[:instance_id] || 1}, guid)
    end
  end
end
