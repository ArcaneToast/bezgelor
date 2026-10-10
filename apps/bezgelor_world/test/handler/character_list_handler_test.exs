defmodule BezgelorWorld.Handler.CharacterListHandlerTest do
  @moduledoc """
  The character list sends what NexusForever's CharacterListManager sends.
  ServerPremiumRewards (0x092C) is not among them: NexusForever sends it after
  world entry, and the client rejects it at character select ("Unhandled
  network message ... #2348").
  """
  use ExUnit.Case, async: false

  alias BezgelorDb.Repo
  alias BezgelorProtocol.Handler.CharacterListHandler

  @moduletag :database

  setup do
    :ok = Ecto.Adapters.SQL.Sandbox.checkout(Repo)
  end

  test "sends the character list packets, without ServerPremiumRewards" do
    state = %{session_data: %{account_id: 990_001}}

    assert {:reply_multi_world_encrypted, packets, ^state} =
             CharacterListHandler.handle(<<>>, state)

    assert Enum.map(packets, &elem(&1, 0)) == [
             :server_account_currency_set,
             :server_generic_unlock_account_list,
             :server_account_entitlements,
             :server_account_tier,
             :server_max_character_level_achieved,
             :server_character_list
           ]
  end
end
