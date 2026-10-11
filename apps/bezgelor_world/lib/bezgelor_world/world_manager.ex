defmodule BezgelorWorld.WorldManager do
  @moduledoc """
  Manages active world sessions and entity state.

  ## Overview

  The WorldManager is responsible for:
  - Generating unique entity GUIDs
  - Tracking active player sessions
  - Managing entity registry
  - Coordinating visibility updates (future)

  For Phase 6, this is a simple registry. Future phases will add
  zones, visibility ranges, and multi-server coordination.

  ## Entity GUIDs

  GUIDs are 64-bit identifiers structured as:
  - Bits 60-63: Entity type (1=player, 2=creature, 3=object, 4=vehicle)
  - Bits 48-59: Reserved for server ID
  - Bits 0-47: Unique counter

  ## Session Tracking

  Each connected player has a session entry tracking:
  - Account ID
  - Character ID
  - Connection PID
  - Entity GUID

  ## Reads

  Sessions are mirrored into protected ETS tables (by account, plus bag
  indexes by entity guid and character id) that only this process writes.
  `get_session/1`, `get_session_by_entity_guid/1`, `get_session_by_character/1`,
  `list_sessions/0` and `session_count/0` read ETS directly, so combat and
  broadcast paths never queue behind this process or copy the whole session map.
  Writes that later reads depend on (`register_session/4`, `set_entity_guid/2`,
  `update_session_zone/3`) are synchronous so a caller sees its own write.
  """

  use GenServer

  require Logger

  @type session :: %{
          character_id: non_neg_integer(),
          character_name: String.t() | nil,
          connection_pid: pid(),
          entity_guid: non_neg_integer() | nil,
          zone_id: non_neg_integer() | nil,
          instance_id: non_neg_integer() | nil
        }

  @type state :: %{
          sessions: %{non_neg_integer() => session()},
          name_to_account: %{String.t() => non_neg_integer()},
          zone_index: %{{non_neg_integer(), non_neg_integer()} => MapSet.t(non_neg_integer())},
          entities: %{non_neg_integer() => any()}
        }

  # Lock-free unit id counter (:atomics in :persistent_term). Spawning a world
  # allocates tens of thousands of ids; routing each through this GenServer made it
  # a startup bottleneck that starved session lookups and broadcasts.
  @guid_counter_key {__MODULE__, :guid_counter}

  # ETS mirrors of the session map (owned and written by this process).
  @sessions_table Module.concat(__MODULE__, Sessions)
  @guid_index Module.concat(__MODULE__, SessionsByGuid)
  @character_index Module.concat(__MODULE__, SessionsByCharacter)

  ## Client API

  @doc "Start the WorldManager."
  def start_link(opts \\ []) do
    GenServer.start_link(__MODULE__, opts, name: __MODULE__)
  end

  @doc """
  Generate a unique uint32 unit id for a non-player entity.

  See `BezgelorCore.EntityId` for the id ranges. Player ids come from
  `BezgelorCore.EntityId.player/1`.
  """
  @spec generate_guid(:creature | :object | :vehicle | :corpse) :: non_neg_integer()
  def generate_guid(entity_type) when entity_type in [:creature, :object, :vehicle, :corpse] do
    counter = :atomics.add_get(guid_counter(), 1, 1)
    BezgelorCore.EntityId.build(entity_type, counter)
  end

  # The counter survives WorldManager restarts so ids of live entities are never reused.
  defp guid_counter do
    case :persistent_term.get(@guid_counter_key, nil) do
      nil ->
        ref = :atomics.new(1, signed: false)
        :persistent_term.put(@guid_counter_key, ref)
        ref

      ref ->
        ref
    end
  end

  @doc "Register a player session."
  @spec register_session(non_neg_integer(), non_neg_integer(), String.t() | nil, pid()) :: :ok
  def register_session(account_id, character_id, character_name, connection_pid) do
    GenServer.call(
      __MODULE__,
      {:register_session, account_id, character_id, character_name, connection_pid}
    )
  end

  @doc "Update session with entity GUID."
  @spec set_entity_guid(non_neg_integer(), non_neg_integer()) :: :ok
  def set_entity_guid(account_id, entity_guid) do
    GenServer.call(__MODULE__, {:set_entity_guid, account_id, entity_guid})
  end

  @doc "Update session zone/instance for chat routing."
  @spec update_session_zone(non_neg_integer(), non_neg_integer(), non_neg_integer()) :: :ok
  def update_session_zone(account_id, zone_id, instance_id) do
    GenServer.call(__MODULE__, {:update_session_zone, account_id, zone_id, instance_id})
  end

  @doc """
  Unregister a player session.

  When `connection_pid` is given, the session is only removed if it still
  belongs to that connection, so a disconnecting connection can't remove the
  session a fast relog of the same account has already registered.
  """
  @spec unregister_session(non_neg_integer(), pid() | nil) :: :ok
  def unregister_session(account_id, connection_pid \\ nil) do
    GenServer.cast(__MODULE__, {:unregister_session, account_id, connection_pid})
  end

  @doc "Get session info for an account."
  @spec get_session(non_neg_integer()) :: session() | nil
  def get_session(account_id) do
    case :ets.lookup(@sessions_table, account_id) do
      [{_account_id, session}] -> session
      [] -> nil
    end
  rescue
    ArgumentError -> nil
  end

  @doc "Get all active sessions."
  @spec list_sessions() :: %{non_neg_integer() => session()}
  def list_sessions do
    Map.new(:ets.tab2list(@sessions_table))
  rescue
    ArgumentError -> %{}
  end

  @doc "Get session count."
  @spec session_count() :: non_neg_integer()
  def session_count do
    case :ets.info(@sessions_table, :size) do
      :undefined -> 0
      size -> size
    end
  end

  @doc "Broadcast chat to nearby players."
  @spec broadcast_chat(
          non_neg_integer(),
          String.t(),
          atom(),
          String.t(),
          {float(), float(), float()}
        ) :: :ok
  def broadcast_chat(sender_guid, sender_name, channel, message, position) do
    GenServer.cast(
      __MODULE__,
      {:broadcast_chat, sender_guid, sender_name, channel, message, position}
    )
  end

  @doc "Send whisper to a specific player by name."
  @spec send_whisper(non_neg_integer(), String.t(), String.t(), String.t()) ::
          :ok | {:error, :player_not_found | :player_offline}
  def send_whisper(sender_guid, sender_name, target_name, message) do
    GenServer.call(__MODULE__, {:send_whisper, sender_guid, sender_name, target_name, message})
  end

  @doc "Find session by character name."
  @spec find_session_by_name(String.t()) :: {non_neg_integer(), session()} | nil
  def find_session_by_name(character_name) do
    GenServer.call(__MODULE__, {:find_session_by_name, character_name})
  end

  @doc "Get session info by character ID."
  @spec get_session_by_character(non_neg_integer()) :: session() | nil
  def get_session_by_character(character_id), do: lookup_indexed(@character_index, character_id)

  @doc "Get all sessions in a specific zone instance."
  @spec get_zone_instance_sessions(non_neg_integer(), non_neg_integer()) :: [session()]
  def get_zone_instance_sessions(zone_id, instance_id) do
    GenServer.call(__MODULE__, {:get_zone_instance_sessions, zone_id, instance_id})
  end

  @doc "Get all sessions in a zone (all instances)."
  @spec get_zone_sessions(non_neg_integer()) :: [session()]
  def get_zone_sessions(zone_id) do
    GenServer.call(__MODULE__, {:get_zone_sessions, zone_id})
  end

  @doc "Get session info by entity GUID."
  @spec get_session_by_entity_guid(non_neg_integer()) :: session() | nil
  def get_session_by_entity_guid(entity_guid), do: lookup_indexed(@guid_index, entity_guid)

  defp lookup_indexed(index, key) do
    index
    |> :ets.lookup(key)
    |> Enum.find_value(fn {_key, account_id} -> get_session(account_id) end)
  rescue
    ArgumentError -> nil
  end

  @doc "Send a packet to a specific connection process."
  @spec send_packet(pid(), atom(), binary()) :: :ok
  def send_packet(connection_pid, opcode, packet_data) do
    GenServer.cast(connection_pid, {:send_packet, opcode, packet_data})
    :ok
  end

  ## Server Callbacks

  @impl true
  def init(_opts) do
    state = %{
      sessions: %{},
      name_to_account: %{},
      zone_index: %{},
      entities: %{}
    }

    # Create the id counter here (once per VM) so concurrent first callers can't race.
    _ = guid_counter()

    :ets.new(@sessions_table, [:set, :protected, :named_table, read_concurrency: true])
    :ets.new(@guid_index, [:bag, :protected, :named_table, read_concurrency: true])
    :ets.new(@character_index, [:bag, :protected, :named_table, read_concurrency: true])

    Logger.info("WorldManager started")
    {:ok, state}
  end

  @impl true
  def handle_call(
        {:register_session, account_id, character_id, character_name, connection_pid},
        _from,
        state
      ) do
    session = %{
      character_id: character_id,
      character_name: character_name,
      connection_pid: connection_pid,
      entity_guid: nil,
      zone_id: nil,
      instance_id: nil
    }

    state = put_session(state, account_id, session)

    # Maintain name index for O(1) lookup
    name_to_account =
      if character_name do
        Map.put(state.name_to_account, String.downcase(character_name), account_id)
      else
        state.name_to_account
      end

    Logger.debug("Registered session for account #{account_id}, character #{character_name}")
    {:reply, :ok, %{state | name_to_account: name_to_account}}
  end

  @impl true
  def handle_call({:find_session_by_name, character_name}, _from, state) do
    # O(1) lookup using name index
    result =
      case Map.get(state.name_to_account, String.downcase(character_name)) do
        nil ->
          nil

        account_id ->
          case Map.get(state.sessions, account_id) do
            nil -> nil
            session -> {account_id, session}
          end
      end

    {:reply, result, state}
  end

  @impl true
  def handle_call({:get_zone_instance_sessions, zone_id, instance_id}, _from, state) do
    # O(1) lookup using zone index
    sessions =
      case Map.get(state.zone_index, {zone_id, instance_id}) do
        nil ->
          []

        account_ids ->
          account_ids
          |> MapSet.to_list()
          |> Enum.map(&Map.get(state.sessions, &1))
          |> Enum.reject(&is_nil/1)
      end

    {:reply, sessions, state}
  end

  @impl true
  def handle_call({:get_zone_sessions, zone_id}, _from, state) do
    # Get all sessions across all instances of this zone
    sessions =
      state.zone_index
      |> Enum.filter(fn {{zid, _instance_id}, _account_ids} -> zid == zone_id end)
      |> Enum.flat_map(fn {_key, account_ids} -> MapSet.to_list(account_ids) end)
      |> Enum.uniq()
      |> Enum.map(&Map.get(state.sessions, &1))
      |> Enum.reject(&is_nil/1)

    {:reply, sessions, state}
  end

  @impl true
  def handle_call({:send_whisper, sender_guid, sender_name, target_name, message}, _from, state) do
    result =
      case find_session_by_name_in_state(state.sessions, state.name_to_account, target_name) do
        nil ->
          {:error, :player_not_found}

        {_account_id, session} ->
          # Send the whisper to target's connection
          send_chat_to_connection(
            session.connection_pid,
            sender_guid,
            sender_name,
            :whisper,
            message
          )

          :ok
      end

    {:reply, result, state}
  end

  @impl true
  def handle_call({:set_entity_guid, account_id, entity_guid}, _from, state) do
    state =
      case Map.get(state.sessions, account_id) do
        nil -> state
        session -> put_session(state, account_id, %{session | entity_guid: entity_guid})
      end

    {:reply, :ok, state}
  end

  @impl true
  def handle_call({:update_session_zone, account_id, zone_id, instance_id}, _from, state) do
    case Map.get(state.sessions, account_id) do
      nil ->
        {:reply, :ok, state}

      session ->
        # Remove from old zone index if exists
        zone_index =
          remove_from_zone_index(
            state.zone_index,
            account_id,
            session.zone_id,
            session.instance_id
          )

        # Add to new zone index
        zone_index = add_to_zone_index(zone_index, account_id, zone_id, instance_id)

        # Update session
        session = %{session | zone_id: zone_id, instance_id: instance_id}
        state = put_session(state, account_id, session)

        {:reply, :ok, %{state | zone_index: zone_index}}
    end
  end

  @impl true
  def handle_cast({:unregister_session, account_id, connection_pid}, state) do
    case Map.get(state.sessions, account_id) do
      %{connection_pid: owner} when is_pid(connection_pid) and owner != connection_pid ->
        Logger.debug("Kept session for account #{account_id}: owned by a newer connection")
        {:noreply, state}

      session ->
        {:noreply, drop_session(state, account_id, session)}
    end
  end

  @impl true
  def handle_cast({:broadcast_chat, sender_guid, sender_name, channel, message, _position}, state) do
    # Find sender session to get their zone
    sender_session = get_session_by_entity_guid(sender_guid)

    # Get target sessions based on channel type
    target_sessions = get_chat_targets(state, sender_session, channel)

    # Send to all targets except sender
    Enum.each(target_sessions, fn session ->
      if session.entity_guid != sender_guid do
        send_chat_to_connection(
          session.connection_pid,
          sender_guid,
          sender_name,
          channel,
          message
        )
      end
    end)

    {:noreply, state}
  end

  # Private

  # Store (or with nil, remove) an account's session in the state map and the
  # ETS mirrors. Index entries are removed by exact {key, account_id} so another
  # account sharing a key (tests reuse character ids) keeps its entry.
  defp put_session(state, account_id, session) do
    case Map.get(state.sessions, account_id) do
      nil -> :ok
      old -> unindex(account_id, old)
    end

    case session do
      nil ->
        :ets.delete(@sessions_table, account_id)
        %{state | sessions: Map.delete(state.sessions, account_id)}

      session ->
        :ets.insert(@sessions_table, {account_id, session})
        if session.entity_guid, do: :ets.insert(@guid_index, {session.entity_guid, account_id})

        if session.character_id,
          do: :ets.insert(@character_index, {session.character_id, account_id})

        %{state | sessions: Map.put(state.sessions, account_id, session)}
    end
  end

  defp unindex(account_id, old) do
    if old.entity_guid, do: :ets.delete_object(@guid_index, {old.entity_guid, account_id})

    if old.character_id,
      do: :ets.delete_object(@character_index, {old.character_id, account_id})

    :ok
  end

  defp drop_session(state, account_id, session) do
    # Remove from name index if session exists
    name_to_account =
      case session do
        %{character_name: name} when is_binary(name) ->
          Map.delete(state.name_to_account, String.downcase(name))

        _ ->
          state.name_to_account
      end

    # Remove from zone index if session exists
    zone_index =
      case session do
        %{zone_id: zone_id, instance_id: instance_id} when not is_nil(zone_id) ->
          remove_from_zone_index(state.zone_index, account_id, zone_id, instance_id)

        _ ->
          state.zone_index
      end

    state = put_session(state, account_id, nil)
    Logger.debug("Unregistered session for account #{account_id}")

    %{state | name_to_account: name_to_account, zone_index: zone_index}
  end

  defp find_session_by_name_in_state(sessions, name_to_account, character_name) do
    # O(1) lookup using name index
    case Map.get(name_to_account, String.downcase(character_name)) do
      nil ->
        nil

      account_id ->
        case Map.get(sessions, account_id) do
          nil -> nil
          session -> {account_id, session}
        end
    end
  end

  defp send_chat_to_connection(connection_pid, sender_guid, sender_name, channel, message) do
    # Send chat message to a connection process
    # The connection process should handle :send_chat message
    send(connection_pid, {:send_chat, sender_guid, sender_name, channel, message})
  end

  # Zone index management

  defp add_to_zone_index(zone_index, account_id, zone_id, instance_id) when not is_nil(zone_id) do
    key = {zone_id, instance_id || 0}

    Map.update(zone_index, key, MapSet.new([account_id]), fn accounts ->
      MapSet.put(accounts, account_id)
    end)
  end

  defp add_to_zone_index(zone_index, _account_id, nil, _instance_id), do: zone_index

  defp remove_from_zone_index(zone_index, account_id, zone_id, instance_id)
       when not is_nil(zone_id) do
    key = {zone_id, instance_id || 0}

    case Map.get(zone_index, key) do
      nil ->
        zone_index

      accounts ->
        new_accounts = MapSet.delete(accounts, account_id)

        if MapSet.size(new_accounts) == 0 do
          Map.delete(zone_index, key)
        else
          Map.put(zone_index, key, new_accounts)
        end
    end
  end

  defp remove_from_zone_index(zone_index, _account_id, nil, _instance_id), do: zone_index

  # Chat routing helpers

  defp get_chat_targets(state, sender_session, channel) do
    case channel do
      # Local channels - same zone instance only
      :say ->
        get_zone_instance_sessions_from_state(state, sender_session)

      # Zone-wide channels - same zone, all instances
      :yell ->
        get_zone_sessions_from_state(state, sender_session)

      :zone ->
        get_zone_sessions_from_state(state, sender_session)

      # Global channels - everyone
      :global ->
        Map.values(state.sessions)

      :trade ->
        Map.values(state.sessions)

      # Party/guild channels handled elsewhere, but fall back to global
      :party ->
        Map.values(state.sessions)

      :guild ->
        Map.values(state.sessions)

      # Default to global for unknown channels
      _ ->
        Map.values(state.sessions)
    end
  end

  defp get_zone_instance_sessions_from_state(state, nil), do: Map.values(state.sessions)

  defp get_zone_instance_sessions_from_state(state, %{zone_id: nil}),
    do: Map.values(state.sessions)

  defp get_zone_instance_sessions_from_state(state, %{zone_id: zone_id, instance_id: instance_id}) do
    key = {zone_id, instance_id || 0}

    case Map.get(state.zone_index, key) do
      nil ->
        []

      account_ids ->
        account_ids
        |> MapSet.to_list()
        |> Enum.map(&Map.get(state.sessions, &1))
        |> Enum.reject(&is_nil/1)
    end
  end

  defp get_zone_sessions_from_state(state, nil), do: Map.values(state.sessions)

  defp get_zone_sessions_from_state(state, %{zone_id: nil}), do: Map.values(state.sessions)

  defp get_zone_sessions_from_state(state, %{zone_id: zone_id}) do
    state.zone_index
    |> Enum.filter(fn {{zid, _instance_id}, _account_ids} -> zid == zone_id end)
    |> Enum.flat_map(fn {_key, account_ids} -> MapSet.to_list(account_ids) end)
    |> Enum.uniq()
    |> Enum.map(&Map.get(state.sessions, &1))
    |> Enum.reject(&is_nil/1)
  end
end
