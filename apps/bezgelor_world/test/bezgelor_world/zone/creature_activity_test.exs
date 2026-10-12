defmodule BezgelorWorld.Zone.CreatureActivityTest do
  @moduledoc """
  Idle creatures far from every player sleep (issue #93): the cell test, and
  the zone tick leaving sleeping creatures alone while fighting ones keep going.
  """
  use ExUnit.Case, async: false

  alias BezgelorCore.AI
  alias BezgelorWorld.CreatureViewers
  alias BezgelorWorld.Zone.{CreatureActivity, Creatures}

  @world 1
  # Famished Boreal Snowstalker: hostile, attacks.
  @snowstalker 11441

  setup do
    on_exit(fn -> CreatureViewers.remove_all(self()) end)
    :ok
  end

  defp player(position),
    do: %{position: position, hit_radius: 1.0, faction: 166, alive?: true, level: 3, connection: nil, stealthed?: false}

  defp now, do: System.monotonic_time(:millisecond)

  defp hostile(cs, position) do
    {{:ok, guid}, cs} = Creatures.spawn(cs, 2, position)

    cs =
      Creatures.update(cs, guid, fn c ->
        c
        |> put_in([Access.key(:entity), Access.key(:creature_id)], @snowstalker)
        |> Map.put(:spawn_def, %{faction1: 171, faction2: 171, entity_type: 0})
      end)

    {guid, cs}
  end

  describe "awake?/3" do
    test "every point within the range of a player is awake, wherever the player stands in its cell" do
      for {px, pz} <- [{0.0, 0.0}, {99.9, 99.9}, {1234.5, -678.9}, {-0.1, 100.0}], angle <- 0..35 do
        players = %{1 => %{position: {px, 5.0, pz}}}
        cells = CreatureActivity.awake_cells(players)
        rad = angle * 10 * :math.pi() / 180
        # Right at the range (200 units), in 36 directions.
        {cx, cz} = {px + 200.0 * :math.cos(rad), pz + 200.0 * :math.sin(rad)}
        assert CreatureActivity.awake?(cells, {cx, 0.0, cz}), "#{inspect({px, pz})} at #{angle * 10} degrees"
      end
    end

    test "far creatures are asleep; the awake area is bounded" do
      cells = CreatureActivity.awake_cells(%{1 => %{position: {1000.0, 0.0, 1000.0}}})
      refute CreatureActivity.awake?(cells, {1000.0, 0.0, 1300.0})
      refute CreatureActivity.awake?(cells, {5000.0, 0.0, 5000.0})
      # 25 cells for one player, not the whole world.
      assert MapSet.size(cells) == 25
    end

    test "nobody in the zone: nothing is awake" do
      assert MapSet.size(CreatureActivity.awake_cells(%{})) == 0
    end

    test "several players: the union of their areas" do
      cells =
        CreatureActivity.awake_cells(%{
          1 => %{position: {0.0, 0.0, 0.0}},
          2 => %{position: {5000.0, 0.0, 0.0}}
        })

      assert CreatureActivity.awake?(cells, {100.0, 0.0, 0.0})
      assert CreatureActivity.awake?(cells, {5100.0, 0.0, 0.0})
      refute CreatureActivity.awake?(cells, {2500.0, 0.0, 0.0})
    end
  end

  describe "Creatures.tick/4" do
    test "a creature near a player aggroes; the same creature far from every player sleeps" do
      {near, cs} = hostile(Creatures.new(@world), {5000.0, 0.0, 5000.0})
      {far, cs} = hostile(cs, {-5000.0, 0.0, -5000.0})
      players = %{77 => player({5008.0, 0.0, 5000.0})}

      {cs, _} = Creatures.tick(cs, players, now(), idle: true)
      assert AI.in_combat?(Creatures.get(cs, near, now()).ai)
      refute AI.in_combat?(Creatures.get(cs, far, now()).ai)
    end

    test "the radius decides: the same creature is awake with a wide range and asleep with a narrow one" do
      {guid, cs} = hostile(Creatures.new(@world), {5000.0, 0.0, 5000.0})
      players = %{77 => player({5008.0, 0.0, 5000.0})}

      {narrow, _} = Creatures.tick(cs, players, now(), idle: true, activity_range: 4.0)
      refute AI.in_combat?(Creatures.get(narrow, guid, now()).ai)

      {wide, _} = Creatures.tick(cs, players, now(), idle: true)
      assert AI.in_combat?(Creatures.get(wide, guid, now()).ai)
    end

    test "a creature already fighting is never put to sleep, however far the players are" do
      {guid, cs} = hostile(Creatures.new(@world), {5000.0, 0.0, 5000.0})
      cs = Creatures.enter_combat(cs, guid, 77, now())
      assert AI.in_combat?(Creatures.get(cs, guid, now()).ai)

      # The only player is 10 km away; the creature's fight still ticks (its target is gone: it evades).
      players = %{99 => player({-9000.0, 0.0, -9000.0})}
      {cs, _} = Creatures.tick(cs, players, now(), idle: true)
      assert Creatures.get(cs, guid, now()).ai.state in [:evade, :idle]
    end

    test "no players: nobody is looked at" do
      {guid, cs} = hostile(Creatures.new(@world), {5000.0, 0.0, 5000.0})
      {cs2, casts} = Creatures.tick(cs, %{}, now(), idle: true)
      assert cs2 == cs
      assert casts == []
      assert guid in Map.keys(cs2.creatures)
    end
  end
end
