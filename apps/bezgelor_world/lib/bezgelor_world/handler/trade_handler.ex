defmodule BezgelorWorld.Handler.TradeHandler do
  @moduledoc """
  The player-to-player trade messages (`BezgelorProtocol.Packets.World.ClientP2PTrading`),
  passed on to the trade (`BezgelorWorld.Trade`). NexusForever has no handlers for
  them. Handlers aren't told their opcode, so there is one module per message,
  registered in `BezgelorWorld.HandlerRegistration`.
  """

  alias BezgelorProtocol.Packets.World.ClientP2PTrading
  alias BezgelorWorld.Trade

  require Logger

  @doc false
  # Parse `payload` as `opcode` for a player in the world and run `fun.(message, context)`.
  def dispatch(opcode, payload, state, fun) do
    session = state.session_data

    with {:ok, message} <- ClientP2PTrading.read(opcode, payload),
         %{id: character_id, name: name} <- session[:character],
         world_id when not is_nil(world_id) <- session[:world_id],
         guid when not is_nil(guid) <- session[:entity_guid] do
      Logger.debug("[Trade] #{opcode} from #{name}: #{inspect(message)}", character_id: character_id)

      fun.(message, %{
        character_id: character_id,
        name: name,
        guid: guid,
        connection: self(),
        world_id: world_id,
        instance_id: session[:instance_id] || 1
      })

      {:ok, state}
    else
      {:error, reason} ->
        Logger.warning("[Trade] Could not parse #{opcode}: #{inspect(reason)}")
        {:ok, state}

      _ ->
        Logger.debug("[Trade] #{opcode} while not in the world")
        {:ok, state}
    end
  end

  # The request a message becomes for a trade already running.
  defp request(:client_p2p_trading_accept_invite, _message), do: :accept_invite
  defp request(:client_p2p_trading_decline_invite, _message), do: :decline_invite
  defp request(:client_p2p_trading_add_item, %{item_guid: guid}), do: {:add_item, guid}
  defp request(:client_p2p_trading_remove_item, %{item_guid: guid}), do: {:remove_item, guid}
  defp request(:client_p2p_trading_set_money, %{credits: credits}), do: {:set_money, credits}
  defp request(:client_p2p_trading_commit, _message), do: :commit
  defp request(:client_p2p_trading_cancel_trade, _message), do: :cancel

  @doc false
  def run(:client_p2p_trading_initiate_trade, %{target_unit_id: target}, context) do
    case Trade.initiate(context, target) do
      :ok -> :ok
      {:error, reason} -> Logger.debug("[Trade] initiate ignored: #{inspect(reason)}", character_id: context.character_id)
    end
  end

  def run(opcode, message, context) do
    if Trade.request(context.character_id, request(opcode, message)) == :no_trade do
      Logger.debug("[Trade] #{opcode} without a trade", character_id: context.character_id)
    end
  end

  # One handler module per message (`TradeHandler.Initiate`, ...).
  for {name, opcode} <- [
        Initiate: :client_p2p_trading_initiate_trade,
        Accept: :client_p2p_trading_accept_invite,
        Decline: :client_p2p_trading_decline_invite,
        AddItem: :client_p2p_trading_add_item,
        RemoveItem: :client_p2p_trading_remove_item,
        SetMoney: :client_p2p_trading_set_money,
        Commit: :client_p2p_trading_commit,
        Cancel: :client_p2p_trading_cancel_trade
      ] do
    Module.create(
      Module.concat(__MODULE__, name),
      quote do
        @moduledoc false
        @behaviour BezgelorProtocol.Handler

        @impl true
        def handle(payload, state) do
          BezgelorWorld.Handler.TradeHandler.dispatch(unquote(opcode), payload, state, fn message, context ->
            BezgelorWorld.Handler.TradeHandler.run(unquote(opcode), message, context)
          end)
        end
      end,
      Macro.Env.location(__ENV__)
    )
  end
end
