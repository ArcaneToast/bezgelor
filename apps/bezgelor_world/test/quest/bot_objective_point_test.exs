defmodule BezgelorWorld.DayOne.BotObjectivePointTest do
  @moduledoc """
  The point a quest ability press names (`Bot.objective_point/2`, ClientCastObjectiveAbility's
  position). The client sends the targeted unit's position; the GOOP Cannon's Proxy (36528 ->
  69964) hits a 5 m circle at that point, so a press sent with the bot's own position hit only the
  creatures beside the bot (day-one spellslinger 6975 stalled at 9/10).
  """
  use ExUnit.Case, async: true

  alias BezgelorWorld.DayOne.{Bot, Wire}

  @own {100.0, 0.0, 100.0}
  @target {127.0, 2.5, 104.0}

  test "a targeted creature's press names the creature's position, not the bot's" do
    assert Bot.objective_point(%{entity: %{position: @target}}, @own) == @target
  end

  test "a press with no unit (a zone ability, target 0) names the bot's own point" do
    assert Bot.objective_point(nil, @own) == @own
  end

  test "the press the bot sends names the targeted unit's position (read by the server's own reader)" do
    point = Bot.objective_point(%{entity: %{position: @target}}, @own)
    packet = Wire.cast_objective_ability(9, 36_528, 61_526, point)

    alias BezgelorProtocol.Packets.World.ClientCastObjectiveAbility
    {:ok, press, _} = ClientCastObjectiveAbility.read(BezgelorProtocol.PacketReader.new(packet))

    assert press.target_unit_id == 61_526
    assert press.position == @target
  end
end
