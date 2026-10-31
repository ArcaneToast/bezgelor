defmodule BezgelorWorld.Spell.SummonTrapZoneTest do
  @moduledoc """
  The Esper's Mirage (Spell4 33366, level 16, AMP-gated) through a running zone: its SummonTrap
  row (Spell4Effects 78506) places the trap Creature2 28514 where the row lands, for 30 s, and the
  trap is recorded with the Spell4 it casts for its owner (33368, Mirage - Heal) and its lifetime
  (`Spell.Traps`, `Zone.Traps`). The Tether Mine zone test (`tether_mine_zone_test.exs`) covers the
  arming and the going-off; this one covers the summon.
  """
  use BezgelorDb.DataCase

  alias BezgelorCore.{Entity, EntityId}
  alias BezgelorWorld.Test.SpellPacketDecode, as: Decode
  alias BezgelorWorld.Zone.{Instance, InstanceSupervisor}

  @character_id 4381
  @exile 167
  @mirage 33_366
  @mirage_heal 33_368
  @trap_creature 28_514

  @pos {100.0, 0.0, 100.0}

  setup do
    world_id = 963_000 + System.unique_integer([:positive])
    {:ok, _} = InstanceSupervisor.start_instance(world_id, 1, %{id: world_id, name: "Test"})
    on_exit(fn -> InstanceSupervisor.stop_instance(world_id, 1) end)
    {:ok, zone: {world_id, 1}}
  end

  defp fake_connection do
    test = self()

    spawn_link(fn ->
      loop = fn loop ->
        receive do
          {:"$gen_cast", {:send_packet, opcode, data}} -> send(test, {:sent, opcode, data})
          _other -> :ok
        end

        loop.(loop)
      end

      loop.(loop)
    end)
  end

  defp enter(zone) do
    player = %Entity{
      guid: EntityId.player(@character_id),
      type: :player,
      name: "Tester",
      level: 16,
      position: @pos,
      rotation: {0.0, 0.0, 0.0},
      health: 900,
      max_health: 900
    }

    character = %BezgelorDb.Schema.Character{
      id: @character_id,
      name: "Tester",
      class: 3,
      race: 1,
      level: 16,
      total_xp: 40_000,
      faction_id: @exile
    }

    :ok = Instance.enter(zone, player, character, fake_connection())
    EntityId.player(@character_id)
  end

  defp collect(acc \\ [], wait \\ 1_000) do
    receive do
      {:sent, op, data} -> collect([{op, data} | acc], wait)
    after
      wait -> Enum.reverse(acc)
    end
  end

  test "Mirage places its trap for the caster, with the Heal it casts and a 30 s lifetime", %{
    zone: zone
  } do
    guid = enter(zone)
    _ = collect()

    Instance.cast_spell(zone, guid, %{spell4_id: @mirage, client_cast_id: 5, target_id: guid})
    burst = collect()

    [start] =
      for {:server_spell_start, bin} <- burst,
          s = Decode.start(bin),
          s.spell4_id == @mirage,
          do: s

    assert start.caster_id == guid

    # The trap unit is in the world, as the Creature2 the row names.
    [trap] =
      for {:server_entity_create, bin} <- burst,
          %{guid: g, creature_id: @trap_creature} <- [Decode.entity_create(bin)],
          do: g

    # Cast on the caster, so the row lands on the caster and the trap stands where it is.
    assert %{entity: %{creature_id: @trap_creature, position: @pos}, spawn_def: %{trap: ^guid}} =
             Instance.get_creature(zone, trap)

    # The zone's record: the Spell4 it casts for the owner, and when it goes.
    assert %{^trap => record} = :sys.get_state(via(zone)).traps
    assert record.owner == guid
    assert record.spell4_id == @mirage_heal
    assert record.source_spell4_id == @mirage
    assert record.duration_ms == 30_000
    assert record.expires_at - record.armed_at == 30_000
    refute Map.get(record, :spent, false)
  end

  defp via({zone_id, instance_id}), do: Instance.via_tuple(zone_id, instance_id)
end
