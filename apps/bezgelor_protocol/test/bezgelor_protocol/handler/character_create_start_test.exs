defmodule BezgelorProtocol.Handler.CharacterCreateStartTest do
  @moduledoc """
  The character creation start types (CharacterCreationStart): Novice to the
  New Player Experience at level 1, Veteran to the race's starting zone at
  level 3, Level 50 to the capital for a Character Boost Token (refused
  without one), disabled Arkship rows refused.
  """
  use BezgelorDb.DataCase

  alias BezgelorDb.{AccountCurrencies, Characters}
  alias BezgelorProtocol.{CreationStart, PacketReader, PacketWriter}
  alias BezgelorProtocol.Handler.CharacterCreateHandler

  # CharacterCreation rows (Exile Human Warrior, sex 0) by start type.
  @novice 467
  @veteran 339
  @level50 540
  @arkship 72
  @boost_token 13

  setup do
    realm = ensure_realm()
    Application.put_env(:bezgelor_realm, :realm_id, realm.id)
    account = create_account("start")
    {:ok, account: account}
  end

  defp create(account, creation_id) do
    name = "Start" <> (System.unique_integer([:positive]) |> Integer.to_string() |> String.replace(~r/\d/, &<<?a + String.to_integer(&1)>>))

    payload =
      PacketWriter.new()
      |> PacketWriter.write_uint32_bits(creation_id)
      |> PacketWriter.write_wide_string(name)
      |> PacketWriter.write_bits(1, 3)
      |> PacketWriter.write_uint32_bits(0)
      |> PacketWriter.write_uint32_bits(0)
      |> PacketWriter.flush_bits()
      |> PacketWriter.to_binary()

    {:reply_world_encrypted, :server_character_create, reply, _state} =
      CharacterCreateHandler.handle(payload, %{session_data: %{account_id: account.id}})

    {:ok, id, r} = PacketReader.read_uint64(PacketReader.new(reply))
    {:ok, world, r} = PacketReader.read_uint32(r)
    {:ok, result, _} = PacketReader.read_bits(r, 6)
    {result, id > 0 && Characters.get_character(account.id, id), world}
  end

  test "Novice: the New Player Experience at level 1", %{account: account} do
    assert {3, character, 3460} = create(account, @novice)
    assert character.level == 1 and character.world_zone_id == 6009
  end

  test "Veteran: the race's starting zone at level 3 (the row's 1710 xp)", %{account: account} do
    assert {3, character, 426} = create(account, @veteran)
    assert character.level == 3 and character.total_xp == 1710
  end

  test "Level 50 costs a Character Boost Token; refused without one, token taken with one",
       %{account: account} do
    assert {0x39, false, 0} = create(account, @level50)

    {:ok, 1} = AccountCurrencies.add(account.id, @boost_token, 1, "test")
    assert {3, character, 51} = create(account, @level50)
    assert character.level == 50
    assert AccountCurrencies.balance(account.id, @boost_token) == 0
  end

  test "a disabled (Arkship) row is refused", %{account: account} do
    assert {0x04, false, 0} = create(account, @arkship)
  end

  test "the client is offered every enabled row (Novice, Veteran, Level 50), not the disabled Arkship ones" do
    ids = CreationStart.enabled_ids()
    assert @novice in ids and @veteran in ids and @level50 in ids
    refute @arkship in ids
    assert length(ids) == 286
  end

  test "level_for_xp follows XpPerLevel" do
    assert CreationStart.level_for_xp(0) == 1
    assert CreationStart.level_for_xp(655) == 2
    assert CreationStart.level_for_xp(1709) == 2
    assert CreationStart.level_for_xp(1710) == 3
    assert CreationStart.level_for_xp(26_360_090) == 50
  end
end
