defmodule BezgelorWorld.Combat.UnseenAttackerTest do
  @moduledoc """
  No creature attacks a player whose client is not shown it (owner reports 36, 37 and 51:
  "something invisible is hitting me"; `BezgelorWorld.Sight`).

  A client knows a creature once it was sent its ServerEntityCreate: within the view range
  (`BezgelorProtocol.CreatureView`, 200 units) and not kept from that player (a visibility
  gate, `Zone.VisibilityGates`, or a unit the zone hides from them: a Crimson Isle stasis
  soldier the player has freed). A creature beyond the view range, or kept from the player,
  does not aggro on them, drops them if it was fighting them and does not hit them.
  """
  use BezgelorWorld.ScriptCase, async: false

  alias BezgelorCore.{AI, Entity}
  alias BezgelorWorld.Quest.MemoryStore
  alias BezgelorWorld.Zone.CreatureCombat

  @snowstalker 11_441

  # A hostile Famished Boreal Snowstalker (level 3, the Yeti auto-attack) standing at the origin,
  # scripted to aggro from `aggro_range`.
  defp snowstalker(aggro_range \\ 15.0) do
    %{
      entity: %Entity{
        guid: 1,
        type: :creature,
        creature_id: @snowstalker,
        level: 3,
        health: 100,
        max_health: 100,
        position: {0.0, 0.0, 0.0}
      },
      ai: AI.new({0.0, 0.0, 0.0}, wander_enabled: false),
      spawn_def: %{faction1: 171, faction2: 171, entity_type: 0},
      spawn_position: {0.0, 0.0, 0.0},
      script_flags: %{aggro_range: aggro_range}
    }
  end

  defp player_at(position, unseen \\ []),
    do: %{
      position: position,
      hit_radius: 1.0,
      faction: 166,
      alive?: true,
      level: 3,
      connection: nil,
      unseen: MapSet.new(unseen)
    }

  describe "aggro" do
    test "not on a player the creature is kept from" do
      assert CreatureCombat.aggro_target(
               snowstalker(),
               %{10 => player_at({3.0, 0.0, 0.0})},
               {0.0, 0.0, 0.0}
             ) == 10

      assert CreatureCombat.aggro_target(
               snowstalker(),
               %{10 => player_at({3.0, 0.0, 0.0}, [1])},
               {0.0, 0.0, 0.0}
             ) == nil
    end

    test "not on a player beyond the view range, whatever its aggro range" do
      long_sighted = snowstalker(250.0)

      assert CreatureCombat.aggro_target(
               long_sighted,
               %{10 => player_at({150.0, 0.0, 0.0})},
               {0.0, 0.0, 0.0}
             ) == 10

      assert CreatureCombat.aggro_target(
               long_sighted,
               %{10 => player_at({210.0, 0.0, 0.0})},
               {0.0, 0.0, 0.0}
             ) == nil
    end
  end

  describe "a fight" do
    defp fighting(c, guid),
      do: %{c | ai: AI.enter_combat(c.ai, guid)} |> CreatureCombat.entered_combat({0.0, 0.0, 0.0})

    defp swings(casts), do: for({1, %{spell4_id: id}} <- casts, do: id)

    test "a player in reach is hit; one the creature is kept from is dropped, not hit" do
      now = System.monotonic_time(:millisecond)
      c = fighting(snowstalker(), 10)

      {in_combat, casts} = CreatureCombat.tick(c, %{10 => player_at({2.0, 0.0, 0.0})}, now)
      assert in_combat.ai.state == :combat
      assert swings(casts) != [], "no swing at a player in reach"

      {c, casts} = CreatureCombat.tick(c, %{10 => player_at({2.0, 0.0, 0.0}, [1])}, now)
      refute c.ai.state == :combat
      assert swings(casts) == []
    end

    test "a player who goes beyond the view range is dropped" do
      now = System.monotonic_time(:millisecond)
      c = fighting(snowstalker(250.0) |> put_in([:script_flags, :stationary], true), 10)

      {c, casts} = CreatureCombat.tick(c, %{10 => player_at({205.0, 0.0, 0.0})}, now)
      refute c.ai.state == :combat
      assert swings(casts) == []
    end
  end

  describe "the Crimson Isle stasis soldiers, in the zone" do
    # A Dominion Soldier (47687, Faction 170, hostile to the Exile player) in its stasis field,
    # made to fight by plain rules (a script's flags: no quest-scene exemption). With "Stasis,
    # Interrupted" (8855) on its objective, a player who jumps through the field frees the
    # soldier, and the zone then keeps it from that player (`Zone.Instance.hidden_units/2`;
    # Zone.StasisFieldsTest). The player then stands 10 m off, outside the field's
    # pass-through radius (5 m) and inside the soldier's aggro range.
    @soldier 47_687
    @soldier_spawn {-7853.1, -942.8, -349.0}
    @through {-7851.0, -942.8, -349.0}
    @beside {-7843.1, -942.8, -349.0}
    @far {-7800.0, -942.8, -349.0}

    setup do
      id = 73_000 + System.unique_integer([:positive])
      MemoryStore.reset(id)
      on_exit(fn -> MemoryStore.reset(id) end)
      MemoryStore.save_quest(id, %{id: 8855, state: 1, flags: 2, objectives: [0, 1], reset: nil})
      zone = start_zone(world_id: 870, instance_id: 810_000 + System.unique_integer([:positive]))
      [soldier] = creatures_of(zone, @soldier, @soldier_spawn, 1.0)
      {:ok, id: id, zone: zone, soldier: soldier.entity.guid}
    end

    defp fighter(zone, soldier) do
      :ok =
        Instance.update_creature(zone, soldier, fn c ->
          %{c | ai: AI.new(c.entity.position, wander_enabled: false)}
          |> Map.put(:script_flags, %{})
          |> Map.put(:spawn_def, Map.merge(c.spawn_def || %{}, %{faction1: 170, faction2: 170}))
        end)
    end

    defp fights?(zone, soldier, player) do
      case Instance.get_creature(zone, soldier) do
        %{ai: %{state: :combat, threat_table: threat}} -> Map.has_key?(threat, player)
        _ -> false
      end
    end

    test "shown to the player, it attacks", %{id: id, zone: zone, soldier: soldier} do
      guid =
        enter(zone, connection(),
          id: id,
          position: @beside,
          character: [level: 1],
          health: 100_000
        )

      refute MapSet.member?(Instance.hidden_units(zone, guid), soldier)
      fighter(zone, soldier)

      assert eventually(fn -> fights?(zone, soldier, guid) end, 3_000),
             "the shown soldier did not attack"
    end

    test "kept from the player, it does not attack, and drops them if it is hurt", %{
      id: id,
      zone: zone,
      soldier: soldier
    } do
      guid =
        enter(zone, connection(), id: id, position: @far, character: [level: 1], health: 100_000)

      Instance.player_moved(zone, guid, @through, nil)

      assert eventually(
               fn -> MapSet.member?(Instance.hidden_units(zone, guid), soldier) end,
               4_000
             ),
             "the freed soldier is still shown"

      Instance.player_moved(zone, guid, @beside, nil)
      fighter(zone, soldier)

      refute eventually(fn -> fights?(zone, soldier, guid) end, 3_000),
             "it attacked a player who can't see it"

      # Hurt by that player (a telegraph's hit does not need the client to know its victim): it
      # does not stay on them, and never hits them.
      damage(zone, soldier, guid, 1)
      Process.sleep(1_500)
      refute fights?(zone, soldier, guid), "it kept fighting a player who can't see it"
      assert {:ok, %{health: full, max_health: full}} = Instance.get_entity(zone, guid)
    end
  end
end
