defmodule BezgelorWorld.Quest.ItemRewardsTest do
  @moduledoc "Quest item rewards through the inventory port (database)."
  use ExUnit.Case, async: false

  alias BezgelorDb.{Accounts, Characters, Inventory, Realms, Repo}
  alias BezgelorProtocol.ClientOracle
  alias BezgelorProtocol.Packets.World.{ServerItemAdd, ServerItemDelete}
  alias BezgelorWorld.Quest.ItemRewards

  @moduletag :database

  @stackable 987

  setup do
    :ok = Ecto.Adapters.SQL.Sandbox.checkout(Repo)
    Ecto.Adapters.SQL.Sandbox.mode(Repo, {:shared, self()})

    {:ok, account} =
      Accounts.create_account("rewards#{System.unique_integer([:positive])}@test.com", "password123")

    realm =
      List.first(Realms.list_realms()) ||
        elem(Realms.create_realm(%{name: "R", address: "127.0.0.1", port: 24000, type: :pve}), 1)

    {:ok, character} =
      Characters.create_character(account.id, %{
        realm_id: realm.id,
        name: "Rewarded#{System.unique_integer([:positive])}",
        sex: 0,
        race: 1,
        class: 1,
        faction_id: 167,
        world_id: 426,
        world_zone_id: 1
      })

    {:ok, character: character}
  end

  test "a reward item is created in the bag and the client is told (reason Quest)", %{
    character: character
  } do
    assert [%ServerItemAdd{reason: :quest} = add] = ItemRewards.handle(:item, character.id, @stackable, 2)
    assert :ok = ClientOracle.accepts?(:server_item_add, ClientOracle.encode(ServerItemAdd, add))
    assert [%{item_id: @stackable, quantity: 2}] = Inventory.get_items(character.id)

    # Reclaiming a pushed item deletes it.
    assert [%ServerItemDelete{}] = ItemRewards.handle(:take_item, character.id, @stackable, 2)
    assert Inventory.get_items(character.id) == []
  end
end
