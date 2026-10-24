defmodule BezgelorProtocol.ConfiguredRealmTest do
  @moduledoc """
  Packets carry the configured realm id (`BezgelorCore.Realm.id/0`), not a written-out 1, so the
  testing realm's identities name the testing realm.
  """
  # Changes the realm id in application env: not async.
  use ExUnit.Case, async: false
  @moduletag :no_client_data

  import Bitwise

  alias BezgelorProtocol.PacketWriter

  alias BezgelorProtocol.Packets.World.{
    Guild,
    Housing,
    ServerCharacterList,
    ServerMatchingGroupMemberRoleSelection,
    ServerRealmList
  }

  setup do
    previous = Application.get_env(:bezgelor_realm, :realm_id)
    Application.put_env(:bezgelor_realm, :realm_id, 2)

    on_exit(fn ->
      if previous,
        do: Application.put_env(:bezgelor_realm, :realm_id, previous),
        else: Application.delete_env(:bezgelor_realm, :realm_id)
    end)
  end

  defp first_14_bits(packet) do
    {:ok, writer} = packet.__struct__.write(packet, PacketWriter.new())
    <<b0, b1, _::binary>> = PacketWriter.to_binary(writer)
    b0 + ((b1 &&& 0x3F) <<< 8)
  end

  test "guild and housing identities name the configured realm" do
    assert Guild.guild_identity(5) == {2, 5}
    assert Guild.realm_id() == 2
    assert Housing.realm_id() == 2
  end

  test "a packet built with the default realm writes the configured one" do
    assert first_14_bits(%ServerMatchingGroupMemberRoleSelection{character_id: 9, role: 1}) == 2
  end

  test "the realm list and the character list name the configured realm" do
    [realm] = ServerRealmList.single_realm().realms
    assert realm.realm_id == 2
    assert realm.account_realm_data.realm_id == 2

    list = ServerCharacterList.from_characters([])
    assert list.realm_id == 2
  end
end
