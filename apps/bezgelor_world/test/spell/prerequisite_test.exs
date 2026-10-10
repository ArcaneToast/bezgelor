defmodule BezgelorWorld.Spell.PrerequisiteTest do
  use ExUnit.Case, async: true

  alias BezgelorWorld.Spell.Prerequisite

  # Warrior auto-attack (Spell4 55543) proxy prerequisites, all AND, type 221:
  #   23082: 18309 (Relentless Strikes) and 39339 (Menacing Strike) not on the LAS
  #   23083: 18309 on the LAS
  #   23084: 18309 not on the LAS, 39339 on it
  @relentless 18309
  @menacing 39339

  test "no prerequisite is always met" do
    assert Prerequisite.met?(0, %{})
    assert Prerequisite.met?(nil, %{})
  end

  test "type 221 checks the Limited Action Set, with Equal/NotEqual and AND" do
    with_relentless = %{action_set: [@relentless, @menacing]}
    with_menacing = %{action_set: [@menacing]}
    neither = %{action_set: []}

    assert Prerequisite.met?(23083, with_relentless)
    refute Prerequisite.met?(23084, with_relentless)
    refute Prerequisite.met?(23082, with_relentless)

    refute Prerequisite.met?(23083, with_menacing)
    assert Prerequisite.met?(23084, with_menacing)
    refute Prerequisite.met?(23082, with_menacing)

    assert Prerequisite.met?(23082, neither)
  end

  test "type 221 is the action set, not known abilities" do
    refute Prerequisite.met?(23083, %{abilities: [@relentless], action_set: []})
  end

  test "unknown prerequisites and unhandled types fail, as in NexusForever" do
    refute Prerequisite.met?(999_999_999, %{action_set: []})

    # Find an entry using only unhandled types (e.g. UnderSpell, 15).
    {:ok, entry} =
      BezgelorData.Store.list(:prerequisites)
      |> Enum.find(
        &(&1.prerequisiteTypeId0 == 15 and &1.prerequisiteTypeId1 == 0 and
            Map.get(&1, :flags, 0) == 0)
      )
      |> then(&{:ok, &1})

    refute Prerequisite.met?(entry.id, %{action_set: [], abilities: []})
  end
end
