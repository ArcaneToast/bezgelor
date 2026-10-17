defmodule BezgelorWorld.Handler.PlayerInfoHandlerTest do
  @moduledoc "Who is this identity? Characters and the names system mail comes from."
  use ExUnit.Case, async: false
  @moduletag no_client_data: :database

  import BezgelorWorld.MailFixtures

  alias BezgelorDb.Mail, as: Db
  alias BezgelorDb.Repo
  alias BezgelorProtocol.{PacketReader, PacketWriter}
  alias BezgelorProtocol.Packets.World.{ClientPlayerInfoRequest, ServerPlayerInfoBasicResponse}
  alias BezgelorWorld.Handler.PlayerInfoHandler
  alias BezgelorWorld.Mail.Rules

  @moduletag :database

  setup do
    :ok = Ecto.Adapters.SQL.Sandbox.checkout(Repo)
    Ecto.Adapters.SQL.Sandbox.mode(Repo, {:shared, self()})
    :ok
  end

  defp request(id, type) do
    PacketWriter.new()
    |> PacketWriter.write_bits(type, 4)
    |> PacketWriter.write_bits(1, 14)
    |> PacketWriter.write_uint64(id)
    |> PacketWriter.to_binary()
  end

  defp reply(id, type \\ 0) do
    {:reply_multi_world_encrypted, [{:server_player_info_basic_response, payload}], _state} =
      PlayerInfoHandler.handle(request(id, type), %{})

    payload
  end

  test "a character: name and faction" do
    p = player("Whois")
    payload = reply(p.character.id)

    r = PacketReader.new(payload)
    {:ok, 0, r} = PacketReader.read_bits(r, 3)
    {:ok, 1, r} = PacketReader.read_bits(r, 14)
    {:ok, id, r} = PacketReader.read_uint64(r)
    assert id == p.character.id
    {:ok, len, r} = PacketReader.read_bits(r, 16)
    assert len == String.length(p.character.name) + 1
    {:ok, utf16, r} = PacketReader.read_bytes(r, len * 2)

    assert :unicode.characters_to_binary(
             binary_part(utf16, 0, byte_size(utf16) - 2),
             {:utf16, :little}
           ) == p.character.name

    assert {:ok, 167, _} = PacketReader.read_bits(r, 14)
  end

  test "an unknown character: result 1" do
    payload = reply(987_654_321)
    assert {:ok, 1, _} = PacketReader.read_bits(PacketReader.new(payload), 3)
  end

  test "a system sender's identity is its name" do
    sender = Db.sender_for_name("Quartermaster")

    resp =
      PlayerInfoHandler.basic_response(%ClientPlayerInfoRequest{
        type: 0,
        realm_id: 1,
        id: Rules.system_identity(sender.id)
      })

    assert %ServerPlayerInfoBasicResponse{result_code: 0, name: "Quartermaster", faction: 0} =
             resp

    ghost =
      PlayerInfoHandler.basic_response(%ClientPlayerInfoRequest{
        type: 0,
        realm_id: 1,
        id: Rules.system_identity(sender.id + 1000)
      })

    assert ghost.result_code == 1
  end

  test "friend, rival and neighbour requests are answered in full (the social port)" do
    p = player("Whofull")

    assert {:reply_multi_world_encrypted, [{:server_player_info_full_response, _}], _} =
             PlayerInfoHandler.handle(request(p.character.id, 2), %{session_data: %{}})
  end

  test "a garbled request is ignored" do
    assert {:ok, %{}} = PlayerInfoHandler.handle(<<1>>, %{})
  end
end
