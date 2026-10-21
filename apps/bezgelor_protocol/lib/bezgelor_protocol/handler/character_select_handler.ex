defmodule BezgelorProtocol.Handler.CharacterSelectHandler do
  @moduledoc """
  Handler for ClientCharacterSelect packets.

  Validates character ownership and initiates world entry.
  Sends ServerWorldEnter with character spawn location.

  ## Flow

  1. Validate character belongs to authenticated account
  2. Update character's last_online timestamp
  3. Get spawn location (saved position or default)
  4. Send ServerWorldEnter + initialization packets
  5. Client loads world and sends ClientEnteredWorld
  """

  @behaviour BezgelorProtocol.Handler
  alias BezgelorProtocol.Packets.World.ClientCharacterSelect
  alias BezgelorProtocol.{MapEntry, PacketReader}
  alias BezgelorDb.Characters
  alias BezgelorCore.Zone

  @compile {:no_warn_undefined, [BezgelorWorld.Instances]}

  require Logger

  @impl true
  def handle(payload, state) do
    reader = PacketReader.new(payload)

    case ClientCharacterSelect.read(reader) do
      {:ok, packet, _reader} ->
        select_character(packet, state)

      {:error, reason} ->
        Logger.warning("Failed to parse ClientCharacterSelect: #{inspect(reason)}")
        {:error, reason}
    end
  end

  defp select_character(packet, state) do
    account_id = state.session_data[:account_id]

    if is_nil(account_id) do
      Logger.warning("Character select attempted without authenticated account")
      {:error, :not_authenticated}
    else
      do_select(account_id, packet.character_id, state)
    end
  end

  defp do_select(account_id, character_id, state) do
    # A quick relog: the last session's queued writes land first (BezgelorDb.WriteBehind).
    if is_integer(character_id), do: BezgelorDb.WriteBehind.flush(character_id)

    case Characters.get_character(account_id, character_id) do
      nil ->
        Logger.warning(
          "Character #{character_id} not found or doesn't belong to account #{account_id}"
        )

        {:error, :character_not_found}

      character ->
        # Rested experience earned while offline (before last_online moves on).
        character = accrue_rest(character)

        # Update last login time
        {:ok, _updated} = Characters.update_last_online(character)

        # Debug: log appearance data
        if character.appearance do
          Logger.debug("Character appearance visuals: #{inspect(character.appearance.visuals)}")
          Logger.debug("Character appearance bones: #{inspect(character.appearance.bones)}")
        else
          Logger.warning("Character #{character.id} has no appearance data!")
        end

        # Get spawn location. In an instanced world: back into the instance it
        # logged out in (if it still runs and may be entered), else its return
        # location (BezgelorWorld.Instances).
        {spawn, session_changes} = BezgelorWorld.Instances.login_spawn(character, Zone.spawn_location(character))
        state = %{state | session_data: Map.merge(state.session_data, session_changes)}

        # NexusForever Player.OnAddToMap (the same packets go out on every
        # teleport): ServerChangeWorld, the player's entity, ServerPlayerCreate, ...
        {packets, state} = MapEntry.add_to_map(state, character, spawn)

        # Set character metadata for log tracing
        Logger.metadata(char: character.name, character_id: character.id)

        Logger.info(
          "Account #{account_id} entering world with character '#{character.name}' (ID: #{character.id})"
        )

        # The player joins its zone instance at world entry (WorldEntryHandler),
        # once the client has loaded the world.
        {:reply_multi_world_encrypted, packets, state}
    end
  end

  defp accrue_rest(character) do
    pool = character.rest_bonus_xp || 0

    rest =
      BezgelorProtocol.RestedXp.accrue(
        pool,
        character.level || 1,
        BezgelorProtocol.RestedXp.offline_seconds(character)
      )

    if rest != pool do
      :ok = Characters.set_experience(character.id, character.total_xp || 0, character.level || 1, rest)
      Logger.info("Character #{character.id} rested: #{pool} -> #{rest} rest experience")
    end

    %{character | rest_bonus_xp: rest}
  rescue
    _ -> character
  end
end
