defmodule BezgelorWorld.Combat.CreatureAbilitiesTest do
  @moduledoc """
  Unscripted creatures cast their abilities, in a real zone instance (real timers, the
  creature AI and the spell pipeline): a Famished Boreal Snowstalker (a Yeti) given the
  Yeti's Melee Charged Attack (3943, a 3 s cast) as an ability casts it between its
  swings, not before the opening window, and stands for its cast bar. A creature a
  script has taken charge of (its auto-attack set) does not. Before, every unscripted
  creature only swung its auto-attack.
  """
  use BezgelorDb.DataCase

  import BezgelorWorld.CombatCase

  alias BezgelorData.CreatureAbilities
  alias BezgelorProtocol.PacketReader
  alias BezgelorWorld.Zone.{CreatureAbilityRotation, CreatureCombat, Instance}

  # The CombatCase creature: a level 3 Famished Boreal Snowstalker.
  @snowstalker 11441
  # [Brawler] Yeti - Melee Charged Attack: a 3 s creature cast (Spell4).
  @charged_attack 3943
  @pos {1000.0, 10.0, 1000.0}

  setup do
    packet_log()
    # The feature is off in the test config; this module turns it on (global: this
    # module is not async).
    Application.put_env(:bezgelor_world, :creature_abilities, true)
    {zone, world_id} = start_zone()
    # The ability list, as the data or a designed override would give it (the file is
    # read again when the test ends).
    CreatureAbilities.put_index(%{@snowstalker => {:designed, [@charged_attack]}})

    on_exit(fn ->
      CreatureAbilities.reload()
      Application.put_env(:bezgelor_world, :creature_abilities, false)
    end)

    {:ok, zone: zone, world_id: world_id}
  end

  defp now, do: System.monotonic_time(:millisecond)

  # The Spell4 id of a ServerSpellStart (after the uint32 cast id, 18 bits).
  defp spell4_of(data) do
    {:ok, _cast_id, r} = data |> PacketReader.new() |> PacketReader.read_uint32()
    {:ok, spell4, _} = PacketReader.read_bits(r, 18)
    spell4
  end

  defp started?(packets, spell4),
    do:
      Enum.any?(packets, fn {opcode, data} ->
        opcode == :server_spell_start and spell4_of(data) == spell4
      end)

  defp fight(ctx) do
    yaw = 0.0
    player = enter_player(ctx.zone, 1, position: @pos, yaw: yaw, health: 1_000_000)
    creature = spawn_creature(ctx.world_id, ahead(@pos, yaw, 3.0), health: 1_000_000)
    view(creature, zone_state(ctx.zone).player_info[player].connection)
    {player, creature}
  end

  test "the Yeti ability is one: not an auto-attack, it has effects" do
    assert [%{spell4_id: @charged_attack, stand_ms: stand}] =
             CreatureAbilityRotation.for_creature(@snowstalker, [])

    assert stand > 0
  end

  test "an unscripted creature casts its ability between its swings and stands for it", ctx do
    {player, creature} = fight(ctx)
    flush_sent()
    t0 = now()
    Instance.creature_enter_combat(ctx.zone, creature, player)

    eventually(
      fn -> started?(collect(200, 1), @charged_attack) end,
      12_000,
      "the creature never cast its ability"
    )

    t1 = now()

    # Not in the opening window (the first ability comes up 4 to 8 s after it reaches the player).
    {low, _high} = CreatureAbilityRotation.timings().first_use_ms
    assert t1 - t0 >= low, "cast #{t1 - t0} ms into the fight"

    # It stands for the 3 s cast bar.
    c = creature(ctx.zone, creature)
    assert is_integer(c[:casting_until]) and c.casting_until > now(), "not standing for its cast"
    assert c.ai.state == :combat

    # It swings too: the player was hit.
    eventually(fn -> player(ctx.zone, player).health < 1_000_000 end, 6_000, "never swung")
    assert_consistent(ctx.zone)
  end

  test "with the feature off, the creature only swings", ctx do
    Application.put_env(:bezgelor_world, :creature_abilities, false)
    {player, creature} = fight(ctx)
    flush_sent()
    Instance.creature_enter_combat(ctx.zone, creature, player)

    {_low, high} = CreatureAbilityRotation.timings().first_use_ms
    packets = collect(high + 1_500, 1)

    refute started?(packets, @charged_attack), "cast an ability with the feature off"
    assert player(ctx.zone, player).health < 1_000_000, "it no longer swings"
    assert_consistent(ctx.zone)
  end

  test "the shipped lists give about two thousand creatures abilities they can cast" do
    CreatureAbilities.reload()

    abilities = fn id ->
      CreatureAbilityRotation.for_creature(id, CreatureCombat.auto_attacks(id))
    end

    casting = for {id, _list} <- CreatureAbilities.index(), abilities.(id) != [], do: id

    # The Algoroc boulderback 2409: its archived page lists six abilities.
    assert 2409 in casting
    # 2,003 when the lists were merged (2026-12-02).
    assert length(casting) > 1_900, "#{length(casting)} creatures"
  end

  test "a creature a script has taken charge of does not use the generic abilities", ctx do
    {player, creature} = fight(ctx)
    :ok = Instance.update_creature(ctx.zone, creature, &Map.put(&1, :auto_attack, true))
    flush_sent()
    Instance.creature_enter_combat(ctx.zone, creature, player)

    # Past the latest first use (8 s) and a cast's start.
    {_low, high} = CreatureAbilityRotation.timings().first_use_ms
    packets = collect(high + 1_500, 1)

    refute started?(packets, @charged_attack), "the scripted creature cast the generic ability"
    assert player(ctx.zone, player).health < 1_000_000, "it no longer swings"
    assert_consistent(ctx.zone)
  end
end
