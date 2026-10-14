defmodule BezgelorWorld.Spell.SpellFinishZoneTest do
  @moduledoc """
  ServerSpellFinish through a zone (#392, `BezgelorWorld.Zone.SpellFinish`): a player's
  Kick knocks a creature down for 3 s (a CCStateSet aura of the cast); the cast's Finish
  waits for the aura to go, since a Finish drops the buffs and debuffs its ServerSpellGo
  listed. The creature's own swing back finishes right after its Go.
  """
  use BezgelorDb.DataCase

  alias BezgelorCore.{Entity, EntityId}
  alias BezgelorProtocol.{ClientOracle, PacketReader}
  alias BezgelorWorld.CreatureManager
  alias BezgelorWorld.Zone.{Instance, InstanceSupervisor}

  @pos {500.0, 10.0, 500.0}
  @yaw 0.75
  @kick 38_017
  @kick_spell 58_591

  setup do
    world_id = 950_000 + System.unique_integer([:positive])
    {:ok, _} = InstanceSupervisor.start_instance(world_id, 1, %{id: world_id, name: "Test"})
    on_exit(fn -> InstanceSupervisor.stop_instance(world_id, 1) end)
    {:ok, zone: {world_id, 1}, world_id: world_id}
  end

  defp connection do
    test = self()

    spawn_link(fn ->
      loop = fn loop ->
        receive do
          {:"$gen_cast", {:send_packet, opcode, data}} ->
            send(test, {:sent, System.monotonic_time(:millisecond), opcode, data})
        end

        loop.(loop)
      end

      loop.(loop)
    end)
  end

  defp enter(zone, conn) do
    player = %Entity{
      guid: EntityId.player(78),
      type: :player,
      name: "Kicker",
      level: 6,
      position: @pos,
      rotation: {@yaw, 0.0, 0.0},
      health: 600,
      max_health: 600
    }

    :ok = Instance.enter(zone, player, %{id: 78, class: 1, level: 6, faction_id: 166}, conn)
  end

  defp ahead(distance) do
    {x, y, z} = @pos
    {x - :math.sin(@yaw) * distance, y, z - :math.cos(@yaw) * distance}
  end

  defp hostile_creature(world_id, position) do
    {:ok, guid} = CreatureManager.spawn_creature(1, position, world_id)

    :ok =
      Instance.update_creature({world_id, 1}, guid, fn c ->
        entity = %{c.entity | position: position, health: 100_000, max_health: 100_000}

        c
        |> Map.put(:entity, Map.put(entity, :properties, %{33 => 0.0, 101 => 0.0, 58 => 0.0, 164 => 0.0}))
        |> Map.put(:spawn_def, %{faction1: 171, faction2: 171, entity_type: 0})
        |> Map.put(:ai, BezgelorCore.AI.new(position, wander_enabled: false))
      end)

    guid
  end

  # Everything sent in the next `ms` milliseconds (the fight keeps sending).
  defp collect(acc, ms), do: collect_until(acc, System.monotonic_time(:millisecond) + ms)

  defp collect_until(acc, deadline) do
    left = max(deadline - System.monotonic_time(:millisecond), 0)

    receive do
      {:sent, t, opcode, data} when left > 0 -> collect_until([{t, opcode, data} | acc], deadline)
    after
      left -> Enum.reverse(acc)
    end
  end

  defp cast_id(data), do: data |> PacketReader.new() |> PacketReader.read_uint32() |> elem(1)

  defp started(packets) do
    for {t, :server_spell_start, data} <- packets do
      {:ok, id, reader} = PacketReader.read_uint32(PacketReader.new(data))
      {:ok, spell4, _} = PacketReader.read_bits(reader, 18)
      {t, spell4, id}
    end
  end

  defp at(packets, opcode, id),
    do: Enum.find_value(packets, fn {t, op, data} -> op == opcode and cast_id(data) == id and t end)

  test "Kick's Finish waits for its Knockdown; the creature's swing finishes at once", %{zone: zone, world_id: w} do
    conn = connection()
    target = hostile_creature(w, ahead(3.0))
    enter(zone, conn)
    collect([], 300)

    Instance.cast_spell(zone, EntityId.player(78), %{spell4_base_id: @kick, target_id: target, client_cast_id: 1})
    first = collect([], 500)

    # The Knockdown (CCStateSet 8, 3 s) is on the creature, as an aura of the cast.
    auras = Instance.get_creature(zone, target) |> Map.get(:auras, %{}) |> Map.values()
    assert Enum.any?(auras, &(&1.spell4_id == @kick_spell and &1.cc_state == 8)), "no Knockdown: #{inspect(auras)}"

    packets = first ++ collect([], 4_000)
    starts = started(packets)

    assert [{_t, @kick_spell, kick} | _] = starts
    t_go = at(packets, :server_spell_go, kick)
    assert t_go, "Kick went off"
    assert CreatureManager.get_creature(target).entity.health < 100_000

    # No Finish before the Knockdown is gone.
    t_finish = at(packets, :server_spell_finish, kick)
    assert t_finish, "Kick never got its ServerSpellFinish"
    assert t_finish - t_go >= 2_900, "ServerSpellFinish #{t_finish - t_go} ms after the Go, before the Knockdown ran out"

    # The creature's swing (no aura) finishes right after its Go.
    swings = for {_t, spell4, id} <- starts, spell4 != @kick_spell, at(packets, :server_spell_go, id), do: id

    for id <- swings do
      t_finish = at(packets, :server_spell_finish, id)
      assert t_finish, "the creature's cast #{id} got no ServerSpellFinish"
      assert t_finish - at(packets, :server_spell_go, id) < 200
    end
  end

  @tag :client_oracle
  test "the client accepts every packet of the exchange", %{zone: zone, world_id: w} do
    conn = connection()
    target = hostile_creature(w, ahead(3.0))
    enter(zone, conn)
    collect([], 300)

    Instance.cast_spell(zone, EntityId.player(78), %{spell4_base_id: @kick, target_id: target, client_cast_id: 1})
    packets = collect([], 1_500)
    assert Enum.any?(packets, &match?({_, :server_spell_go, _}, &1))

    for {_t, opcode, data} <- packets,
        do: assert({^opcode, :ok} = {opcode, ClientOracle.accepts?(opcode, data)})
  end
end
