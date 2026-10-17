defmodule BezgelorWorld.Pvp.HoldTest do
  @moduledoc """
  Halls of the Bloodsworn's rules (`Pvp.Hold`, pure): who owns a point, the
  victory points, the rounds and their sides, the ejector panels, the end.
  """
  use ExUnit.Case, async: true
  @moduletag :no_client_data

  alias BezgelorWorld.Pvp.{Hold, Rules}

  # Small numbers: a round is 100 points, a point gives 10 a second, panels work at once.
  @rules %{
    pool: 100,
    point_rate: 10,
    round_end_ms: 1_000,
    between_prep_ms: 2_000,
    ejector_burst: 15,
    ejector_initial_ms: 5_000,
    ejector_cooldown_ms: 20_000
  }

  defp new, do: Hold.new(@rules)
  defp started(now \\ 0), do: elem(Hold.start(new(), now), 0)

  defp on(red, blue), do: %{0 => red, 1 => blue}
  defp nobody, do: %{}

  # Tick once a second until `fun` is satisfied by the events or `max` seconds pass; returns {hold, events, now}.
  defp run(h, now, presence, seconds) do
    Enum.reduce(1..seconds, {h, [], now}, fn _, {h, ev, now} ->
      now = now + 1_000
      {h, e} = Hold.tick(h, now, presence)
      {h, ev ++ e, now}
    end)
  end

  describe "the values" do
    test "the client's numbers: two rounds win, at most three, 1000 victory points, a 30 s pause of which 20 s are the preparation" do
      rules = Rules.hold()
      assert rules.rounds_to_win == 2 and rules.max_rounds == 3 and rules.pool == 1_000

      assert rules.between_prep_ms == 20_000 and
               rules.round_end_ms + rules.between_prep_ms == rules.between_rounds_ms

      assert rules.between_rounds_ms == 30_000
    end

    test "config overrides a value" do
      Application.put_env(:bezgelor_world, :pvp_hold, point_rate: 99)
      on_exit(fn -> Application.delete_env(:bezgelor_world, :pvp_hold) end)
      assert Rules.hold().point_rate == 99
      assert Hold.new().rules.point_rate == 99
    end
  end

  describe "starting" do
    test "round 1 begins with no points and no owners" do
      {h, events} = Hold.start(new(), 0)
      assert h.phase == :fight and h.round == 1
      assert {:round_started, 1, false} in events
      assert {:points, %{0 => 0, 1 => 0}} in events
      assert Hold.owned(h, 0) == 0 and Hold.owned(h, 1) == 0
    end

    test "starting twice changes nothing" do
      {h, _} = Hold.start(new(), 0)
      assert {^h, []} = Hold.start(h, 5)
    end

    test "nothing happens before the start" do
      assert {_, []} = Hold.tick(new(), 1_000, %{center: on(5, 0)})
      assert {:error, :not_fighting} = Hold.fire_panel(new(), :center, 0, 1, 1_000)
    end
  end

  describe "owning a point: the team with more living players on it" do
    test "more players take it; the capture is an event" do
      {h, events} = Hold.tick(started(), 1_000, %{center: on(2, 1)})
      assert h.owners.center == 0
      assert {:captured, :center, 0, nil} in events
    end

    test "a tie changes nothing, in either direction" do
      {h, _} = Hold.tick(started(), 1_000, %{center: on(2, 1)})
      {h, events} = Hold.tick(h, 2_000, %{center: on(2, 2)})
      assert h.owners.center == 0
      refute Enum.any?(events, &match?({:captured, _, _, _}, &1))
      {h, events} = Hold.tick(h, 3_000, %{center: on(0, 0)})

      assert (h.owners.center == 0 and events == []) or
               Enum.all?(events, &(not match?({:captured, _, _, _}, &1)))
    end

    test "the other team outnumbering takes it over, remembering the previous owner" do
      {h, _} = Hold.tick(started(), 1_000, %{west: on(3, 0)})
      {h, events} = Hold.tick(h, 2_000, %{west: on(1, 4)})
      assert h.owners.west == 1
      assert {:captured, :west, 1, 0} in events
    end

    test "each point is decided by itself" do
      {h, _} = Hold.tick(started(), 1_000, %{center: on(1, 0), east: on(0, 1), west: on(1, 0)})
      assert h.owners == %{center: 0, east: 1, west: 0}
      assert Hold.owned(h, 0) == 2 and Hold.owned(h, 1) == 1
    end
  end

  describe "victory points" do
    test "every owned point gives the rate each second; the fractions carry over" do
      h = started()
      {h, _} = Hold.tick(h, 0, %{center: on(1, 0), east: on(1, 0), west: on(0, 1)})
      {h, _} = Hold.tick(h, 1_000, nobody())
      assert h.pool == %{0 => 20, 1 => 10}

      # quarter seconds: team 1's one point is 2.5 a quarter second, kept as 2 and a half
      {h, _} = Hold.tick(h, 1_250, nobody())
      assert h.pool == %{0 => 25, 1 => 12}
      {h, _} = Hold.tick(h, 1_500, nobody())
      assert h.pool == %{0 => 30, 1 => 15}
    end

    test "the points event is sent when the points moved" do
      {h, events} = Hold.tick(started(), 1_000, %{center: on(1, 0)})
      assert {:points, %{0 => 10, 1 => 0}} in events
      {_h, events} = Hold.tick(h, 1_000, nobody())
      refute Enum.any?(events, &match?({:points, _}, &1))
    end

    test "a point nobody owns gives nothing" do
      {h, _} = Hold.tick(started(), 5_000, nobody())
      assert h.pool == %{0 => 0, 1 => 0}
    end
  end

  describe "a round and the sides" do
    test "the team that reaches the pool first wins the round; the pause follows" do
      {h, events, _} = run(started(), 0, %{center: on(1, 0), east: on(1, 0), west: on(1, 0)}, 4)
      assert {:round_won, 1, 0} in events
      assert h.wins == %{0 => 1, 1 => 0} and h.phase == :round_over
      assert h.rounds == [{1, 0}]
    end

    test "a pause, then the sides swap and everybody regroups, then the preparation ends and round 2 begins" do
      {h, _, now} = run(started(), 0, %{center: on(1, 0), east: on(1, 0), west: on(1, 0)}, 4)

      # during the pause nothing counts
      {h2, events} = Hold.tick(h, now + 500, %{center: on(0, 9)})
      assert h2 == h and events == []

      {h, events} = Hold.tick(h, now + 1_000, nobody())
      assert [{:regroup, 2, true}] = events
      assert h.phase == :prep

      {h, events} = Hold.tick(h, now + 2_500, nobody())
      assert events == []
      {h, events} = Hold.tick(h, now + 3_000, nobody())
      assert {:round_started, 2, true} in events
      assert h.phase == :fight and h.round == 2
      # a fresh round: points, owners and panels are new
      assert h.pool == %{0 => 0, 1 => 0} and h.owners == %{center: nil, east: nil, west: nil}
    end

    test "the sides swap every round: round 1 and 3 as the first, round 2 the other way" do
      assert Hold.side(1, 0) == 0 and Hold.side(1, 1) == 1
      assert Hold.side(2, 0) == 1 and Hold.side(2, 1) == 0
      assert Hold.side(3, 0) == 0 and Hold.side(3, 1) == 1
      refute Hold.swapped?(1)
      assert Hold.swapped?(2)
      refute Hold.swapped?(3)
    end

    test "two rounds win the match: the second win ends it at once" do
      {h, events, _} = play_rounds([0, 0])
      assert {:match_won, 0} in events
      assert h.phase == :over and h.winner == 0 and h.wins == %{0 => 2, 1 => 0}
    end

    test "one round each: a third decides" do
      {h, events, _} = play_rounds([0, 1, 1])
      assert h.round == 3 and h.winner == 1
      assert {:match_won, 1} in events
      assert h.wins == %{0 => 1, 1 => 2}
    end

    test "after the match is decided nothing more happens" do
      {h, _, now} = play_rounds([1, 1])
      assert {^h, []} = Hold.tick(h, now + 10_000, %{center: on(5, 0)})
    end

    test "a level pool is decided by the points owned; level again is a drawn round" do
      h = started()
      # both pools are full on the same tick: team 1 owns two points and team 0 one
      h = %{h | pool: %{0 => 100, 1 => 100}, owners: %{center: 0, east: 1, west: 1}}
      {h2, events} = Hold.tick(h, 0, nobody())
      assert {:round_won, 1, 1} in events and h2.wins == %{0 => 0, 1 => 1}

      h = %{h | owners: %{center: 0, east: 1, west: nil}}
      {h3, events} = Hold.tick(h, 0, nobody())
      assert {:round_won, 1, :draw} in events
      assert h3.wins == %{0 => 0, 1 => 0}
    end

    test "three rounds without a winner (draws) end in a draw" do
      h = %{started() | round: 3, wins: %{0 => 1, 1 => 1}}
      h = %{h | pool: %{0 => 100, 1 => 100}}
      {h, events} = Hold.tick(h, 0, nobody())
      assert {:round_won, 3, :draw} in events and {:match_won, :draw} in events
      assert h.winner == :draw
    end
  end

  describe "the ejector panels" do
    test "not ready at first, ready after the initial time (told once), then fires" do
      h = started()
      assert {:error, :not_ready} = Hold.fire_panel(h, :center, 0, 2, 1_000)

      {h, events} = Hold.tick(h, 5_000, nobody())
      assert Enum.sort(for({:panel_ready, p} <- events, do: p)) == [:center, :east, :west]
      {h, events} = Hold.tick(h, 6_000, nobody())
      refute Enum.any?(events, &match?({:panel_ready, _}, &1))

      assert {h, events} = Hold.fire_panel(h, :center, 0, 2, 6_000)
      assert {:panel_fired, :center, 0, 30, 2} in events
      assert h.pool[0] == 30
      assert {:points, %{0 => 30, 1 => 0}} in events
    end

    test "a panel cools down and says so when it is ready again" do
      {h, _} = Hold.tick(started(), 5_000, nobody())
      {h, _} = Hold.fire_panel(h, :east, 1, 1, 5_000)
      assert {:error, :not_ready} = Hold.fire_panel(h, :east, 1, 1, 24_999)
      # the others are not affected
      assert {_, _} = Hold.fire_panel(h, :west, 1, 1, 6_000)
      {h, events} = Hold.tick(h, 25_000, nobody())
      assert {:panel_ready, :east} in events
      assert {_, _} = Hold.fire_panel(h, :east, 1, 1, 25_000)
    end

    test "no enemies: nothing is gained, but the panel is used up" do
      {h, _} = Hold.tick(started(), 5_000, nobody())
      {h, events} = Hold.fire_panel(h, :center, 0, 0, 5_000)
      assert [{:panel_fired, :center, 0, 0, 0}] = events
      assert h.pool == %{0 => 0, 1 => 0}
      assert {:error, :not_ready} = Hold.fire_panel(h, :center, 0, 3, 5_001)
    end

    test "a burst can win the round" do
      {h, _} = Hold.tick(started(), 5_000, nobody())
      h = %{h | pool: %{0 => 90, 1 => 10}}
      {h, events} = Hold.fire_panel(h, :west, 0, 1, 5_000)
      assert {:round_won, 1, 0} in events
      assert h.phase == :round_over
    end

    test "an unknown point and a panel between rounds are refused" do
      {h, _} = Hold.tick(started(), 5_000, nobody())
      assert {:error, :unknown_point} = Hold.fire_panel(h, :north, 0, 1, 5_000)
      {h, _, now} = play_rounds_to_pause([0])
      assert {:error, :not_fighting} = Hold.fire_panel(h, :center, 0, 1, now)
    end
  end

  describe "the clock running out" do
    test "the team with more rounds wins" do
      h = %{started() | wins: %{0 => 0, 1 => 1}}
      assert Hold.expire(h) == {:win, 1}
    end

    test "level on rounds, the points of all rounds and the current one decide" do
      h = %{started() | scored: %{0 => 150, 1 => 100}, pool: %{0 => 10, 1 => 80}}
      assert Hold.expire(h) == {:win, 1}
      assert Hold.expire(%{h | pool: %{0 => 10, 1 => 20}}) == {:win, 0}
    end

    test "level on everything is a draw; before the first round too" do
      assert Hold.expire(started()) == :draw
      assert Hold.expire(new()) == :draw
    end
  end

  # -- helpers -------------------------------------------------------------------------------

  # Play rounds won by the listed teams (all three points held by the winner), through the pauses.
  defp play_rounds(winners) do
    Enum.reduce(winners, {started(), [], 0}, fn winner, {h, events, now} ->
      {h, now} = advance_to_fight(h, now)
      presence = %{center: team(winner), east: team(winner), west: team(winner)}
      {h, ev, now} = run(h, now, presence, 4)
      {h, events ++ ev, now}
    end)
  end

  defp play_rounds_to_pause(winners) do
    {h, events, now} = play_rounds(winners)
    {h, events, now}
  end

  defp team(0), do: on(1, 0)
  defp team(1), do: on(0, 1)

  # Through the pause and the preparation to the next round's fight.
  defp advance_to_fight(%Hold{phase: :fight} = h, now), do: {h, now}

  defp advance_to_fight(h, now) do
    {h, _} = Hold.tick(h, now + 1_000, nobody())
    {h, _} = Hold.tick(h, now + 3_000, nobody())
    {h, now + 3_000}
  end
end
