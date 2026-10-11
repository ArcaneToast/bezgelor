defmodule BezgelorDb.CollectionsTest do
  use BezgelorDb.DataCase

  alias BezgelorDb.Collections

  setup do
    {account, character} = account_with_character()
    {:ok, account: account, character: character}
  end

  describe "mounts" do
    test "unlock_character_mount adds a mount once", %{character: character} do
      {:ok, collection} = Collections.unlock_character_mount(character.id, 2001, "quest")
      assert collection.collectible_id == 2001
      {:ok, _} = Collections.unlock_character_mount(character.id, 2001, "quest")
      assert Collections.get_character_mounts(character.id) == [2001]
    end

    test "mounts are in the order they were learned", %{character: character} do
      {:ok, _} = Collections.unlock_character_mount(character.id, 30, "spell")
      {:ok, _} = Collections.unlock_character_mount(character.id, 10, "spell")
      assert Collections.get_character_mounts(character.id) == [30, 10]
    end

    test "remove_character_mount forgets one", %{character: character} do
      {:ok, _} = Collections.unlock_character_mount(character.id, 30, "spell")
      assert Collections.remove_character_mount(character.id, 30) == 1
      assert Collections.get_character_mounts(character.id) == []
    end
  end

  describe "vanity pets" do
    test "owns_pet? follows the character's pet spells", %{character: character} do
      refute Collections.owns_pet?(character.id, 3001)
      {:ok, _} = Collections.unlock_character_pet(character.id, 3001, "drop")
      assert Collections.owns_pet?(character.id, 3001)
      assert Collections.get_character_pets(character.id) == [3001]
    end

    test "pets and mounts are separate lists", %{character: character} do
      {:ok, _} = Collections.unlock_character_pet(character.id, 3001, "drop")
      assert Collections.get_character_mounts(character.id) == []
    end
  end
end
