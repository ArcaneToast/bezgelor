defmodule BezgelorWorld.Handler.PlayerInfoHandler do
  @moduledoc """
  ClientPlayerInfoRequest (0x0597), NexusForever `ClientPlayerInfoRequestHandler`
  (which asks its character server): who is this character identity? The client
  asks wherever it has only an identity: the sender of a mail, a loot roller,
  the bank log. The reply for the types NexusForever answers "basic" is
  `ServerPlayerInfoBasicResponse` (result, identity, name, faction).

  Identities of system mail senders (GM mail from "Quartermaster", ids from
  `Rules.system_identity_base/0`) answer with that name and no faction, so the
  client can show a sender name that isn't a character.

  The full response (class, path, level, last online) for friends, rivals and
  neighbours belongs to the social port.
  """
  @behaviour BezgelorProtocol.Handler

  alias BezgelorDb.Characters
  alias BezgelorDb.Mail, as: MailDb
  alias BezgelorProtocol.PacketReader
  alias BezgelorProtocol.Packets.World.{ClientPlayerInfoRequest, ServerPlayerInfoBasicResponse}
  alias BezgelorWorld.Handler.InventoryHandler
  alias BezgelorWorld.Mail.Rules

  require Logger

  # Result codes (NexusForever PlayerInfoBase)
  @ok 0
  @not_found 1

  @impl true
  def handle(payload, state) do
    case ClientPlayerInfoRequest.read(PacketReader.new(payload)) do
      {:ok, %ClientPlayerInfoRequest{type: type} = request, _} ->
        if type in ClientPlayerInfoRequest.basic_types() do
          InventoryHandler.reply([basic_response(request)], state)
        else
          Logger.debug("[PlayerInfo] request type #{type} for #{request.id} not handled")
          {:ok, state}
        end

      {:error, reason} ->
        Logger.warning("[PlayerInfo] Could not parse ClientPlayerInfoRequest: #{inspect(reason)}")
        {:ok, state}
    end
  end

  @doc "The basic response for a request."
  @spec basic_response(struct()) :: struct()
  def basic_response(%ClientPlayerInfoRequest{realm_id: realm, id: id}) do
    base = %ServerPlayerInfoBasicResponse{realm_id: realm, id: id}

    case Rules.system_sender_row(id) do
      nil -> character(base, id)
      row -> system_sender(base, row)
    end
  end

  defp character(base, id) do
    case Characters.get_character(id) do
      nil -> %{base | result_code: @not_found}
      c -> %{base | result_code: @ok, name: c.name, faction: c.faction_id || 0}
    end
  end

  defp system_sender(base, row) do
    case MailDb.get_sender(row) do
      nil -> %{base | result_code: @not_found}
      sender -> %{base | result_code: @ok, name: sender.name}
    end
  end
end
