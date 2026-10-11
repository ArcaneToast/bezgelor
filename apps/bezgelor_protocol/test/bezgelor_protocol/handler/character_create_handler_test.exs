defmodule BezgelorProtocol.Handler.CharacterCreateHandlerTest do
  use ExUnit.Case, async: true

  alias BezgelorData.Store
  alias BezgelorProtocol.Handler.CharacterCreateHandler

  describe "starting_progress/1 (the template's experience, NexusForever TotalXp = creationEntry.Xp)" do
    test "a Novice template starts at level 1 with no experience" do
      assert {1, 0} = CharacterCreateHandler.starting_progress(%{"xp" => 0})
      assert {1, 0} = CharacterCreateHandler.starting_progress(%{})
    end

    test "a Veteran template's 1710 experience is level 3 (XpPerLevel 3 starts at 1710)" do
      assert {3, 1710} = CharacterCreateHandler.starting_progress(%{"xp" => 1710})
      assert {2, 1709} = CharacterCreateHandler.starting_progress(%{xp: 1709})
    end

    test "every Veteran row of CharacterCreation gives level 3, every Novice row level 1" do
      rows = Store.get_all_character_creations()
      veteran = Enum.filter(rows, &(Map.get(&1, :characterCreationStartEnum) == 3))
      novice = Enum.filter(rows, &(Map.get(&1, :characterCreationStartEnum) == 4))
      assert veteran != [] and novice != []

      for row <- veteran, do: assert({3, 1710} = CharacterCreateHandler.starting_progress(row))
      for row <- novice, do: assert({1, 0} = CharacterCreateHandler.starting_progress(row))
    end
  end
end
