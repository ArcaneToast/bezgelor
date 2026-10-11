defmodule BezgelorWorld.Spell.CastLoopOracleTest do
  @moduledoc "The exact packets the cast loop sends, checked against the client's parser."
  use ExUnit.Case, async: true

  @moduletag :client_oracle

  alias BezgelorProtocol.ClientOracle
  alias BezgelorWorld.Spell.Caster

  @unit %{guid: 0x2000_0001, position: {4106.0, -683.9, -5235.0}, rotation: {1.5, 0.0, 0.0}}

  defp check(actions) do
    for action <- actions, tuple_size(action) == 3, is_binary(elem(action, 2)) do
      {_, opcode, payload} = action
      assert {^opcode, :ok} = {opcode, ClientOracle.accepts?(opcode, payload)}
    end
  end

  test "Kick: start, cooldown start, go, and the cooldown rejection" do
    {caster, actions} =
      Caster.cast(Caster.new(), %{spell4_base_id: 38017, client_cast_id: 3}, @unit, 0)

    check(actions)
    [_, {:schedule, _delay, id}] = actions

    {caster, actions} = Caster.execute(caster, id, @unit, 0)
    check(actions)

    {_, actions} = Caster.cast(caster, %{spell4_base_id: 38017, client_cast_id: 4}, @unit, 100)
    check(actions)
  end

  test "Kick hitting and killing creatures, a deflect, and Relentless Strikes' proxy" do
    ahead = fn d ->
      BezgelorCore.Telegraph.point_for_telegraph(@unit.position, 1.5 + :math.pi() / 2, d)
    end

    mob = fn n, attrs ->
      Map.merge(
        %{
          guid: 0x4000_0000 + n,
          type: :creature,
          entity_type: 0,
          position: ahead.(3.0 + n),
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

    units = [mob.(1, %{}), mob.(2, %{health: 3}), mob.(3, %{properties: %{101 => 1.0}})]
    player = Map.merge(@unit, %{faction: 166, level: 3, properties: %{35 => 500.0}})
    world = %{units_near: fn _, _ -> units end}

    for base <- [38017, 18309] do
      # Relentless Strikes also opens its threshold window (ThresholdStart).
      {caster, [_, {:schedule, _delay, id} | _] = actions} =
        Caster.cast(Caster.new(), %{spell4_base_id: base}, player, 0)

      check(actions)
      {caster, actions} = Caster.execute(caster, id, player, 0, world)
      check(actions)

      # Relentless Strikes: the proxied 70033 cast.
      for {:schedule, _delay, proxied} <- actions do
        {_caster, actions} = Caster.execute(caster, proxied, player, 0, world)
        check(actions)
      end
    end
  end
end
