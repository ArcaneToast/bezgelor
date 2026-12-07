defmodule BezgelorWorld.Combat.CreatureTetherAnchorTest do
  @moduledoc """
  An unscripted creature does not cast a Tether whose anchor is a unit of its own that the server
  does not place (`Zone.CreatureAbilityRotation.anchor_missing?/1`).

  The Algoroc Shoveljaw Boulderback (Creature2 2409) and Shoveljaw Crusher (61554) list Loftite Lob
  (Spell4 53275): a 20 s Tether (CCStateSet, CCState 20) whose CCStateAdditionalData row 146
  names the Loftite Tether (Creature2 51942, "Loftitle Lob - Loftite Tether") as `dataInt00`, an
  8 m leash ("Tethered. Destroy the tether object to free yourself."). The server places no
  Loftite Tether, so `Spell.Tether` anchored the leash on the boulderback itself, and the
  player's client held the player within 8 m of a creature that digs into the ground: players
  were taken under the terrain with it (Discord report of 2026-12-07, every Shoveljaw
  Boulderback).
  """
  use ExUnit.Case, async: true

  alias BezgelorData.Store
  alias BezgelorWorld.Zone.{CreatureAbilityRotation, CreatureCombat}

  @boulderback 2409
  @crusher 61554
  @loftite_lob 53275

  defp casts(id),
    do: for(a <- CreatureAbilityRotation.for_creature(id, CreatureCombat.auto_attacks(id)), do: a.spell4_id)

  test "Loftite Lob names its anchor unit, the Loftite Tether" do
    {:ok, lob} = Store.get(:spells, @loftite_lob)
    assert CreatureAbilityRotation.anchor_missing?(lob)
  end

  test "the Shoveljaw Boulderback and Crusher do not cast Loftite Lob" do
    for id <- [@boulderback, @crusher] do
      refute @loftite_lob in casts(id), "creature #{id} casts Loftite Lob"
      assert @loftite_lob in CreatureAbilityRotation.held_back(id, CreatureCombat.auto_attacks(id))
      # Its other abilities stay.
      assert casts(id) != [], "creature #{id} lost every ability"
    end
  end

  test "a tether with no anchor unit named (Tether Mine, row 193) is not held back" do
    # Tether Mine's tether 38861 (its row 84111): Tether, CCStateAdditionalData 193 (dataInt00 0, 3 m).
    assert %{dataInt00: 0} = Store.cc_state_additional_data(193)
    {:ok, mine} = Store.get(:spells, 38_861)
    refute CreatureAbilityRotation.anchor_missing?(mine)
  end
end
