defmodule BezgelorWorld.Zone.PassThroughTest do
  @moduledoc """
  bez-ie6: passing near a unit credits only the objectives whose text says to move
  through it (`ObjectiveRules.pass_through_unit?/1`). Before, every inert unit (no
  activate spell, no prompt, no auto attack) was credited by coming within 5 units of
  it: the emote targets of "The Angel's Pilgrimage" (9689, "Kneel before the Spectre of
  Despair"), the tour guides of Thayd and Illium, the escorted Calidor of "Deciphering
  the Unknown" (6878), the Simple objects of "Automated Demolition" (4771) and "Hearts
  To Grow" (6594), even bosses whose model has no auto attack. The stasis fields of
  "Stasis, Interrupted" (8855) stay credited by passing through: `StasisFieldsTest`.
  """
  use BezgelorWorld.ScriptCase, async: false

  alias BezgelorWorld.Quest.{MemoryStore, ObjectiveRules}
  alias BezgelorWorld.Zone.Instance

  describe "which units are passed through" do
    test "the objectives that say to move through their target" do
      # Stasis, Interrupted (both factions' rows), By Leaps and Bounds (short and full
      # text), the tutorial's Primal Manifestation, Protective Weaves, Out on a Whim.
      for objective_id <- [15_897, 15_898, 5076, 21_294, 21_307, 16_365, 7517],
          do: assert(ObjectiveRules.pass_through_text?(objective_id), "#{objective_id}")

      # Kneel before ... (9689), Bribe the Queue Supervisor (/makeitrain, 10640), Escort
      # Calidor as he explores (6878), Hop on Belle Walker (9898), Use ... to destroy
      # the Loftite Formation (4771), Kick Ball at Stormseeker Totem (6594), Collect
      # Bingberries using a Bingberry Basket (2581).
      for objective_id <- [18_563, 21_529, 12_598, 18_895, 6603, 10_259, 3050],
          do: refute(ObjectiveRules.pass_through_text?(objective_id), "#{objective_id}")
    end

    test "only units such an objective names are pass-through units" do
      # Dominion Soldiers, Loftite Crystal, Primal Manifestation, Weave Knot, Whimfibers.
      for creature_id <- [47_687, 47_688, 13_120, 73_500, 52_989, 20_791, 20_870, 20_875],
          do: assert(ObjectiveRules.pass_through_unit?(creature_id), "#{creature_id}")

      # Inert units that are used otherwise: the Spectre of Despair and the Font of Shed
      # Tears (emotes, 9689), the Queue Supervisor (emote, 10640), Calidor Antevian
      # (escort, 6878), the Strange Panel (an escort's checklist, 6878), Belle Walker
      # (tour, 9898), Rogum (tour, 9087), the Loftite Formation (4771), the Stormseeker
      # Totem (6594), the Ripe Bingberry (2581), Laveka (a boss, 10598) and a Torine
      # Battlemaiden (killed for Primal Blades, 6952).
      for creature_id <- [
            65_411,
            65_412,
            75_922,
            32_509,
            32_742,
            69_712,
            53_147,
            17_581,
            30_742,
            25_214,
            65_997,
            32_523
          ] do
        assert ObjectiveRules.inert_scenery?(creature_id), "#{creature_id} is no longer inert"
        refute ObjectiveRules.pass_through_unit?(creature_id), "#{creature_id}"
      end
    end
  end

  describe "walking past" do
    setup do
      id = 70_000 + System.unique_integer([:positive])
      MemoryStore.reset(id)
      on_exit(fn -> MemoryStore.reset(id) end)
      {:ok, id: id}
    end

    defp objectives(id, quest_id),
      do: (id |> MemoryStore.dump() |> get_in([:quests, quest_id]) || %{})[:objectives]

    defp walk_past(zone, id, far, spot) do
      guid =
        enter(zone, connection(), id: id, position: far, character: [level: 15], health: 1_000)

      collect_packets(200)
      Instance.player_moved(zone, guid, far, nil)
      Instance.player_moved(zone, guid, spot, nil)
      _ = Instance.info(zone)
      guid
    end

    # The Spectre of Despair (65411) in world 51 (creature_spawns.json).
    test "an emote target is not knelt before by walking past it", %{id: id} do
      MemoryStore.save_quest(id, %{
        id: 9689,
        state: 1,
        flags: 2,
        objectives: [0, 0, 0, 0],
        reset: nil
      })

      zone = start_zone(world_id: 51, instance_id: 800_000 + System.unique_integer([:positive]))

      walk_past(zone, id, {4140.0, -801.4, -2304.2}, {4187.5, -801.4, -2304.2})

      assert objectives(id, 9689) == [0, 0, 0, 0],
             "walking past the Spectre of Despair credited 'Kneel before'"
    end

    # Calidor Antevian (32509) in world 22.
    test "an escort is not escorted by walking past it", %{id: id} do
      MemoryStore.save_quest(id, %{
        id: 6878,
        state: 1,
        flags: 2,
        objectives: [0, 0, 0],
        reset: nil
      })

      zone = start_zone(world_id: 22, instance_id: 800_000 + System.unique_integer([:positive]))

      walk_past(zone, id, {-2880.0, -745.4, -2599.5}, {-2927.0, -745.4, -2599.5})

      assert objectives(id, 6878) == [0, 0, 0],
             "walking past Calidor credited 'Escort Calidor as he explores'"
    end
  end
end
