defmodule BezgelorWorld.Pvp.DeathmatchTest do
  @moduledoc "The arena's respawn pool rules, pure (docs/research/2026-10-12-slaughterdome.md)."
  use ExUnit.Case, async: true
  @moduletag :no_client_data
  use ExUnitProperties

  alias BezgelorWorld.Pvp.Deathmatch, as: DM

  defp match(pool \\ 4), do: DM.new(pool, %{1 => 0, 2 => 0, 3 => 1, 4 => 1})

  test "each team starts with the pool and everybody alive" do
    dm = match(6)
    assert DM.figures(dm) == {6, 6}
    assert DM.alive(dm, 0) == [1, 2]
    assert DM.winner(dm) == :none
  end

  test "a respawn takes one from the team's pool and brings the player back" do
    dm = match() |> DM.died(1)
    assert DM.alive(dm, 0) == [2]
    assert {:ok, dm} = DM.respawn(dm, 1)
    assert DM.figures(dm) == {3, 4}
    assert DM.alive(dm, 0) == [1, 2]
  end

  test "only the dead respawn, and only with a respawn left" do
    assert {:error, :not_dead} = DM.respawn(match(), 1)
    assert {:error, :not_dead} = DM.respawn(match(), 99)
    dm = match(0) |> DM.died(1)
    assert {:error, :no_lives} = DM.respawn(dm, 1)
  end

  test "a team is out when it has no respawns and nobody alive" do
    dm = match(0) |> DM.died(1)
    refute DM.eliminated?(dm, 0), "player 2 lives"
    dm = DM.died(dm, 2)
    assert DM.eliminated?(dm, 0)
    assert DM.winner(dm) == {:win, 1}
  end

  test "a team with respawns is never out, however many are dead" do
    dm = match(2) |> DM.died(1) |> DM.died(2)
    refute DM.eliminated?(dm, 0)
    assert DM.winner(dm) == :none
  end

  test "a member who left no longer counts, dead or alive" do
    dm = match(0) |> DM.died(1) |> DM.left(2)
    assert DM.eliminated?(dm, 0)
    assert DM.winner(dm) == {:win, 1}
  end

  test "both teams out at once is a draw" do
    dm = DM.new(0, %{1 => 0, 2 => 1}) |> DM.died(1) |> DM.died(2)
    assert DM.winner(dm) == :draw
  end

  test "at the time limit the higher standing (respawns plus living players) wins; level is a draw" do
    dm = match(4)
    assert DM.expire(dm) == :draw
    dm = DM.died(dm, 1)
    assert DM.standing(dm, 0) == 5 and DM.standing(dm, 1) == 6
    assert DM.expire(dm) == {:win, 1}
    {:ok, dm} = DM.respawn(dm, 1)
    # 3 + 2 against 4 + 2
    assert DM.expire(dm) == {:win, 1}
  end

  property "a pool never goes below zero and a respawn takes exactly one while it lasts" do
    check all pool <- StreamData.integer(0..6), deaths <- StreamData.integer(0..12) do
      dm =
        Enum.reduce(1..max(deaths, 1), match(pool), fn _, dm ->
          dm = DM.died(dm, 1)

          case DM.respawn(dm, 1) do
            {:ok, dm} -> dm
            {:error, :no_lives} -> dm
          end
        end)

      {red, _} = DM.figures(dm)
      assert red >= 0
      assert red == max(pool - max(deaths, 1), 0)
    end
  end
end
