defmodule BezgelorProtocol.ClientOracle.NoticePacketsTest do
  @moduledoc """
  Login notices (docs/design/login-notices.md) as the client parses them: the character select
  realm messages and the in-game broadcasts, with the longest text a notice may have.
  """
  use ExUnit.Case, async: true

  @moduletag :client_oracle

  alias BezgelorDb.Schema.Notice
  alias BezgelorProtocol.{ClientOracle, Notices}
  alias BezgelorProtocol.Packets.Realm.ServerRealmMessages
  alias BezgelorProtocol.Packets.World.ServerRealmBroadcast

  defp cut(payload), do: binary_part(payload, 0, byte_size(payload) - 1)

  defp longest(id) do
    %Notice{
      id: id,
      title: String.duplicate("T", Notice.max_title()),
      body: String.duplicate("b", Notice.max_body()),
      link: "https://bezgelor.example/" <> String.duplicate("l", 170),
      status: "published",
      version: 1,
      delivery: "window"
    }
  end

  test "character select: the realm messages for three notices, accepted whole, rejected when cut short" do
    packet = Notices.realm_messages([longest(1), longest(2), %{longest(3) | title: "Be excellent to each other"}])
    assert length(packet.messages) == 3

    payload = ClientOracle.encode(ServerRealmMessages, packet)
    assert :ok = ClientOracle.accepts?(:server_realm_messages, payload)
    assert {:error, _} = ClientOracle.accepts?(:server_realm_messages, cut(payload))
  end

  test "no notices: an empty realm message list" do
    payload = ClientOracle.encode(ServerRealmMessages, Notices.realm_messages([]))
    assert :ok = ClientOracle.accepts?(:server_realm_messages, payload)
  end

  test "in game: the longest notice as a window and as a chat line" do
    for tier <- [:high, :low] do
      payload = ClientOracle.encode(ServerRealmBroadcast, Notices.broadcast(longest(1), tier))
      assert :ok = ClientOracle.accepts?(:server_realm_broadcast, payload)
      assert {:error, _} = ClientOracle.accepts?(:server_realm_broadcast, cut(payload))
    end
  end

  test "in game: a window notice with body lines carries its newlines, accepted whole, rejected when cut short" do
    body = Enum.map_join(1..15, "\n", &"Line #{&1}: #{String.duplicate("x", 50)}")
    notice = %{longest(1) | title: "Release notes", body: body}
    packet = Notices.broadcast(notice, :high)
    assert String.contains?(packet.message, "Release notes\n\nLine 1:")
    refute String.contains?(packet.message, "<BR")

    payload = ClientOracle.encode(ServerRealmBroadcast, packet)
    assert :ok = ClientOracle.accepts?(:server_realm_broadcast, payload)
    assert {:error, _} = ClientOracle.accepts?(:server_realm_broadcast, cut(payload))
  end

  test "in game: non-ASCII text" do
    notice = %{longest(1) | title: "Willkommen auf Bezgelor", body: "Grüße an alle – viel Spaß!", link: nil}
    payload = ClientOracle.encode(ServerRealmBroadcast, Notices.broadcast(notice, :low))
    assert :ok = ClientOracle.accepts?(:server_realm_broadcast, payload)
  end
end
