defmodule BezgelorWorld.Script.DatascapeTest do
  @moduledoc """
  The Datascape (world 1333): the data (every boss, miniboss, unit and trash kit
  labelled and bound; Level 1 facts: entrances, the weekly lockout of bosses and
  minibosses, event 157) and the encounter scripts in a real raid instance with
  the client oracle on every packet (`BezgelorWorld.ScriptCase`). Long timers are
  fired through `fire/5` (the hook the timer would call); spells, targets and
  thresholds are the JSON's and the modules'.
  """
  use BezgelorWorld.ScriptCase, async: false

  alias BezgelorData.Instances
  alias BezgelorWorld.PublicEvent.Definitions
  alias BezgelorWorld.Script.{Encounter, Registry}
  alias BezgelorWorld.Scripts.Datascape, as: Raid

  alias BezgelorWorld.Scripts.Datascape.{
    Avatus,
    ElementalGuardian,
    Gloomclaw,
    LimboInfomatrix,
    MaelstromAuthority,
    SystemDaemons,
    VolatilityLattice
  }

  @world 1333
  @sturdy 100_000_000

  @null 30_495
  @binary 30_496
  @maelstrom 30_497
  @gloomclaw 30_498
  @avatus 30_505
  @wdb 48_213
  @keeper 48_041

  @null_at {133.2, -225.9, -140.0}
  @binary_at {133.2, -225.9, -209.0}
  @maelstrom_at {7367.54, -250.0, -13_011.72}
  @gloomclaw_at {4311.71, -569.47, -16_753.93}
  @limbo_at {-9805.4, -462.0, -16_409.1}
  @lattice_at {16_801.0, -357.0, -17_825.0}
  @avatus_at {618.0, -196.0, -174.0}

  defp doc, do: Instances.for_world(@world)
  defp labelled?(provenance), do: provenance in ~w(derived reference guess)

  # -- the data --------------------------------------------------------------------------------

  describe "the data" do
    test "seven boss rooms, three pairs, thirteen minibosses, the units and every trash kit have a labelled script bound to their creature" do
      ids = Enum.map(doc()["encounters"], & &1["id"])
      assert Enum.take(ids, 9) == ~w(system_daemons maelstrom_authority gloomclaw volatility_lattice avatus limbo_infomatrix pair_alpha pair_beta pair_delta)
      assert length(ids) == 22

      for e <- Enum.filter(doc()["encounters"], & &1["script"]) ++ doc()["units"] ++ doc()["trash"] do
        assert labelled?(e["script"]["provenance"]), "#{e["id"]} provenance"
        assert is_binary(e["script"]["basis"]) and e["script"]["basis"] != ""

        for id <- Map.values(e["creature_id"]) do
          assert [{module, %{creature_id: ^id}}] = Registry.lookup(:creature, id), "creature #{id} (#{e["id"]}) bound once"
          assert module == Encounter or String.starts_with?(inspect(module), "BezgelorWorld.Scripts.Datascape")
        end

        for p <- e["script"]["encounter"]["phases"], do: assert(labelled?(p["provenance"]) and is_binary(p["basis"]), "#{e["id"]} phase #{p["id"]}")

        phase_ids = Enum.map(e["script"]["encounter"]["phases"], & &1["id"])

        for a <- e["script"]["encounter"]["abilities"] do
          assert labelled?(a["provenance"]) and is_binary(a["basis"]), "#{e["id"]} #{a["name"]}"
          for ph <- a["phases"] || [], do: assert(ph in phase_ids, "#{e["id"]} #{a["name"]} names phase #{inspect(ph)}")
        end
      end

      # Limbo and the pairs have no creature of their own to save them: the map script does
      for id <- ~w(limbo_infomatrix pair_alpha pair_beta pair_delta) do
        e = Enum.find(doc()["encounters"], &(&1["id"] == id))
        refute Map.has_key?(e, "creature_id"), id
        assert is_binary(e["saved_by"])
      end
    end

    test "every spell a script casts exists in the client data" do
      spells =
        for e <- Enum.filter(doc()["encounters"], & &1["script"]) ++ doc()["units"] ++ doc()["trash"], a <- e["script"]["encounter"]["abilities"], a["spell4_id"], do: a["spell4_id"]

      module_spells = [
        43_377, 43_370, 43_011, 43_012, 43_339, 43_002, 43_583, 43_889, 43_478, 43_477, 70_430,
        45_503, 45_104, 44_525, 65_240,
        46_355, 46_356, 72_996, 46_408, 46_364,
        44_171, 44_281, 45_362,
        69_485, 47_012, 47_023, 46_870, 47_161,
        78_363, 78_370, 78_371, 46_307,
        45_321, 46_047, 46_066, 45_779
      ]

      for id <- Enum.uniq(spells ++ module_spells), do: assert({:ok, _} = BezgelorData.Store.get(:spells, id), "Spell4 #{id}")
    end

    test "the creatures the scripts spawn exist" do
      for id <- [43_024, 43_036, 43_504, 43_081, 45_451, 45_452, 45_453, 48_058, 48_096, 48_283, 44_566, 45_620, 44_569, 44_568, 44_563, 48_439, 48_771, 48_483,
                 30_499, 30_500, 30_501, 30_502, 30_503, 30_504, 48_977, 47_771, 32_378, 46_267, 32_272, 46_268, 46_266, 65_631, 65_632, 65_316, 59_189] do
        assert {:ok, _} = BezgelorData.Store.get_creature_full(id), "Creature2 #{id}"
      end
    end

    test "Level 1: entrance portal in Western Grimvault, start, exit portal, a weekly raid lockout that any boss or miniboss kill saves" do
      assert {:ok, %{direction: :enter, world_id: @world}} = BezgelorWorld.Instances.portal(59_189)
      assert {:ok, %{direction: :exit}} = BezgelorWorld.Instances.portal(65_316)
      assert %{position: {x, y, z}, world_location_id: 47_472} = Instances.start(doc())
      assert_in_delta x, -44.1, 0.1
      assert_in_delta y, -227.2, 0.1
      assert_in_delta z, -54.2, 0.1
      assert %{world_id: 1061} = Instances.open_world_entrance(doc())
      assert Instances.lockout_period(doc()) == :weekly
      assert Instances.max_players(doc()) == 20

      saves = Instances.encounter_creatures(doc())
      # System Daemons (both), Maelstrom, Gloomclaw, the Lattice's Avatus, Avatus, and the minibosses
      for id <- [@null, @binary, @maelstrom, @gloomclaw, @wdb, @avatus, 31_667, 31_885, 48_168, 48_171, 31_677, 31_674, 48_295, 48_916, 48_917, 48_177, 49_985, 48_065, 48_374] do
        assert Map.has_key?(saves, id), "#{id} saves the lockout"
      end

      assert saves[@binary] == "system_daemons"
      # the guardians and the Keepers are saved by the map script (the room, the pair)
      for id <- [30_499, 30_500, 30_501, 30_502, @keeper], do: refute(Map.has_key?(saves, id), "#{id}")

      for id <- [@null, @maelstrom, @gloomclaw, @avatus], do: assert(%{tier: :raid_boss} = BezgelorWorld.Loot.Profile.for_creature(id, 50), "creature #{id}")
    end

    test "event 157: the raid's order (Daemons, the three pairs, the datacores, Avatus), bonus objectives and credit" do
      d = Definitions.get(157)
      assert d.scope == :instance
      assert d.sequence == [[385], [395, 396, 397], [398], [399]]
      assert 390 in d.bonus and 2503 in d.bonus and 2583 in d.bonus and 2506 in d.bonus
      assert %{kill: [@avatus]} = d.credit[399]
      assert %{kill: [@null]} = d.credit[385]
    end

    test "the tuning holds for both keys of the raid's one difficulty; health is the retail value times the raid factor" do
      for e <- Enum.filter(doc()["encounters"], & &1["script"]) do
        t = e["script"]["encounter"]["tuning"]
        assert t["normal"] == t["veteran"], e["id"]
        assert is_integer(t["normal"]["health"]), e["id"]
      end

      avatus = Enum.find(doc()["encounters"], &(&1["id"] == "avatus"))
      # Jabbithole (archived): 72,000,016 at level 50
      assert avatus["script"]["encounter"]["tuning"]["normal"]["health"] == round(72_000_016 * 0.45)
    end
  end

  # -- pure rules -----------------------------------------------------------------------------------

  describe "the pure rules" do
    test "the weekly roster is a permutation of Air, Fire and Logic over the three vortices, the same for a week and varying between weeks" do
      weeks = for w <- 0..40, do: Raid.roster(w)

      for r <- weeks do
        assert %{alpha: {:earth, a}, beta: {:water, b}, delta: {:life, d}} = r
        assert Enum.sort([a, b, d]) == [:air, :fire, :logic]
      end

      assert Raid.roster(7) == Raid.roster(7)
      assert length(Enum.uniq(weeks)) >= 4, "every permutation shows up over a few weeks"
      assert Raid.vortex_of(Raid.roster(7), :earth) == :alpha
      assert Raid.guardian_of(30_503) == :fire
    end

    test "Avatus incoming: the pairs' enrage times (reference) and the default" do
      assert ElementalGuardian.avatus_incoming(:earth, :air) == 280
      assert ElementalGuardian.avatus_incoming(:air, :earth) == 280
      assert ElementalGuardian.avatus_incoming(:life, :air) == 500
      assert ElementalGuardian.avatus_incoming(:water, :air) == 480
    end

    test "System Daemons' pillar sets: N1 and S1 are RaidCore's, 3 then 4 a side" do
      {north, south} = SystemDaemons.pillar_positions(3)
      assert hd(north) == {133.2, -225.9, -207.7}
      assert hd(south) == {133.2, -225.9, -141.0}
      assert length(north) == 3 and length(south) == 3
      {n4, s4} = SystemDaemons.pillar_positions(4)
      assert length(n4) + length(s4) == 8
    end

    test "the Maelstrom's platforms, the Gloomclaw's sections, the Limbo's dehydration and the Lattice's cubes" do
      assert MaelstromAuthority.platform({100.0, -250.0, 50.0}, 2) == {300.0, -250.0, 50.0}
      assert MaelstromAuthority.next_weather(:air, &hd/1) == :ice
      refute MaelstromAuthority.next_weather(:ice) == :ice
      assert Gloomclaw.section({0.0, 0.0, 0.0}, 1) == {0.0, 0.0, 105.0}
      assert Gloomclaw.section({0.0, 0.0, 0.0}, 2) == {0.0, 0.0, -105.0}
      assert length(Gloomclaw.wave_units(1)) == 3 and length(Gloomclaw.wave_units(4)) == 5
      assert LimboInfomatrix.dehydration_points(100, 2) == 70
      assert LimboInfomatrix.dehydration_points(10, 5) == 0
      assert LimboInfomatrix.dehydration_points(900, 0) == 640
      assert length(VolatilityLattice.cubes({0.0, 0.0, 0.0})) == 12
      assert Avatus.grid_spell(1) == 45_321 and Avatus.grid_spell(3) == 46_066
      assert Enum.map(Avatus.rooms(1), &elem(&1, 0)) == [:yellow, :green]
    end
  end

  # -- the raid instance ---------------------------------------------------------------------------

  defp raid_zone(opts \\ []) do
    overrides = Keyword.get(opts, :specs, %{})

    scripts =
      for b <- Registry.all(), b.type in [:creature, :map], b.type == :creature or b.id == @world do
        {b.type, [b.id], b.module, Map.get(overrides, b.id, b.args)}
      end

    zone =
      start_zone(
        world_id: @world,
        instance_id: 710_000 + System.unique_integer([:positive]),
        instance: %{kind: :raid, owner: nil, difficulty: 1, defeated: Keyword.get(opts, :defeated, [])},
        scripts: scripts
      )

    assert eventually(fn -> public_events(zone)[157] end, 5_000), "event 157 did not start: #{inspect(script_errors(zone), limit: 4)}"
    zone
  end

  defp join(zone, position, id \\ 7_701) do
    guid = enter(zone, connection(), position: position, id: id, character: [level: 50])
    :ok = Instance.update_entity(zone, guid, &%{&1 | health: @sturdy, max_health: @sturdy})
    guid
  end

  defp unit(zone, creature_id, at, range \\ 30.0) do
    eventually(
      fn ->
        case creatures_of(zone, creature_id, at, range) |> Enum.filter(&(&1.ai.state != :dead)) do
          [c | _] -> c.entity.guid
          _ -> nil
        end
      end,
      3_000
    )
  end

  defp script_id(zone, module, owner) do
    Enum.find_value(script_list(zone), &if(&1.module == module and &1.owner == owner, do: &1.id))
  end

  defp sstate(zone, module, owner) do
    {:ok, s} = Instance.scripts(zone, {:state, script_id(zone, module, owner)})
    s
  end

  defp fire(zone, module, owner, hook, args), do: Instance.scripts(zone, {:trigger, script_id(zone, module, owner), hook, args})

  defp map_state(zone), do: sstate(zone, Raid, nil)

  defp health_pct(zone, guid, player, pct) do
    c = Instance.get_creature(zone, guid)
    target = trunc(c.entity.max_health * pct / 100)
    {:ok, _, _} = damage(zone, guid, player, max(c.entity.health - target, 1))
  end

  defp alive?(zone, guid) do
    {:ok, e} = Instance.get_entity(zone, guid)
    e.health > 0
  end

  defp status_of(zone, objective) do
    case public_events(zone)[157] do
      %{objective_states: states} -> Enum.find_value(states, &if(&1.id == objective, do: &1.status))
      _ -> nil
    end
  end

  defp casts(zone), do: for({_, {:cast, _, spell, _}} <- actions(zone), do: spell)

  defp drain_packets do
    receive do
      {:sent, op, _data, verdict} ->
        assert verdict == :ok, "#{op} rejected by the client: #{inspect(verdict)}"
        drain_packets()

      {:connection_message, _} ->
        drain_packets()
    after
      100 -> :ok
    end
  end

  describe "the raid instance" do
    test "spawns the bosses (tuned), the guardians of the week's roster, the probes and trash; Avatus sealed" do
      zone = raid_zone()
      null = unit(zone, @null, @null_at)
      assert Instance.get_creature(zone, null).entity.max_health == round(est_health(@null) * 0.45)
      assert unit(zone, @binary, @binary_at), "the Binary Daemon"
      assert unit(zone, @maelstrom, @maelstrom_at)
      assert unit(zone, @gloomclaw, @gloomclaw_at)
      assert Instance.get_creature(zone, unit(zone, @gloomclaw, @gloomclaw_at)).entity.max_health == round(21_000_014 * 0.45)
      assert length(creatures_of(zone, @keeper, @limbo_at, 60.0)) == 3, "three Keepers of Sands"
      assert unit(zone, @wdb, @lattice_at)

      av = unit(zone, @avatus, @avatus_at)
      assert eventually(fn -> Map.get(Instance.get_creature(zone, av), :script_flags, %{})[:invulnerable] end, 3_000), "Avatus sealed"

      roster = map_state(zone).roster

      for {v, {fixed, floating}} <- roster, g <- [fixed, floating] do
        {x, y, z} = vortex(v)
        assert unit(zone, ElementalGuardian.id_of(g), {x, y, z}, 30.0), "#{g} in #{v}"
      end

      for {_, 31_667} <- [{1, 31_667}], do: assert(creatures_of(zone, 31_667, {619.0, -205.0, -508.0}, 10.0) != [])
      assert creatures_of(zone, 31_669, {60.0, -227.0, -100.0}, 10.0) != [], "an Anti-Viral Core Protector pack"
      assert script_errors(zone) == []
    end
  end

  defp vortex(:alpha), do: {-14_307.55, -551.83, 17_876.13}
  defp vortex(:beta), do: {-4052.0, -578.0, 17_879.0}
  defp vortex(:delta), do: {9742.0, -526.0, 17_874.0}

  defp est_health(creature_id) do
    doc()["encounters"] |> Enum.flat_map(&(&1["creatures"] || [])) |> Enum.find_value(&if(&1["creature_id"] == creature_id, do: &1["est_max_health"]))
  end
end
