defmodule BezgelorWorld.DayOne.DoorChooserTest do
  @moduledoc """
  The day-one bot's door chooser (`BezgelorWorld.DayOne.Knowledge.door_candidates/5`, the filter behind
  `door/4`): a pad is taken only when its far end is nearer the target than the bot is, so a door that
  leads away from the target is never taken, and a pad tried in the journey is not taken again.
  """
  use ExUnit.Case, async: true

  alias BezgelorWorld.DayOne.Knowledge

  # A pad record as `BezgelorWorld.Teleporters` gives it.
  defp pad(id, pad_pos, far_pos, world \\ 1),
    do: %{id: id, position: pad_pos, to: %{position: far_pos, world_id: world}}

  # The bot stands on the surface at (0, 100, 0); the target is in a lab at (420, 0, 0), whose floor is
  # at (400, 0, 0) for the pad at (5, 100, 0) on the surface.
  @from {0.0, 100.0, 0.0}
  @target {420.0, 0.0, 0.0}
  @lab {400.0, 0.0, 0.0}

  test "takes a pad whose far end is nearer the target than the bot" do
    pads = [pad(1, {5.0, 100.0, 0.0}, @lab)]

    assert [%{id: 1}] = Knowledge.door_candidates(pads, 1, @from, @target)
  end

  test "does not take a pad that leads away from the target" do
    # Its far end is 400 units on the other side of the bot.
    pads = [pad(2, {5.0, 100.0, 0.0}, {-400.0, 0.0, 0.0})]

    assert [] == Knowledge.door_candidates(pads, 1, @from, @target)
  end

  test "a pad already tried in this journey is not taken again" do
    pads = [pad(1, {5.0, 100.0, 0.0}, @lab)]

    assert [] == Knowledge.door_candidates(pads, 1, @from, @target, MapSet.new([1]))
  end

  test "a pad whose far end is in another world is not taken" do
    pads = [pad(1, {5.0, 100.0, 0.0}, @lab, 2)]

    assert [] == Knowledge.door_candidates(pads, 1, @from, @target)
  end
end
