defmodule BezgelorDb.AppearanceTest do
  @moduledoc "Costume and pet customisation persistence."
  use BezgelorDb.DataCase

  alias BezgelorDb.{Costumes, PetCustomisations}

  setup do
    {account, character} = account_with_character()
    {:ok, account: account, character: character}
  end

  describe "costume unlocks (account)" do
    test "unlock, count and forget", %{account: account} do
      assert Costumes.unlock_item(account.id, 81359) == :ok
      assert Costumes.unlock_item(account.id, 81359) == :already
      assert Costumes.unlock_item(account.id, 81344) == :ok
      assert Costumes.unlocked_items(account.id) == [81344, 81359]
      assert Costumes.unlock_count(account.id) == 2
      assert Costumes.unlocked?(account.id, 81359)

      assert Costumes.forget_item(account.id, 81359) == 1
      assert Costumes.forget_item(account.id, 81359) == 0
      refute Costumes.unlocked?(account.id, 81359)
    end

    test "unlocks belong to the account, not to a character", %{account: account} do
      other = create_account("other")
      Costumes.unlock_item(account.id, 81359)
      refute Costumes.unlocked?(other.id, 81359)
    end
  end

  describe "character costumes" do
    test "save creates a costume with seven pieces", %{character: character} do
      items = %{0 => %{item2_id: 81359, dye_data: 5}, 2 => %{item2_id: 81344}}
      assert {:ok, costume} = Costumes.save(character.id, 1, 0b0000101, items)

      assert costume.index == 1
      assert costume.visibility_mask == 5
      assert map_size(costume.items) == 7
      assert costume.items[0] == %{item2_id: 81359, dye_data: 5}
      assert costume.items[2] == %{item2_id: 81344, dye_data: 0}
      assert costume.items[6] == %{item2_id: 0, dye_data: 0}
    end

    test "saving again replaces the pieces", %{character: character} do
      {:ok, _} = Costumes.save(character.id, 0, 0xFFFFFFFF, %{0 => %{item2_id: 1}})
      {:ok, costume} = Costumes.save(character.id, 0, 0x7F, %{3 => %{item2_id: 2, dye_data: 9}})

      assert costume.visibility_mask == 0x7F
      assert costume.items[0].item2_id == 0
      assert costume.items[3] == %{item2_id: 2, dye_data: 9}
      assert [_] = Costumes.list(character.id)
    end

    test "the full visibility mask is a uint32", %{character: character} do
      {:ok, costume} = Costumes.save(character.id, 0, 0xFFFFFFFF, %{})
      assert costume.visibility_mask == 4_294_967_295
    end

    test "active costume: none by default, set, delete takes it off", %{character: character} do
      assert Costumes.active_index(character.id) == -1
      assert Costumes.active(character.id) == nil

      {:ok, _} = Costumes.save(character.id, 2, 0xFFFFFFFF, %{0 => %{item2_id: 7}})
      :ok = Costumes.set_active(character.id, 2)
      assert Costumes.active_index(character.id) == 2
      assert %{index: 2} = Costumes.active(character.id)

      assert Costumes.delete(character.id, 2) == 1
      assert Costumes.active_index(character.id) == -1
      assert Costumes.list(character.id) == []
    end

    test "deleting another costume leaves the worn one", %{character: character} do
      {:ok, _} = Costumes.save(character.id, 0, 0xFFFFFFFF, %{})
      {:ok, _} = Costumes.save(character.id, 1, 0xFFFFFFFF, %{})
      Costumes.set_active(character.id, 0)
      Costumes.delete(character.id, 1)
      assert Costumes.active_index(character.id) == 0
    end

    test "delete_all clears everything", %{character: character} do
      {:ok, _} = Costumes.save(character.id, 0, 0xFFFFFFFF, %{0 => %{item2_id: 1}})
      {:ok, _} = Costumes.save(character.id, 1, 0xFFFFFFFF, %{})
      Costumes.set_active(character.id, 1)
      assert Costumes.delete_all(character.id) == 2
      assert Costumes.list(character.id) == []
      assert Costumes.active_index(character.id) == -1
    end
  end

  describe "pet customisation" do
    test "pack and unpack the four flair slots" do
      assert PetCustomisations.pack([1, 2, 3, 4]) == 0x0004_0003_0002_0001
      assert PetCustomisations.unpack(0x0004_0003_0002_0001) == [1, 2, 3, 4]
      assert PetCustomisations.unpack(0) == [0, 0, 0, 0]
    end

    test "flairs unlock once", %{character: character} do
      assert PetCustomisations.unlock_flair(character.id, 12) == :ok
      assert PetCustomisations.unlock_flair(character.id, 12) == :already
      assert PetCustomisations.flairs(character.id) == [12]
      assert PetCustomisations.remove_flair(character.id, 12) == 1
    end

    test "rename creates the customisation and keeps the flair", %{character: character} do
      PetCustomisations.set_flair(character.id, 0, 5, 1, 77)
      pet = PetCustomisations.rename(character.id, 0, 5, "Beep")
      assert pet == %{type: 0, object_id: 5, name: "Beep", flairs: [0, 77, 0, 0]}
      assert PetCustomisations.customisation(character.id, 0, 5) == pet
    end

    test "set_flair keeps the name and the other slots", %{character: character} do
      PetCustomisations.rename(character.id, 0, 5, "Beep")
      PetCustomisations.set_flair(character.id, 0, 5, 0, 10)
      pet = PetCustomisations.set_flair(character.id, 0, 5, 3, 20)
      assert pet.name == "Beep"
      assert pet.flairs == [10, 0, 0, 20]
      assert [^pet] = PetCustomisations.customisations(character.id)
    end

    test "customisations are per pet", %{character: character} do
      PetCustomisations.rename(character.id, 0, 5, "A")
      PetCustomisations.rename(character.id, 1, 5, "B")
      assert Enum.map(PetCustomisations.customisations(character.id), & &1.name) == ["A", "B"]
      assert PetCustomisations.delete_customisation(character.id, 0, 5) == 1
    end
  end
end
