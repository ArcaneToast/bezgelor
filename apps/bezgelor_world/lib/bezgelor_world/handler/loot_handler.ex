defmodule BezgelorWorld.Handler.LootHandler do
  @moduledoc """
  Loot messages (`BezgelorProtocol.Packets.World.ClientLoot`), forwarded to the
  player's zone instance (`BezgelorWorld.Zone.Loot`). NexusForever defines
  these messages but handles none. One module per message (handlers aren't
  told their opcode), registered in `BezgelorWorld.HandlerRegistration`.
  """

  alias BezgelorProtocol.Packets.World.ClientLoot
  alias BezgelorWorld.Zone.Instance

  require Logger

  @doc false
  def dispatch(opcode, payload, state, to_request) do
    with {:ok, message} <- ClientLoot.read(opcode, payload),
         world_id when not is_nil(world_id) <- state.session_data[:world_id],
         guid when not is_nil(guid) <- state.session_data[:entity_guid] do
      Logger.debug("[Loot] #{opcode} from #{guid}: #{inspect(message)}")
      Instance.loot({world_id, state.session_data[:instance_id] || 1}, guid, to_request.(message))
      {:ok, message}
    else
      {:error, reason} ->
        Logger.warning("[Loot] Could not parse #{opcode}: #{inspect(reason)}")
        :error

      _ ->
        Logger.debug("[Loot] #{opcode} while not in the world")
        :error
    end
  end

  defmodule LootItem do
    @moduledoc false
    @behaviour BezgelorProtocol.Handler
    alias BezgelorWorld.Handler.LootHandler

    @impl true
    def handle(payload, state) do
      LootHandler.dispatch(:client_loot_item, payload, state, &{:loot_item, &1.loot_unit_id})
      {:ok, state}
    end
  end

  defmodule Vacuum do
    @moduledoc false
    @behaviour BezgelorProtocol.Handler
    alias BezgelorWorld.Handler.LootHandler

    @impl true
    def handle(payload, state) do
      LootHandler.dispatch(:client_loot_vacuum, payload, state, fn _ -> :vacuum end)
      {:ok, state}
    end
  end

  defmodule RollAction do
    @moduledoc false
    @behaviour BezgelorProtocol.Handler
    alias BezgelorWorld.Handler.LootHandler

    @impl true
    def handle(payload, state) do
      LootHandler.dispatch(:client_loot_roll_action, payload, state, &{:roll, &1.loot_unit_id, &1.action})
      {:ok, state}
    end
  end

  defmodule AssignMaster do
    @moduledoc false
    @behaviour BezgelorProtocol.Handler
    alias BezgelorWorld.Handler.LootHandler

    @impl true
    def handle(payload, state) do
      LootHandler.dispatch(:client_loot_assign_master, payload, state, &{:assign, &1.loot_unit_id, &1.character_id})
      {:ok, state}
    end
  end
end
