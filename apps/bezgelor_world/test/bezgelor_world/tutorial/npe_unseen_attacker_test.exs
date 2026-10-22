defmodule BezgelorWorld.Tutorial.NpeUnseenAttackerTest do
  @moduledoc """
  "I'm being attacked by an invisible monster" in The Face of the Enemy's Dominion lane (world
  3460, zone 5967; owner reports 29, 30, 36, 37 and 51), at the reports' own positions.

  Report 51's player stood at (53.6, -873.3, 314.6) among the Virtual Defense Daguns (73465,
  the objective's "kill five", its target when it reported) after walking past the Sim-Turrets
  (74862): the nearer turret is 115 m away up on its plateau, and the ridge in between rises
  3.3 m over the line of sight (the client's terrain). Before 7339d837 a turret that had engaged
  a passer-by went on charging at them from there. Reports 29 and 30: a Dagun 6.3 m away, and
  neither side hurt the other until the player moved; the zone kept a player's old facing until
  it moved (afaf064f), so Discharge's cone missed.

  The rule these tests hold (`BezgelorWorld.Sight`): a creature attacks a player only while the
  player's client is shown it and it can see the player, and either side's targeted hit lands
  only in reach and in sight.
  """
  use BezgelorWorld.ScriptCase, async: false

  alias BezgelorCore.Telegraph
  alias BezgelorWorld.Quest.MemoryStore
  alias BezgelorWorld.Script.{Encounter, EncounterSpec}
  alias BezgelorWorld.Scripts.TutorialMap
  alias BezgelorWorld.Sight
  alias BezgelorWorld.Zone.CreatureCombat

  @dagun 73_465
  @turret 74_862
  @turret_spot {80.83, -864.21, 426.11}
  @discharge 38_201
  @medic [faction_id: 166, race: 12, class: 4, level: 1]

  # The reports' positions (the bug reports' context: the player's, and report 29's Dagun).
  @report_29_player {63.0, -874.5, 303.0}
  @report_29_dagun {64.7, -874.8, 296.9}
  @report_36 {52.0, -873.2, 313.7}
  @report_37 {64.6, -872.1, 359.3}
  @report_51 {53.6, -873.3, 314.6}
  # 29.2 m from the turret, below its plateau's edge: the edge rises 2 m over the line of sight.
  @below_the_edge {53.58, -867.63, 416.19}

  setup do
    id = 62_000 + System.unique_integer([:positive])
    MemoryStore.reset(id)
    on_exit(fn -> MemoryStore.reset(id) end)

    for q <- [10_521, 10_532, 10_533],
        do: MemoryStore.save_quest(id, %{id: q, state: 3, flags: 0, objectives: [], reset: nil})

    MemoryStore.save_quest(id, %{
      id: 10_524,
      state: 1,
      flags: 0,
      objectives: [0, 0, 0, 0, 0, 0],
      reset: nil
    })

    turrets =
      for {_source, spec} <- EncounterSpec.load_instance_encounters(),
          spec.creature_id in [73_494, @turret],
          do: {:creature, [spec.creature_id], Encounter, spec}

    zone =
      start_zone(
        world_id: 3460,
        instance_id: 720_000 + System.unique_integer([:positive]),
        scripts: [{:map, :all, TutorialMap, nil} | turrets]
      )

    {:ok, id: id, zone: zone}
  end

  defp creature(zone, guid), do: Instance.get_creature(zone, guid)
  defp now, do: System.monotonic_time(:millisecond)
  defp health(zone, guid), do: elem(Instance.get_entity(zone, guid), 1).health

  defp unit_near(zone, creature_id, at, range) do
    eventually(
      fn ->
        match?([_ | _], l = creatures_of(zone, creature_id, at, range)) && hd(l).entity.guid
      end,
      2_000
    ) ||
      flunk("no #{creature_id} near #{inspect(at)}")
  end

  # The creature stands at `at`, fresh (no move under way, anchored there), at full health.
  defp place(zone, guid, at) do
    :ok =
      Instance.update_creature(zone, guid, fn c ->
        %{
          c
          | entity: %{c.entity | position: at},
            ai: BezgelorCore.AI.new(at, wander_enabled: false)
        }
        |> Map.put(:spawn_position, at)
        |> Map.delete(:leash_position)
        |> Map.delete(:move)
      end)
  end

  defp stand(zone, guid, at, facing) do
    Instance.player_moved(zone, guid, at, {Telegraph.angle_to(at, facing), 0.0, 0.0})
    _ = Instance.info(zone)
  end

  defp keep_alive(zone, guid),
    do: :ok = Instance.update_entity(zone, guid, &%{&1 | health: 100_000, max_health: 100_000})

  # The other Daguns stay out of it: far off, not fighting.
  defp park_other_daguns(zone, except) do
    for c <- creatures_of(zone, @dagun, @report_51, 150.0), c.entity.guid != except do
      place(zone, c.entity.guid, {-400.0, -875.5, 0.0})
    end
  end

  test "reports 29 and 30: 6.3 m from a Dagun, facing it, each side damages the other", %{
    id: id,
    zone: zone
  } do
    guid =
      enter(zone, connection(),
        id: id,
        position: {150.0, -855.0, 470.0},
        character: @medic,
        health: 100_000,
        luck: false
      )

    dagun = unit_near(zone, @dagun, {40.0, -875.5, 290.0}, 80.0)
    park_other_daguns(zone, dagun)
    place(zone, dagun, @report_29_dagun)
    stand(zone, guid, @report_29_player, @report_29_dagun)

    # 6.3 m apart, no vertical offset to speak of, a clear line of sight over the terrain.
    assert_in_delta :math.sqrt(1.7 * 1.7 + 0.3 * 0.3 + 6.1 * 6.1), 6.34, 0.01
    assert Sight.clear?(3460, @report_29_player, @report_29_dagun)

    # The Dagun (Faction 1442, hostile) aggroes and its swings land.
    assert eventually(fn -> creature(zone, dagun).ai.state == :combat end, 3_000),
           "the Dagun never aggroed"

    assert eventually(fn -> health(zone, guid) < 100_000 end, 6_000),
           "the Dagun's swings did not land"

    # The Medic's Discharge from the bar (aimed at itself, as the client sends it), facing where
    # the Dagun is now: its pulses land.
    before = creature(zone, dagun).entity.health
    at = CreatureCombat.current_position(creature(zone, dagun), now())
    stand(zone, guid, @report_29_player, at)

    Instance.cast_spell(zone, guid, %{
      spell4_base_id: @discharge,
      tier: 1,
      target_id: guid,
      client_cast_id: 0,
      confirm_cast: false
    })

    assert eventually(fn -> creature(zone, dagun).entity.health < before end, 3_000),
           "Discharge missed the Dagun"
  end

  test "report 51: a turret that engaged a passer-by lets go of them 115 m away and never hits them",
       %{id: id, zone: zone} do
    near = {80.83 + 20.0, -864.21, 426.11}

    guid =
      enter(zone, connection(),
        id: id,
        position: near,
        character: @medic,
        health: 100_000,
        luck: false
      )

    turret = unit_near(zone, @turret, @turret_spot, 3.0)

    assert eventually(
             fn ->
               (c = creature(zone, turret)) && is_integer(c[:casting_until]) &&
                 c.casting_until > now()
             end,
             6_000
           ),
           "the turret never charged at the player beside it"

    park_other_daguns(zone, nil)
    before = health(zone, guid)
    stand(zone, guid, @report_51, @turret_spot)
    assert_in_delta :math.sqrt(27.23 * 27.23 + 9.09 * 9.09 + 111.51 * 111.51), 115.1, 0.1

    assert eventually(fn -> creature(zone, turret).ai.state == :idle end, 3_000),
           "still in combat 115 m away"

    # Through a full charge (8 s) and its pause: nothing lands, and it doesn't come back.
    Process.sleep(10_500)
    assert health(zone, guid) == before
    assert creature(zone, turret).ai.state == :idle
  end

  test "walking the reports' positions through the Dagun field, only creatures in view and in sight hit",
       %{
         id: id,
         zone: zone
       } do
    guid =
      enter(zone, connection(),
        id: id,
        position: {80.83 + 20.0, -864.21, 426.11},
        character: @medic,
        health: 100_000
      )

    assert eventually(
             fn ->
               (c = creature(zone, unit_near(zone, @turret, @turret_spot, 3.0))) &&
                 c.ai.state == :combat
             end,
             4_000
           )

    for spot <- [@report_37, @report_36, @report_51, @report_29_player] do
      keep_alive(zone, guid)
      stand(zone, guid, spot, @turret_spot)
      Process.sleep(2_000)
      {:ok, me} = Instance.get_entity(zone, guid)

      # Everything fighting the player is within the view range of where it stands and has it
      # in sight; the turrets let go.
      for c <- Instance.creatures_in_range(zone, spot, 400.0, false),
          c.ai.state == :combat,
          Map.has_key?(c.ai.threat_table, guid) do
        at = CreatureCombat.current_position(c, now())

        d =
          :math.sqrt(
            Enum.sum(
              for {a, b} <- Enum.zip(Tuple.to_list(at), Tuple.to_list(me.position)),
                  do: (a - b) * (a - b)
            )
          )

        assert d <= Sight.view_range(),
               "#{c.entity.creature_id} fights the player from #{Float.round(d, 1)} m at #{inspect(spot)}"

        refute c.entity.creature_id == @turret,
               "a turret fights the player at #{inspect(spot)} (#{Float.round(d, 1)} m)"
      end
    end
  end

  @tag :terrain
  test "the reports' spots are out of the turrets' sight, the Dagun's is in it" do
    # The client's terrain (BezgelorData.Terrain): the ridge south of the turrets' plateau.
    for spot <- [@report_36, @report_37, @report_51] do
      refute Sight.clear?(3460, spot, @turret_spot), "#{inspect(spot)} sees the turret"
    end

    assert Sight.clear?(3460, @report_29_player, @report_29_dagun)
  end

  @tag :terrain
  test "a turret does not open fire on a player below its plateau's edge, in range but out of sight",
       %{id: id, zone: zone} do
    guid =
      enter(zone, connection(),
        id: id,
        position: @below_the_edge,
        character: @medic,
        health: 100_000,
        luck: false
      )

    turret = unit_near(zone, @turret, @turret_spot, 3.0)
    refute Sight.clear?(3460, @below_the_edge, @turret_spot)

    stand(zone, guid, @below_the_edge, @turret_spot)

    refute eventually(fn -> creature(zone, turret).ai.state == :combat end, 3_000),
           "it fired over the edge"

    # Up on the plateau, 25 m from it and in sight, it does.
    stand(zone, guid, {80.83 + 25.0, -864.21, 426.11}, @turret_spot)
    assert eventually(fn -> creature(zone, turret).ai.state == :combat end, 4_000)
  end
end
