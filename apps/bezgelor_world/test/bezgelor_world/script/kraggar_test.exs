defmodule BezgelorWorld.Script.KraggarTest do
  @moduledoc """
  The proof encounter, end to end in a zone instance: Kraggar the
  Earth-Render (world boss, public event 169) from its `script` block in
  `world-bosses.json`, run by the WorldBoss map script and the generic
  Encounter creature script. Summon, arrival countdown, spawn at its anchor,
  abilities on timers through the spell pipeline, health phases (75/50/25%),
  kill credit and the public event's completion; and a wipe: the boss despawns,
  "reforms" and comes back at full health. The data's timers are shortened so
  the test runs in seconds; the abilities, spells and phases are the JSON's.
  """
  use BezgelorWorld.ScriptCase, async: false

  alias BezgelorWorld.Script.{Encounter, Registry}
  alias BezgelorWorld.Scripts.WorldBoss

  @kraggar 26_732
  @tectonic_fracture 83_073

  setup do
    boss = Map.fetch!(Registry.world_bosses(), "kraggar")

    # Every ability's first cast 150 ms into its phase, then each 1.5 s.
    abilities = Enum.map(boss.encounter.abilities, &%{&1 | first_ms: 150, every_ms: 1_500, jitter_ms: 0})
    encounter = %{boss.encounter | abilities: abilities}
    boss = %{boss | arrival_ms: 200, encounter: encounter}

    zone = start_zone(scripts: [{:map, :all, WorldBoss, boss}, {:creature, [@kraggar], Encounter, encounter}])
    {:ok, zone: zone, boss: boss}
  end

  test "the data: public event 169, its anchor, four phases, nine abilities, despawn on reset", %{boss: boss} do
    assert boss.public_event_id == 169
    assert boss.creature_id == @kraggar
    assert boss.kill_objective_id == 506
    assert {x, _, _} = boss.position
    assert_in_delta x, 3536.93, 0.01
    assert Enum.map(boss.encounter.phases, & &1.health_below) == [100.0, 75.0, 50.0, 25.0]
    assert length(boss.encounter.abilities) == 9
    assert boss.encounter.despawn_on_reset
    assert [{:signal, :map, "boss_reset", %{}}] = boss.encounter.on_reset

    # The registry binds both scripts from the JSON.
    assert {WorldBoss, %{slug: "kraggar"}} = Enum.find(Registry.lookup(:map, 51), &(elem(&1, 0) == WorldBoss))
    assert [{Encounter, %{creature_id: @kraggar}}] = Registry.lookup(:creature, @kraggar)
  end

  defp summon(zone, boss, opts \\ []) do
    {x, y, z} = boss.position
    player = enter(zone, connection(), Keyword.merge([position: {x + 6.0, y, z}, health: 50_000_000], opts))
    :ok = trigger(zone, "WorldBoss(kraggar)", :on_signal, [:summon, nil])

    assert %{169 => %{status: :active}} = public_events(zone)
    assert script_state(zone, "WorldBoss(kraggar)").phase == :arriving

    [kraggar] = eventually(fn -> match_list(creatures_of(zone, @kraggar, boss.position)) end, 2_000)
    {player, kraggar.entity.guid}
  end

  defp match_list([_ | _] = list), do: list
  defp match_list(_), do: nil

  defp encounter_state(zone, guid) do
    id = Enum.find(script_list(zone), &(&1.owner == guid and &1.module == Encounter)).id
    {:ok, state} = Instance.scripts(zone, {:state, id})
    state
  end

  defp health_to(zone, guid, player, pct) do
    c = Instance.get_creature(zone, guid)
    target = trunc(c.entity.max_health * pct / 100)
    {:ok, _, _} = damage(zone, guid, player, c.entity.health - target)
  end

  test "summon, spawn, abilities on timers, phases at 75/50/25%, kill credit and the event completes", %{zone: zone, boss: boss} do
    {player, guid} = summon(zone, boss)
    assert script_state(zone, "WorldBoss(kraggar)").phase == :active

    # The public event's tracker (BezgelorWorld.Zone.PublicEvents): the player
    # in the area joined when the event started (before the boss appeared);
    # the countdown (507) ran, the kill objective (506) is active and the boss
    # is its unit.
    await_packet(:server_public_event_start)
    await_packet(:server_entity_create)
    states = Map.new(public_events(zone)[169].objective_states, &{&1.id, &1.status})
    assert states[506] == :active
    assert states[507] in [:active, :succeeded]
    assert eventually(fn -> public_events(zone)[169].units >= 1 end, 2_000)

    # The pull: phase 1 abilities start (Pulverize at its target, Rock Toss, Micro Quake).
    {:ok, :damaged, _} = damage(zone, guid, player, 1)
    assert encounter_state(zone, guid).phase == 1
    assert_action(zone, {:cast, :self, 64_925, _})
    # The cast goes through the spell pipeline: ServerSpellStart to the player.
    await_packet(:server_spell_start)

    # 70%: phase 2 opens with Tectonic Fracture; Earth Surge joins the rotation.
    health_to(zone, guid, player, 70)
    assert encounter_state(zone, guid).phase == 2
    assert_action(zone, {:cast, :self, @tectonic_fracture, _})
    # A phase-2 ability (Earth Surge or Earthquake) gets its turn once the boss is free.
    assert eventually(
             fn -> Enum.any?(actions(zone), &match?({_, {:cast, :self, spell, _}} when spell in [66_675, 83_056], &1)) end,
             15_000
           )

    # 20%: straight to phase 4 (Giga Quake), skipping 3.
    health_to(zone, guid, player, 20)
    assert encounter_state(zone, guid).phase == 4

    xp_before = player_xp(zone, player)
    {:ok, :killed, _} = damage(zone, guid, player, 100_000_000)

    assert %{169 => %{status: :success, objectives: %{506 => 1}}} = public_events(zone)
    await_packet(:server_public_event_end, 10_000)
    assert script_state(zone, "WorldBoss(kraggar)").phase == :defeated
    # Kill credit through the zone's kill path: experience for the player on its threat list.
    assert player_xp(zone, player) > xp_before
    # A world boss doesn't respawn on its own timer: the map script brings it back.
    assert Instance.get_creature(zone, guid).spawn_def.respawn_time_ms == 0
  end

  test "a wipe: the boss despawns, reforms after the countdown and returns at full health", %{zone: zone, boss: boss} do
    {player, guid} = summon(zone, boss)
    {:ok, :damaged, _} = damage(zone, guid, player, 1)
    health_to(zone, guid, player, 60)

    # Everyone gone: no threat left, the encounter resets.
    {:ok, _} = Instance.leave(zone, player)
    assert eventually(fn -> Instance.get_creature(zone, guid) == nil end, 3_000)
    assert_action(zone, {:signal, :map, "boss_reset", _})

    [again] = eventually(fn -> match_list(creatures_of(zone, @kraggar, boss.position)) end, 3_000)
    assert again.entity.guid != guid
    assert again.entity.health == again.entity.max_health
    assert %{169 => %{status: :active}} = public_events(zone)
  end

  test "the GM despawn signal removes the boss and goes back to idle", %{zone: zone, boss: boss} do
    {_player, guid} = summon(zone, boss)
    :ok = trigger(zone, "WorldBoss(kraggar)", :on_signal, [:despawn, nil])
    assert Instance.get_creature(zone, guid) == nil
    assert script_state(zone, "WorldBoss(kraggar)").phase == :idle
  end

  defp player_xp(zone, guid) do
    {world_id, instance_id} = zone
    pid = BezgelorWorld.ProcessLookup.whereis(BezgelorWorld.ZoneRegistry, {world_id, instance_id})
    state = :sys.get_state(pid)
    get_in(state.player_info, [guid, :character, :total_xp]) || 0
  end
end
