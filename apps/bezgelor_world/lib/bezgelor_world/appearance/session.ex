defmodule BezgelorWorld.Appearance.Session do
  @moduledoc """
  What the account, costume and pet handlers share: the context a request runs
  in (`ctx/1`, built from the connection's session data), reading a message with
  one of the `Client*` readers, and carrying out the effects an operation asks
  for after it has stored its change (`finish/3`).

  Handlers run in the connection process. A request while the player isn't in
  the world, or whose message can't be read, is logged and ignored, as the other
  handlers do.
  """

  alias BezgelorDb.Characters
  alias BezgelorWorld.Handler.InventoryHandler
  alias BezgelorWorld.Zone.Instance, as: ZoneInstance

  require Logger

  @doc """
  Read `payload` with `reader.(opcode, payload)` and run `fun.(ctx, message)`,
  which returns `{packets, effects}`; reply with the packets and carry out the
  effects. `label` tags the log lines.
  """
  @spec run(atom(), module(), binary(), map(), (map(), map() -> {[struct()], [atom() | tuple()]})) ::
          tuple()
  def run(opcode, reader, payload, state, fun) do
    session = state.session_data

    with {:ok, message} <- reader.read(opcode, payload),
         character_id when is_integer(character_id) <- session[:character_id],
         true <- Map.get(session, :in_world, false) do
      ctx = ctx(state)
      Logger.metadata(character_id: character_id, account_id: session[:account_id])
      Logger.debug("[#{opcode}] #{inspect(message, limit: 20)}")
      {packets, effects} = fun.(ctx, message)
      finish(state, packets, effects)
    else
      {:error, reason} ->
        Logger.warning("[Appearance] could not read #{opcode}: #{inspect(reason)}")
        {:ok, state}

      _ ->
        Logger.debug("[Appearance] #{opcode} while not in the world")
        {:ok, state}
    end
  end

  @doc "The request context: account id, the stored character (current level), the connection."
  @spec ctx(map()) :: map()
  def ctx(state) do
    session = state.session_data

    character =
      case Characters.get_character(session[:account_id], session[:character_id]) do
        %{} = stored -> stored
        _ -> session[:character]
      end

    %{
      account_id: session[:account_id],
      character_id: session[:character_id],
      character: character,
      session: session
    }
  end

  @doc "Reply with `packets` and do what `effects` ask."
  @spec finish(map(), [struct()], [atom() | tuple()]) :: tuple()
  def finish(state, packets, effects) do
    Enum.each(effects, &effect(&1, state.session_data))
    InventoryHandler.reply(packets, state)
  end

  @doc "Carry out one effect an operation asked for."
  @spec effect(atom() | tuple(), map()) :: any()
  def effect(:visuals_changed, session) do
    with world_id when not is_nil(world_id) <- session[:world_id],
         guid when not is_nil(guid) <- session[:entity_guid] do
      ZoneInstance.refresh_visuals({world_id, session[:instance_id] || 1}, guid)
    end
  end

  def effect(:items_changed, session) do
    with world_id when not is_nil(world_id) <- session[:world_id],
         guid when not is_nil(guid) <- session[:entity_guid] do
      ZoneInstance.items_changed({world_id, session[:instance_id] || 1}, guid, :all)
    end
  end

  # An item taken from the account inventory into the bags (`Account.Items.take/2`): the store
  # objectives that ask for it (a designed stand-in, bez-5n9o).
  def effect({:redeemed, item_id}, session) do
    with world_id when not is_nil(world_id) <- session[:world_id],
         guid when not is_nil(guid) <- session[:entity_guid] do
      ZoneInstance.account_item_taken({world_id, session[:instance_id] || 1}, guid, item_id)
    end
  end

  def effect(_other, _session), do: :ok
end
