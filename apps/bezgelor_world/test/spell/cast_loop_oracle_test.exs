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
    [_, {:schedule, 0, id}] = actions

    {caster, actions} = Caster.execute(caster, id, @unit, 0)
    check(actions)

    {_, actions} = Caster.cast(caster, %{spell4_base_id: 38017, client_cast_id: 4}, @unit, 100)
    check(actions)
  end
end
