defmodule BezgelorWorld.Handler.DuelHandler do
  @moduledoc """
  Duel messages (`BezgelorProtocol.Packets.World.ClientDuel`), forwarded to
  the player's zone instance (`BezgelorWorld.Zone.DuelHooks`). NexusForever has
  no handlers for them. Handlers aren't told their opcode, so there's one
  module per message, registered in `BezgelorWorld.HandlerRegistration`.

  ClientSetIgnoreDuelRequests also persists the setting (CharacterFlag
  IgnoreDuelRequests 0x8, NexusForever `Player.SetFlag`) and answers with
  ServerCharacterFlagsUpdated, as NexusForever's SetFlag does.
  """

  alias BezgelorDb.Characters
  alias BezgelorProtocol.PacketWriter
  alias BezgelorProtocol.Packets.World.{ClientDuel, ServerCharacterFlagsUpdated}
  alias BezgelorWorld.Zone.{DuelHooks, Instance}

  require Logger

  @doc false
  # Parse `payload` as `opcode` and forward `request` (or `fun.(message)`) to the zone.
  def dispatch(opcode, payload, state, request) do
    with {:ok, message} <- ClientDuel.read(opcode, payload),
         world_id when not is_nil(world_id) <- state.session_data[:world_id],
         guid when not is_nil(guid) <- state.session_data[:entity_guid] do
      request = if is_function(request, 1), do: request.(message), else: request
      Logger.debug("[Duel] #{opcode} from #{guid}: #{inspect(message)}")
      Instance.duel({world_id, state.session_data[:instance_id] || 1}, guid, request)
      {:ok, message}
    else
      {:error, reason} ->
        Logger.warning("[Duel] Could not parse #{opcode}: #{inspect(reason)}")
        :error

      _ ->
        Logger.debug("[Duel] #{opcode} while not in the world")
        :error
    end
  end

  defmodule Initiate do
    @moduledoc false
    @behaviour BezgelorProtocol.Handler
    alias BezgelorWorld.Handler.DuelHandler

    @impl true
    def handle(payload, state) do
      DuelHandler.dispatch(:client_duel_initate, payload, state, :initiate)
      {:ok, state}
    end
  end

  defmodule Accept do
    @moduledoc false
    @behaviour BezgelorProtocol.Handler
    alias BezgelorWorld.Handler.DuelHandler

    @impl true
    def handle(payload, state) do
      DuelHandler.dispatch(:client_duel_accept, payload, state, :accept)
      {:ok, state}
    end
  end

  defmodule Decline do
    @moduledoc false
    @behaviour BezgelorProtocol.Handler
    alias BezgelorWorld.Handler.DuelHandler

    @impl true
    def handle(payload, state) do
      DuelHandler.dispatch(:client_duel_decline, payload, state, :decline)
      {:ok, state}
    end
  end

  defmodule Forfeit do
    @moduledoc false
    @behaviour BezgelorProtocol.Handler
    alias BezgelorWorld.Handler.DuelHandler

    @impl true
    def handle(payload, state) do
      DuelHandler.dispatch(:client_duel_forfeit, payload, state, :forfeit)
      {:ok, state}
    end
  end

  defmodule SetIgnore do
    @moduledoc false
    @behaviour BezgelorProtocol.Handler
    alias BezgelorWorld.Handler.DuelHandler

    @impl true
    def handle(payload, state) do
      case DuelHandler.dispatch(
             :client_set_ignore_duel_requests,
             payload,
             state,
             &{:ignore, &1.ignore}
           ) do
        {:ok, %{ignore: ignore?}} -> DuelHandler.save_ignore(state, ignore?)
        :error -> {:ok, state}
      end
    end
  end

  @doc false
  # Persist the setting, keep the session's character in step (teleports
  # re-send its flags) and confirm it to the client.
  def save_ignore(state, ignore?) do
    character = state.session_data[:character]

    case character && Characters.set_flag(character.id, DuelHooks.ignore_flag(), ignore?) do
      {:ok, flags} ->
        Logger.info(
          "[Duel] #{character.name} #{if ignore?, do: "ignores", else: "accepts"} duel requests",
          character_id: character.id
        )

        :telemetry.execute([:bezgelor, :duel, :ignore_setting], %{count: 1}, %{ignore: ignore?})
        state = put_in(state.session_data[:character], %{character | flags: flags})

        {:ok, writer} =
          ServerCharacterFlagsUpdated.write(
            %ServerCharacterFlagsUpdated{flags: flags},
            PacketWriter.new()
          )

        {:reply, :server_character_flags_updated, PacketWriter.to_binary(writer), state}

      other ->
        Logger.warning("[Duel] Could not save the ignore-duels setting: #{inspect(other)}")
        {:ok, state}
    end
  end
end
