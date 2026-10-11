defmodule BezgelorWorld.Handler.LoreHandler do
  @moduledoc """
  The client's Galactic Archive messages.

    * `ArchiveViewed` - ClientGalacticArchiveViewed (0x0105), sent by the
      archive window's `Article:SetViewed()` when the player reads an article:
      the article's viewed flags become its unlocked flags and the client is
      sent the article again (it stores the viewed word as sent).
    * `ArchiveUnlock` - ClientGalacticArchiveUnlock (0x0103): no Lua function
      of the client sends it (the client's own debug or GM tooling does). The
      server unlocks archive entries by its rules (quests, path missions,
      achievements); a request to unlock one is refused and logged. NexusForever
      handles neither message.
  """

  defmodule ArchiveViewed do
    @moduledoc false
    @behaviour BezgelorProtocol.Handler

    alias BezgelorProtocol.PacketReader
    alias BezgelorProtocol.Packets.World.Lore.ClientArchiveViewed
    alias BezgelorWorld.Progress

    require Logger

    @impl true
    def handle(payload, state) do
      session = state.session_data

      with {:ok, %ClientArchiveViewed{article_id: article_id}, _} <- ClientArchiveViewed.read(PacketReader.new(payload)),
           character_id when is_integer(character_id) <- session[:character_id],
           true <- Map.get(session, :in_world, false) do
        case Progress.command(character_id, {:view_archive_article, article_id}) do
          :ok -> :ok
          {:error, reason} -> Logger.warning("[Lore] Character #{character_id} viewed archive article #{article_id}: refused (#{inspect(reason)})")
        end
      else
        {:error, reason} -> Logger.warning("[Lore] Could not parse ClientGalacticArchiveViewed: #{inspect(reason)}")
        _ -> Logger.debug("[Lore] ClientGalacticArchiveViewed while not in the world")
      end

      {:ok, state}
    end
  end

  defmodule ArchiveUnlock do
    @moduledoc false
    @behaviour BezgelorProtocol.Handler

    alias BezgelorProtocol.PacketReader
    alias BezgelorProtocol.Packets.World.Lore.ClientArchiveUnlock

    require Logger

    @impl true
    def handle(payload, state) do
      case ClientArchiveUnlock.read(PacketReader.new(payload)) do
        {:ok, %ClientArchiveUnlock{article_id: article_id}, _} ->
          Logger.warning(
            "[Lore] Character #{state.session_data[:character_id]} asked to unlock archive article #{article_id}: " <>
              "refused, the server unlocks entries by quests, path missions and achievements"
          )

          :telemetry.execute([:bezgelor, :lore, :archive_unlock_refused], %{count: 1}, %{})

        {:error, reason} ->
          Logger.warning("[Lore] Could not parse ClientGalacticArchiveUnlock: #{inspect(reason)}")
      end

      {:ok, state}
    end
  end
end
