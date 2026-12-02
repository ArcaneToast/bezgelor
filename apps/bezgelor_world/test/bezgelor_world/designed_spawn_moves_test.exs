defmodule BezgelorWorld.DesignedSpawnMovesTest do
  @moduledoc """
  Captured units moved where a player can reach them (`BezgelorWorld.DesignedSpawns.apply_moves/2`).
  Production reports 7 and 9 (bez-in1x): in "Last Resistance" (5594) the Ship Controls that launch
  the transport ship floated 6 m above the Megatech Station dock, on a ship the world data lacks,
  and no player could use them.
  """
  use ExUnit.Case, async: true

  alias BezgelorWorld.DesignedSpawns
  alias BezgelorWorld.Test.ClientGround
  alias BezgelorWorld.Zone.Creatures

  @ship_controls 39962
  # Where the player of report 7 stood on the dock, and the reach the client gives the controls.
  @reporter [-8021.9, -926.6, -1277.7]
  @client_reach 5.0

  defp dist(a, b),
    do: a |> Enum.zip(b) |> Enum.map(fn {x, y} -> (x - y) ** 2 end) |> Enum.sum() |> :math.sqrt()

  test "the Ship Controls of Last Resistance stand on the dock, within the client's reach of the reporting player" do
    {:ok, defs, _designed} = Creatures.world_spawn_defs(870)
    assert [controls] = for(d <- defs, d.creature_id == @ship_controls, do: d)

    [_, y, _] = controls.position
    assert_in_delta y, -926.6, 0.01
    assert dist(controls.position, @reporter) < @client_reach
  end

  # Where the players of reports 486 and 488 (1.1.0 and 1.1.1) stood on the dock when they filed.
  @dock_reporters [[-8022.9, -926.6, -1276.9], [-8020.8, -927.0, -1273.0]]
  @dock -926.6

  defp controls_state do
    {:ok, defs, _designed} = Creatures.world_spawn_defs(870)
    [controls] = for d <- defs, d.creature_id == @ship_controls, do: d
    {1, cs} = Creatures.load_spawns(Creatures.new(870), spawns: [controls])
    [c] = Map.values(cs.creatures)
    c
  end

  test "the moved Ship Controls are sent at their height with the explicit state, not the client's ground state" do
    c = controls_state()
    assert c.spawn_def.keep_height

    {commands, {_, y, _}} = ClientGround.commands(ClientGround.payload(c))
    assert_in_delta y, @dock, 0.01
    refute ClientGround.ground_bit?(commands)
  end

  # Reports 473, 486, 488 and 521 (1.1.0 and 1.1.1): "the panel isn't interactable". The server put the
  # controls on the dock, but sent them with StateDefault: the client then lowers them towards the
  # terrain, 14.3 m below the dock, by its full 2 m, into the dock's floor.
  @tag :terrain
  test "the client draws the Ship Controls on the dock, within reach of the players who reported them" do
    c = controls_state()
    {x, _, z} = c.entity.position
    ground = BezgelorData.Terrain.height_at(870, x, z)
    assert is_number(ground) and @dock - ground > 2.0

    {_, drawn_y, _} = drawn = ClientGround.drawn_position(870, c)
    assert_in_delta drawn_y, @dock, 0.01

    for p <- @dock_reporters,
        do: assert(dist(Tuple.to_list(drawn), p) < @client_reach)

    # As 1.1.0 and 1.1.1 sent them: drawn 2 m down, inside the dock.
    sunk = %{c | spawn_def: Map.delete(c.spawn_def, :keep_height)}
    {_, sunk_y, _} = ClientGround.drawn_position(870, sunk)
    assert_in_delta sunk_y, @dock - 2.0, 0.01
  end

  test "a move takes only the captured spawn it names" do
    moves =
      DesignedSpawns.parse_moves(%{
        "moves" => [
          %{"world_id" => 1, "creature_id" => 5, "from" => [0, 0, 0], "to" => [0, -6, 0]}
        ]
      })

    assert %{1 => [_]} = moves

    named = %{creature_id: 5, position: [0.01, 0.0, 0.0]}
    elsewhere = %{creature_id: 5, position: [3.0, 0.0, 0.0]}
    other = %{creature_id: 6, position: [0.0, 0.0, 0.0]}

    assert [moved, ^elsewhere, ^other] =
             DesignedSpawns.apply_moves([named, elsewhere, other], 1, moves)

    assert moved.position == [0.0, -6.0, 0.0]
    assert moved.keep_height
    refute Map.has_key?(elsewhere, :keep_height)

    assert DesignedSpawns.apply_moves([named], 2, moves) == [named]
  end

  test "a move marked retire takes the captured spawn out of the world" do
    moves =
      DesignedSpawns.parse_moves(%{
        "moves" => [
          %{"world_id" => 1, "creature_id" => 5, "from" => [0, 0, 0], "retire" => true}
        ]
      })

    named = %{creature_id: 5, position: [0.0, 0.0, 0.0]}
    elsewhere = %{creature_id: 5, position: [3.0, 0.0, 0.0]}

    assert DesignedSpawns.apply_moves([named, elsewhere], 1, moves) == [elsewhere]
  end
end
