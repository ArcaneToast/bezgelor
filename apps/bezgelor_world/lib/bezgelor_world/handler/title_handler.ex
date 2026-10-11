defmodule BezgelorWorld.Handler.TitleHandler do
  @moduledoc """
  ClientTitleSet (0x078E): the player chooses its active title in the
  Character window (`CharacterTitle.SetTitle`; 0 clears it). Port of
  NexusForever `ClientTitleSetHandler` -> `TitleManager.ActiveTitleId`:

    * the title must be one the player owns and hasn't lost, else the request
      is ignored (logged here);
    * a changed title is stored and shown to everyone in the zone
      (ServerTitleSet) by `BezgelorWorld.Progress`.
  """
  @behaviour BezgelorProtocol.Handler

  alias BezgelorProtocol.PacketReader
  alias BezgelorProtocol.Packets.World.ClientTitleSet
  alias BezgelorWorld.Progress

  require Logger

  @impl true
  def handle(payload, state) do
    session = state.session_data

    with {:ok, %ClientTitleSet{title_id: title_id}, _reader} <- ClientTitleSet.read(PacketReader.new(payload)),
         character_id when is_integer(character_id) <- session[:character_id],
         true <- Map.get(session, :in_world, false) do
      case Progress.command(character_id, {:set_active_title, title_id}) do
        :ok -> :ok
        {:error, reason} -> Logger.warning("[Title] Character #{character_id} set title #{title_id} refused: #{inspect(reason)}")
      end
    else
      {:error, reason} -> Logger.warning("[Title] Could not parse ClientTitleSet: #{inspect(reason)}")
      _ -> Logger.debug("[Title] ClientTitleSet while not in the world")
    end

    {:ok, state}
  end
end
