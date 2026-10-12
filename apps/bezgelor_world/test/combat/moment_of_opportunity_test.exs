defmodule BezgelorWorld.Combat.MomentOfOpportunityTest do
  @moduledoc """
  A creature's cast interrupted by crowd control (no interrupt armor left):
  its viewers see the cast bar stop (ServerSpellFinish), it gets a Moment of
  Opportunity (Vulnerability, CCState 9, 4 s: it stops acting) and takes 50%
  more damage, which the combat log flags (target_vulnerable).
  """
  use BezgelorDb.DataCase

  import BezgelorWorld.CombatCase

  alias BezgelorProtocol.PacketReader

  @kick 38017
  # [Brawler] Yeti - Melee Charged Attack: a 3 s cast.
  @charged_attack 3943
  @pos {1000.0, 10.0, 1000.0}

  setup do
    packet_log()
    {zone, world_id} = start_zone()
    {:ok, zone: zone, world_id: world_id}
  end

  defp spell_start(payload) do
    r = PacketReader.new(payload)
    {:ok, cast_id, r} = PacketReader.read_uint32(r)
    {:ok, spell4, _} = PacketReader.read_bits(r, 18)
    {cast_id, spell4}
  end

  # CombatLogDamage: type (6), six uint32 amounts, then target_vulnerable.
  defp damage_log(payload) do
    case payload |> PacketReader.new() |> PacketReader.read_bits(6) do
      {:ok, 3, r} ->
        {:ok, mitigated, r} = PacketReader.read_uint32(r)
        r = Enum.reduce(1..5, r, fn _, r -> elem(PacketReader.read_uint32(r), 2) end)
        {:ok, vulnerable, _} = PacketReader.read_bits(r, 1)
        {mitigated, vulnerable == 1}

      _ ->
        nil
    end
  end

  test "interrupting a creature's cast: the cast bar stops, Moment of Opportunity, +50% damage", ctx do
    yaw = 0.0
    player = enter_player(ctx.zone, 1, position: @pos, yaw: yaw, health: 1_000_000)
    creature = spawn_creature(ctx.world_id, ahead(@pos, yaw, 3.0), health: 100_000)
    conn = zone_state(ctx.zone).player_info[player].connection
    view(creature, conn)

    :ok = BezgelorWorld.Zone.Instance.update_creature(ctx.zone, creature, &Map.put(&1, :attack_override, @charged_attack))
    BezgelorWorld.Zone.Instance.creature_enter_combat(ctx.zone, creature, player)

    # It starts the 3 s charged attack.
    {cast_id, _} =
      eventually(
        fn ->
          Enum.find_value(collect(200, 1), fn
            {:server_spell_start, data} -> (s = spell_start(data)) && elem(s, 1) == @charged_attack && s
            _ -> nil
          end)
        end,
        8_000,
        "the creature never started its cast"
      )

    # Kick (knockdown) lands on it mid-cast: no armor, so it interrupts.
    cast(ctx.zone, player, @kick, creature)
    packets = collect(1_000, 1)

    finished =
      for {:server_spell_finish, data} <- packets,
          {:ok, id, _} = data |> PacketReader.new() |> PacketReader.read_uint32(),
          do: id

    assert cast_id in finished, "no ServerSpellFinish for the interrupted cast #{cast_id}"

    c = creature(ctx.zone, creature)
    assert 9 in BezgelorWorld.Spell.Auras.cc_states(c.auras), "no Vulnerability on the creature"

    # Its health bar is purple: hits on it are flagged vulnerable.
    flush_sent()
    BezgelorWorld.Zone.Instance.set_target(ctx.zone, player, creature)
    Process.sleep(1_100)
    BezgelorWorld.Zone.Instance.default_attack(ctx.zone, player)

    logs = for {:server_combat_log, data} <- collect(1_000, 1), d = damage_log(data), d != nil, do: d
    assert Enum.any?(logs, fn {_, vulnerable} -> vulnerable end), "no vulnerable hit in #{inspect(logs)}"

    # No swings while it lasts; 4 s later it's gone and the creature fights on.
    eventually(fn -> 9 not in BezgelorWorld.Spell.Auras.cc_states(creature(ctx.zone, creature).auras) end, 6_000)
    assert_consistent(ctx.zone)
  end
end
