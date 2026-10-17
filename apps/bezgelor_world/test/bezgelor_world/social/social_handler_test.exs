defmodule BezgelorWorld.Handler.SocialHandlerTest do
  @moduledoc """
  The client message handlers called the way the connection calls them:
  `handle(payload, state)` with the session data of a player in the world.
  """
  use ExUnit.Case, async: false
  @moduletag no_client_data: :database

  import BezgelorWorld.SocialCase

  alias BezgelorProtocol.{PacketReader, PacketWriter}
  alias BezgelorProtocol.Packets.World.Friendship, as: F
  alias BezgelorProtocol.Packets.World.ServerPlayerInfoFullResponse
  alias BezgelorWorld.Handler.PlayerInfoHandler
  alias BezgelorWorld.Handler.SocialHandler, as: H
  alias BezgelorWorld.Social.{Chat, Presence}

  @moduletag :database

  setup do
    start_db()
    a = create_character("Alfa")
    b = create_character("Bravo")
    login(a, :a)
    login(b, :b)
    for tag <- [:a, :b], do: packets(tag)
    {:ok, a: a, b: b}
  end

  defp state(character), do: %{session_data: %{character: character, entity_guid: 1}}
  defp wstr(w, s), do: PacketWriter.write_wide_string(w, s)
  defp payload(fun), do: PacketWriter.new() |> fun.() |> PacketWriter.to_binary()

  test "whisper replies with the accept and delivers", %{a: a, b: b} do
    bin =
      payload(
        &(&1
          |> wstr(b.name)
          |> wstr("")
          |> wstr("via handler")
          |> PacketWriter.write_bits(0, 5)
          |> PacketWriter.write_uint16(3)
          |> PacketWriter.write_bits(0, 1))
      )

    assert {:reply_multi_world_encrypted, [{:server_chat_accept, accept}], _} =
             H.Whisper.handle(bin, state(a))

    assert <<3::little-16, _::bits>> = accept
    assert [{:server_chat, _}] = packets(:b)
  end

  test "a whisper to nobody replies with whisper fail", %{a: a} do
    bin =
      payload(
        &(&1
          |> wstr("Nobodyxyz")
          |> wstr("")
          |> wstr("hi")
          |> PacketWriter.write_bits(0, 5)
          |> PacketWriter.write_uint16(4)
          |> PacketWriter.write_bits(0, 1))
      )

    assert {:reply_multi_world_encrypted, [{:server_chat_whisper_fail, _}], _} =
             H.Whisper.handle(bin, state(a))
  end

  test "player info is answered even before the zone has reported the player", %{b: b} do
    newcomer = create_character("Newcomer")
    refute Presence.online?(newcomer.id)

    bin =
      payload(
        &(&1
          |> PacketWriter.write_bits(2, 4)
          |> PacketWriter.write_bits(1, 14)
          |> PacketWriter.write_uint64(b.id))
      )

    assert {:reply_multi_world_encrypted, [{:server_player_info_full_response, answer}], _} =
             PlayerInfoHandler.handle(bin, state(newcomer))

    assert answer ==
             encode(%ServerPlayerInfoFullResponse{
               realm_id: 1,
               id: b.id,
               name: b.name,
               faction: b.faction_id,
               path: 0,
               class: b.class,
               level: b.level
             })
  end

  test "who answers with the players found", %{a: a, b: b} do
    bin =
      payload(
        &(&1
          |> PacketWriter.write_uint32(1)
          |> PacketWriter.write_bits(6, 4)
          |> wstr(String.slice(b.name, 0, 6))
          |> PacketWriter.write_uint32(0))
      )

    assert {:reply_multi_world_encrypted, [{:server_who_response, answer}], _} =
             H.WhoRequest.handle(bin, state(a))

    r = PacketReader.new(answer)
    assert {:ok, 1, r} = PacketReader.read_uint32(r)
    assert {:ok, name, _} = PacketReader.read_wide_string(r)
    assert name == b.name
  end

  test "friend requests, channel joins and the rest reach their services", %{a: a, b: b} do
    bin =
      payload(
        &(&1
          |> wstr(b.name)
          |> wstr("")
          |> PacketWriter.write_bits(0, 4)
          |> wstr("hello"))
      )

    assert {:ok, _} = H.AddByName.handle(bin, state(a))
    settle()
    assert expect(:a, :server_friendship_result) == encode(%F.Result{result: 17})
    assert expect(:b, :server_friendship_invite_list)

    join =
      payload(
        &(&1
          |> PacketWriter.write_bits(18, 14)
          |> wstr("ViaHandler")
          |> wstr("")
          |> PacketWriter.write_uint32(1))
      )

    assert {:ok, _} = H.Join.handle(join, state(a))
    settle()
    assert [%{name: "ViaHandler"}] = Chat.channels()
    assert expect(:a, :server_chat_join)
  end

  test "players who aren't in the world and garbage are ignored", %{a: a} do
    assert {:ok, _} = H.Block.handle(<<1>>, %{session_data: %{}})
    assert {:ok, _} = H.Block.handle(<<1>>, %{session_data: %{character: a}})
    assert {:ok, _} = H.AddByName.handle(<<0>>, state(a))
    assert {:ok, _} = H.WhoRequest.handle(<<255, 255, 255, 255, 1>>, state(a))
    assert packets(:a) == []
  end
end
