defmodule BezgelorDb.LoreTest do
  use BezgelorDb.DataCase

  alias BezgelorDb.Lore

  setup do
    {account, character} = account_with_character()
    {:ok, account: account, character: character}
  end

  describe "datacubes" do
    test "save upserts the absolute progress; kinds are separate", %{character: c} do
      assert :ok = Lore.save_datacube(c.id, 0, 5, 1)
      assert :ok = Lore.save_datacube(c.id, 2, 5, 3)
      assert :ok = Lore.save_datacube(c.id, 0, 5, 7)

      assert Lore.list_datacubes(c.id) == [
               %{kind: 0, datacube_id: 5, progress: 7},
               %{kind: 2, datacube_id: 5, progress: 3}
             ]
    end

    test "progress holds a full 31-bit word", %{character: c} do
      Lore.save_datacube(c.id, 0, 9, 0x7FFF_FFFF)
      assert [%{progress: 0x7FFF_FFFF}] = Lore.list_datacubes(c.id)
    end

    test "delete removes one", %{character: c} do
      Lore.save_datacube(c.id, 0, 5, 1)
      assert Lore.delete_datacube(c.id, 0, 5) == 1
      assert Lore.delete_datacube(c.id, 0, 5) == 0
      assert Lore.list_datacubes(c.id) == []
    end

    test "characters are separate", %{account: account, character: c} do
      other = create_character!(account.id, %{name: "LoreOther#{System.unique_integer([:positive])}"})
      Lore.save_datacube(c.id, 0, 5, 1)
      assert Lore.list_datacubes(other.id) == []
    end
  end

  describe "Galactic Archive" do
    test "save upserts the flag words (bit 31 fits)", %{character: c} do
      Lore.save_archive(c.id, 2, 1 + 0x8000_0000, 0)
      Lore.save_archive(c.id, 2, 3 + 0x8000_0000, 1)
      Lore.save_archive(c.id, 3, 1, 0)

      assert [
               %{article_id: 2, unlocked_flags: 0x8000_0003, viewed_flags: 1},
               %{article_id: 3, unlocked_flags: 1, viewed_flags: 0}
             ] = Lore.list_archive(c.id)

      assert Lore.delete_archive(c.id, 2) == 1
      assert [%{article_id: 3}] = Lore.list_archive(c.id)
    end
  end

  describe "zone map" do
    test "hex groups accumulate per map and ignore repeats", %{character: c} do
      Lore.save_hex_groups(c.id, 1, [10, 11])
      Lore.save_hex_groups(c.id, 1, [11, 12])
      Lore.save_hex_groups(c.id, 2, [5])
      Lore.save_hex_groups(c.id, 2, [])

      assert Lore.list_hex_groups(c.id) == %{1 => [10, 11, 12], 2 => [5]}
    end

    test "hiding one map or all", %{character: c} do
      Lore.save_hex_groups(c.id, 1, [10, 11])
      Lore.save_hex_groups(c.id, 2, [5])

      assert Lore.delete_hex_groups(c.id, 1) == 2
      assert Lore.list_hex_groups(c.id) == %{2 => [5]}
      assert Lore.delete_hex_groups(c.id, :all) == 1
      assert Lore.list_hex_groups(c.id) == %{}
    end
  end

  describe "tutorials" do
    test "saving twice keeps one row; reset one or all", %{character: c} do
      Lore.save_tutorial(c.id, 332)
      Lore.save_tutorial(c.id, 332)
      Lore.save_tutorial(c.id, 233)

      assert Lore.list_tutorials(c.id) == [233, 332]
      assert [%{tutorial_id: 233, sent_at: %DateTime{}} | _] = Lore.list_tutorial_rows(c.id)

      assert Lore.delete_tutorials(c.id, 332) == 1
      assert Lore.list_tutorials(c.id) == [233]
      assert Lore.delete_tutorials(c.id, :all) == 1
      assert Lore.list_tutorials(c.id) == []
    end
  end

  test "deleting the character removes everything", %{character: c} do
    Lore.save_datacube(c.id, 0, 5, 1)
    Lore.save_archive(c.id, 2, 1, 0)
    Lore.save_hex_groups(c.id, 1, [10])
    Lore.save_tutorial(c.id, 332)

    BezgelorDb.Repo.delete!(c)

    assert Lore.list_datacubes(c.id) == []
    assert Lore.list_archive(c.id) == []
    assert Lore.list_hex_groups(c.id) == %{}
    assert Lore.list_tutorials(c.id) == []
  end
end
