defmodule BezgelorWorld.Tutorial.NpeEliteTest do
  @moduledoc """
  The swordsmen of The Face of the Enemy (10524, "Kill the Virtual Elite Exiles using what you
  learned about your abilities and interrupts", objective 21317) and its Exile-lane equivalent
  (the Virtual Legionnaires, objective 21290), in the New Player Experience's zone instance with
  the tutorial map script and their encounter data (`new-player-experience.json`, `elite_exile`
  and `legionnaire`):

    * in a fight each casts Rapid Slash (85438, a 5.6 s cast, a cone telegraph) and Sonic Blade
      (85439, a 5.8 s cast, line, square and circle telegraphs) on its own timers, with the
      telegraphs of the spell data;
    * a class interrupt (the Medic's Paralytic Surge, the Warrior's Kick) breaks the cast: the
      data gives them no interrupt armor;
    * the three Elite Exiles credit objective 21317 and complete the quest.

  Every packet the player is sent is checked by the client's parser (ScriptCase).
  """
  use BezgelorWorld.ScriptCase, async: false

  alias BezgelorCore.Telegraph
  alias BezgelorWorld.Quest.MemoryStore
  alias BezgelorWorld.Script.{Encounter, EncounterSpec}
  alias BezgelorWorld.Scripts.TutorialMap
  alias BezgelorWorld.Test.SpellPacketDecode

  @elite 73_473
  @legionnaire 73_492
  @rapid_slash 85_438
  @sonic_blade 85_439
  # TelegraphDamage rows of the two spells.
  @rapid_telegraphs [16_039, 16_040]
  @sonic_telegraphs [16_043, 16_044, 16_045, 16_046]
  @quest 10_524
  @paralytic_surge 26_543
  @kick 38_017
  @discharge 38_201
  @elite_spot {147.0, -855.0, 500.0}
  @legionnaire_spot {-130.0, -860.0, 560.0}

  setup do
    id = 62_000 + System.unique_integer([:positive])
    MemoryStore.reset(id)
    on_exit(fn -> MemoryStore.reset(id) end)

    for q <- [10_521, 10_532, 10_533], do: MemoryStore.save_quest(id, %{id: q, state: 3, flags: 0, objectives: [], reset: nil})
    MemoryStore.save_quest(id, %{id: @quest, state: 1, flags: 0, objectives: [5, 1, 1, 1, 2, 0], reset: nil})

    zone =
      start_zone(
        world_id: 3460,
        instance_id: 720_000 + System.unique_integer([:positive]),
        scripts: [{:map, :all, TutorialMap, nil} | swordsman_bindings()]
      )

    {:ok, id: id, zone: zone}
  end

  defp swordsman_bindings do
    for {_source, spec} <- EncounterSpec.load_instance_encounters(), spec.creature_id in [@elite, @legionnaire],
        do: {:creature, [spec.creature_id], Encounter, spec}
  end

  defp quest(id), do: id |> MemoryStore.dump() |> get_in([:quests, @quest])
  defp creature(zone, guid), do: Instance.get_creature(zone, guid)
  defp casting?(c), do: c && is_integer(c[:casting_until]) && c.casting_until > now()

  defp face(zone, guid, {x, y, z} = target, d) do
    me = {x + d, y, z}
    Instance.player_moved(zone, guid, me, {Telegraph.angle_to(me, target), 0.0, 0.0})
    _ = Instance.info(zone)
  end

  defp starts(packets) do
    for {:server_spell_start, payload} <- packets, do: SpellPacketDecode.start(payload)
  end

  defp lane(:dominion), do: {@elite, @elite_spot, [faction_id: 166, race: 12, class: 4, level: 2], @paralytic_surge}
  defp lane(:exile), do: {@legionnaire, @legionnaire_spot, [faction_id: 167, race: 1, class: 1, level: 2], @kick}

  # The lane's first swordsman, pulled by a player standing 6 units off it.
  defp pull(zone, id, lane) do
    {creature_id, spot, character, interrupt} = lane(lane)
    guid = enter(zone, connection(), id: id, position: spot, character: character, health: 100_000, luck: false)
    [c | _] = eventually(fn -> match?([_ | _], l = creatures_of(zone, creature_id, spot, 80.0)) && l end, 2_000) || flunk("no #{creature_id}")
    target = c.entity.guid
    position = creature(zone, target).entity.position
    collect_packets(0)
    face(zone, guid, position, 6.0)
    assert eventually(fn -> creature(zone, target).ai.state == :combat end, 3_000), "#{creature_id} never aggroed"
    {guid, target, interrupt}
  end

  for lane <- [:dominion, :exile] do
    test "#{lane} lane: it casts Rapid Slash and Sonic Blade on its timers, with their telegraphs", %{id: id, zone: zone} do
      {guid, target, _} = pull(zone, id, unquote(lane))

      # The player is kept standing and in reach of the swordsman's casts.
      keep = fn -> Instance.update_entity(zone, guid, &%{&1 | health: 100_000, max_health: 100_000}) end
      keep.()
      packets = collect_until(now() + 22_000)
      mine = for s <- starts(packets), s.caster_id == target, do: s
      slash = Enum.find(mine, &(&1.spell4_id == @rapid_slash))
      blade = Enum.find(mine, &(&1.spell4_id == @sonic_blade))

      assert slash, "no Rapid Slash: #{inspect(Enum.map(mine, & &1.spell4_id))}"
      assert blade, "no Sonic Blade: #{inspect(Enum.map(mine, & &1.spell4_id))}"
      assert @rapid_telegraphs -- Enum.map(slash.telegraphs, & &1.telegraph_id) == []
      assert @sonic_telegraphs -- Enum.map(blade.telegraphs, & &1.telegraph_id) == []
    end

    test "#{lane} lane: a class interrupt breaks the cast (no armor)", %{id: id, zone: zone} do
      {guid, target, interrupt} = pull(zone, id, unquote(lane))
      position = creature(zone, target).entity.position

      assert eventually(fn -> casting?(creature(zone, target)) end, 10_000), "never cast"
      :ok = Instance.update_entity(zone, guid, &%{&1 | health: 100_000, max_health: 100_000})
      face(zone, guid, creature(zone, target).entity.position, 2.5)
      assert position
      Instance.cast_spell(zone, guid, %{spell4_base_id: interrupt, target_id: target, client_cast_id: 1})

      assert eventually(fn -> not casting?(creature(zone, target)) end, 1_500), "the cast went on"
    end
  end

  # Everything the player is sent until `deadline` (collect_packets/1 waits for quiet, and a fight is never quiet).
  defp collect_until(deadline) do
    left = deadline - now()

    if left <= 0 do
      []
    else
      receive do
        {:sent, op, data, verdict} ->
          assert verdict == :ok, "#{op} rejected by the client: #{inspect(verdict)}"
          [{op, data} | collect_until(deadline)]
      after
        left -> []
      end
    end
  end

  defp now, do: System.monotonic_time(:millisecond)

  # Hit it with the Medic's Discharge until it dies (the real damage path), lowering its
  # health so that a hit or two is enough, standing in front of it where it is now.
  defp strike_down(zone, guid, target) do
    dead? = fn ->
      case creature(zone, target) do
        %{entity: %{health: h}} -> h <= 0
        _ -> true
      end
    end

    killed =
      Enum.reduce_while(1..10, false, fn n, _ ->
        :ok = Instance.update_entity(zone, guid, &%{&1 | health: 100_000, max_health: 100_000})
        :ok = Instance.update_creature(zone, target, fn c -> %{c | entity: %{c.entity | health: min(c.entity.health, 1)}} end)
        at = BezgelorWorld.Zone.CreatureCombat.current_position(creature(zone, target), now())
        face(zone, guid, at, 2.0)
        Instance.cast_spell(zone, guid, %{spell4_base_id: @discharge, target_id: target, client_cast_id: 100 + n})
        if eventually(dead?, 1_500), do: {:halt, true}, else: {:cont, false}
      end)

    assert killed, "ten casts did not kill #{inspect(creature(zone, target) && creature(zone, target).entity)}"
  end

  test "the three Virtual Elite Exiles credit 21317 and complete the quest", %{id: id, zone: zone} do
    {guid, _target, _} = pull(zone, id, :dominion)

    for c <- creatures_of(zone, @elite, @elite_spot, 80.0) |> Enum.take(3) do
      strike_down(zone, guid, c.entity.guid)
    end

    assert eventually(fn -> quest(id).state in [2, 3] end, 3_000), "10524: #{inspect(quest(id))}"
  end
end
