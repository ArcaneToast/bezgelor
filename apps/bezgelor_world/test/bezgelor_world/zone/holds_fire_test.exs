defmodule BezgelorWorld.Zone.HoldsFireTest do
  @moduledoc """
  Units that should not attack the players passing them (reports 569, 571, 609 and 628), with the
  client's own tables and the captured spawns:

    * a designed stand-in for a kill target (Captain Thokov in the Tremor Ridge settlement) and the
      other side's quest NPCs where both factions share a place (Krag Studrok and Huntress Kezzia in
      Whitevale) hold their fire until hit (`Zone.CreatureCombat.holds_fire?/1`);
    * the dead laid out as scenery (Dead Chua Scientists in Celestion, Firestorm Scouts in Everstar
      Grove) are displays, not combatants (`Zone.SceneProps.display?/1`).
  """
  use ExUnit.Case, async: false

  alias BezgelorData.Store
  alias BezgelorWorld.{DesignedSpawns, Faction}
  alias BezgelorWorld.Spell.Unit
  alias BezgelorWorld.Zone.{CreatureCombat, Creatures, SceneProps}

  @algoroc_world 51
  @everstar_world 990
  @exile 167
  @dominion 166

  # Captain Thokov, "Finish Him!" (3770): placed by a guess in Tremor Ridge (designed_spawns.json).
  @thokov 13_147
  # Krag Studrok (Exile quest giver of 5529) and Huntress Kezzia (Dominion, 5716), Whitevale.
  @krag 24_654
  @kezzia 25_026
  # Dead Chua Scientist (Celestion) and Firestorm Scout (Everstar Grove), both faction 170.
  @dead_chua 31_855
  @firestorm_scout 29_903
  # The live Firestorm Scout of Everstar Grove's bee area: it talks (gossip), it is no display.
  @bee_stung_scout 46_163

  defp spawned(world, spawn_def) do
    {1, cs} = Creatures.load_spawns(Creatures.new(world), spawns: [spawn_def])
    [c] = Map.values(cs.creatures)
    c
  end

  defp captured(world, creature_id) do
    {:ok, zone} = Store.get_creature_spawns(world)
    Enum.find(zone.creature_spawns, &(&1.creature_id == creature_id))
  end

  defp player(c, faction) do
    {x, y, z} = c.entity.position

    %{
      alive?: true,
      position: {x + 3.0, y, z},
      hit_radius: 0.5,
      level: Map.get(c.entity, :level) || 10,
      faction: faction
    }
  end

  defp aggro(c, faction),
    do: CreatureCombat.aggro_target(c, %{1 => player(c, faction)}, c.entity.position)

  describe "a designed stand-in for a kill target" do
    test "Captain Thokov holds his fire in Tremor Ridge, yet can be fought" do
      thokov = Enum.find(DesignedSpawns.for_world(@algoroc_world), &(&1.creature_id == @thokov))
      assert thokov, "no designed spawn of Captain Thokov"
      assert thokov.stand_in

      c = spawned(@algoroc_world, thokov)
      assert CreatureCombat.holds_fire?(c)
      assert aggro(c, @exile) == nil

      # Still a kill target the player can hit.
      unit = Unit.from_creature(c)
      assert Unit.attackable?(unit)
      assert Faction.units_hostile?(%{type: :player, faction: @exile}, unit)

      # Without the flag the same unit aggroes: the flag is what holds it.
      plain = spawned(@algoroc_world, %{thokov | stand_in: false})
      assert aggro(plain, @exile) == 1
    end

    test "only guessed kill placements are stand-ins" do
      spawns = DesignedSpawns.all() |> Map.values() |> List.flatten()
      stand_ins = Enum.filter(spawns, & &1.stand_in)

      assert length(stand_ins) == 23
      assert Enum.all?(stand_ins, &(&1.label =~ "has no marker"))
    end
  end

  describe "the other side's quest NPCs in a shared place" do
    test "Krag Studrok does not attack a Dominion player, nor Huntress Kezzia an Exile" do
      krag = spawned(@algoroc_world, captured(@algoroc_world, @krag))
      kezzia = spawned(@algoroc_world, captured(@algoroc_world, @kezzia))

      # Each is hostile to the other faction by the tables...
      assert Faction.disposition(Unit.from_creature(krag).faction, @dominion) == :hostile
      assert Faction.disposition(Unit.from_creature(kezzia).faction, @exile) == :hostile

      # ...and holds its fire.
      assert CreatureCombat.holds_fire?(krag)
      assert aggro(krag, @dominion) == nil
      assert aggro(kezzia, @exile) == nil

      # A script (script flags) keeps the plain rules: then each attacks on sight, as reported.
      assert aggro(Map.put(krag, :script_flags, %{}), @dominion) == 1
      assert aggro(Map.put(kezzia, :script_flags, %{}), @exile) == 1
    end
  end

  describe "the dead laid out as scenery" do
    test "Dead Chua Scientists and the fallen Firestorm Scouts are displays, not combatants" do
      for id <- [@dead_chua, @firestorm_scout] do
        assert SceneProps.display?(id)
        refute SceneProps.scene_prop?(id)
        refute Faction.kill_target?(id)
      end

      refute SceneProps.display?(@bee_stung_scout)

      chua = spawned(@algoroc_world, captured(@algoroc_world, @dead_chua))
      assert chua.spawn_def.scene_prop
      # A display keeps the usual state (only a scene prop is sent at its captured height).
      refute Map.get(chua.spawn_def, :keep_height, false)
      refute Unit.attackable?(Unit.from_creature(chua))
      assert aggro(chua, @exile) == nil

      scout = spawned(@everstar_world, captured(@everstar_world, @firestorm_scout))
      refute Unit.attackable?(Unit.from_creature(scout))
      assert aggro(scout, @exile) == nil
    end

    test "no display is a kill target, and none is a unit a player uses" do
      ids =
        for {_world, zone} <- all_zones(),
            s <- zone.creature_spawns,
            SceneProps.display?(s.creature_id),
            uniq: true,
            do: s.creature_id

      assert length(ids) > 50
      for id <- ids, do: refute(Faction.kill_target?(id))
    end
  end

  defp all_zones do
    for world <- [22, 51, 426, 870, 990, 1061, 1387, 1634],
        {:ok, zone} <- [Store.get_creature_spawns(world)],
        do: {world, zone}
  end
end
