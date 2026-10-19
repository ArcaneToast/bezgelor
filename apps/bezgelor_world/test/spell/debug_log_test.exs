defmodule BezgelorWorld.Spell.DebugLogTest do
  @moduledoc """
  The combat debug lines (`Logger.debug`): a player's damage or heal effect that selected no
  target says so with the spell4 id, and a creature's hit on a player says what it dealt, what
  was absorbed or mitigated, and where the player's health and shield were left.
  """
  use ExUnit.Case, async: false

  import ExUnit.CaptureLog

  alias BezgelorCore.Telegraph
  alias BezgelorWorld.Spell.Caster

  require Logger

  setup do
    # The test config logs warnings and up; the lines under test are debug.
    previous = Logger.level()
    Logger.configure(level: :debug)
    on_exit(fn -> Logger.configure(level: previous) end)
    :ok
  end

  # Warrior Kick (Spell4Base 38017 -> Spell4 58591): a 7-unit cone with a Damage effect.
  @kick 38017

  @pos {100.0, 0.0, 100.0}
  @yaw 1.5

  @player %{
    guid: 0x2000_0001,
    type: :player,
    entity_type: 20,
    position: @pos,
    rotation: {@yaw, 0.0, 0.0},
    hit_radius: 1.0,
    faction: 166,
    level: 3,
    health: 300,
    max_health: 300,
    properties: %{35 => 1_000.0}
  }

  defp ahead(distance, degrees_left \\ 0),
    do:
      Telegraph.point_for_telegraph(
        @pos,
        @yaw + :math.pi() / 2 + degrees_left * :math.pi() / 180,
        distance
      )

  defp creature(n, position, attrs \\ %{}) do
    Map.merge(
      %{
        guid: 0x4000_0000 + n,
        type: :creature,
        entity_type: 0,
        position: position,
        rotation: {0.0, 0.0, 0.0},
        hit_radius: 1.0,
        faction: 171,
        level: 3,
        health: 250,
        max_health: 250,
        shield: 0,
        max_shield: 0,
        properties: %{},
        alive?: true
      },
      attrs
    )
  end

  defp world(units) do
    %{
      units_near: fn _position, _radius -> units end,
      unit: fn guid -> Enum.find(units, &(&1.guid == guid)) end,
      random: fn
        95, 103 -> 100
        _low, _high -> 9_999
      end,
      effect_id: fn -> 1 end
    }
  end

  defp execute(base_id, units) do
    {caster, [_, {:schedule, _delay, id} | _threshold]} =
      Caster.cast(Caster.new(), %{spell4_base_id: base_id}, @player, 0)

    Caster.execute(caster, id, @player, 0, world(units))
  end

  test "a damage cast with no target in range logs one zero-target line" do
    log =
      capture_log([level: :debug], fn ->
        # Behind the caster: outside the cone.
        execute(@kick, [creature(1, ahead(4.0, 180))])
      end)

    lines = log |> String.split("\n") |> Enum.filter(&String.contains?(&1, "[Spell]"))

    assert length(lines) == 1
    assert hd(lines) =~ "spell4 58591 selected no target"
    assert hd(lines) =~ "140383:8:0"
  end

  test "a damage cast that hits something logs no zero-target line" do
    log =
      capture_log([level: :debug], fn ->
        execute(@kick, [creature(1, ahead(4.0))])
      end)

    refute log =~ "selected no target"
  end

  test "a creature's hit on a player logs what it dealt, absorbed and mitigated" do
    {:ok, spell4} = BezgelorData.Store.get(:spells, 58591)

    effect =
      Enum.find(BezgelorData.Store.get_spell4_effects(58591), &(Map.get(&1, :effectType) == 8))

    caster = creature(9, @pos, %{health: 100, max_health: 100})

    victim =
      Map.merge(@player, %{
        guid: 0x2000_0002,
        health: 200,
        max_health: 300,
        absorb: 40,
        shield: 50,
        alive?: true
      })

    log =
      capture_log([level: :debug], fn ->
        Caster.run_effect(
          effect,
          spell4,
          caster,
          {[%{flags: 4, unit: victim, effects: []}], [], []},
          %{random: fn _low, _high -> 9_999 end, effect_id: fn -> 1 end},
          %{}
        )
      end)

    assert log =~ "[Combat] creature #{caster.guid} hit player #{victim.guid}"
    assert log =~ "absorbed "
    assert log =~ "shield-mitigated "
    assert log =~ "mitigated "
    assert log =~ "player health "
  end
end
