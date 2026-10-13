defmodule BezgelorWorld.Combat.TelegraphRowsTest do
  @moduledoc """
  A spell with several Spell4Telegraph rows of one shape (the hidden damage row and the decals the
  client draws for the caster, allies and enemies) hits a unit once per effect, not once per row.

  The day-one levelling runs (docs/research/2026-10-12-day-one.md) found the Esper killing 2.7 times
  faster than the Warrior and Spellslinger: Telekinetic Strike (three rows of one shape) hit a lone
  creature three times per cast and Mind Burst (two rows) twice per effect. Warrior and Spellslinger
  builders have one row.
  """
  use BezgelorDb.DataCase

  import BezgelorWorld.CombatCase

  alias BezgelorProtocol.PacketReader

  @moduletag timeout: 60_000

  @pos {1000.0, 10.0, 1000.0}
  @telekinetic_strike 19102
  @relentless_strikes 18309

  setup do
    packet_log(false)
    {zone, world_id} = start_zone()
    {:ok, zone: zone, world_id: world_id}
  end

  # {caster, target, spell4, damage} of the CombatLogDamage entries in `packets`.
  defp damage_entries(packets) do
    for {:server_combat_log, data} <- packets, entry = damage_entry(data), entry != nil, do: entry
  end

  defp damage_entry(data) do
    r = PacketReader.new(data)

    with {:ok, 3, r} <- PacketReader.read_bits(r, 6),
         {:ok, mitigated, r} <- PacketReader.read_uint32(r),
         {:ok, _raw, r} <- PacketReader.read_uint32(r),
         {:ok, shield, r} <- PacketReader.read_uint32(r),
         {:ok, absorbed, r} <- PacketReader.read_uint32(r),
         {:ok, _overkill, r} <- PacketReader.read_uint32(r),
         {:ok, _glance, r} <- PacketReader.read_uint32(r),
         {:ok, _, r} <- PacketReader.read_bits(r, 3),
         {:ok, _, r} <- PacketReader.read_bits(r, 3),
         {:ok, _, r} <- PacketReader.read_bits(r, 8),
         {:ok, caster, r} <- PacketReader.read_uint32(r),
         {:ok, target, r} <- PacketReader.read_uint32(r),
         {:ok, spell4, _} <- PacketReader.read_bits(r, 18) do
      {caster, target, spell4, mitigated + shield + absorbed}
    else
      _ -> nil
    end
  end

  defp connection_of(zone, guid), do: zone_state(zone).player_info[guid].connection

  # The damage entries one cast of `base` by a level 7 character of `class` puts on a lone creature.
  defp hits_of_one_cast(ctx, id, class, base) do
    player = enter_player(ctx.zone, id, class: class, level: 7, position: @pos, yaw: 0.0, health: 2_000)
    creature = spawn_creature(ctx.world_id, ahead(@pos, 0.0, 3.0), health: 1_000_000, level: 7)
    view(creature, connection_of(ctx.zone, player))
    flush_sent()
    cast(ctx.zone, player, base, creature, 1)

    id
    |> then(&collect(2_500, &1))
    |> damage_entries()
    |> Enum.filter(fn {caster, target, _, _} -> caster == player and target == creature end)
  end

  test "Telekinetic Strike (three telegraph rows of one shape) hits a lone creature once", ctx do
    assert [{_, _, 32893, damage}] = hits_of_one_cast(ctx, 3, 3, @telekinetic_strike)
    assert damage > 0
  end

  test "Relentless Strikes (one telegraph row) hits a lone creature once", ctx do
    assert [{_, _, _spell4, _damage}] = hits_of_one_cast(ctx, 1, 1, @relentless_strikes)
  end

  test "a cast does the effect's damage, not the effect's damage once per decal row", ctx do
    [{_, _, _, damage}] = hits_of_one_cast(ctx, 3, 3, @telekinetic_strike)
    # Telekinetic Strike at level 7: a base value of 137 (the client's formula, DamageCalculator),
    # 95-103% variance, a level 7 creature's armor, a crit up to 1.5x: well under twice that.
    assert damage < 137 * 2
  end
end
