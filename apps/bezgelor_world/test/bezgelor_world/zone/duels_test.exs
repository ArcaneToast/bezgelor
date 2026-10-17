defmodule BezgelorWorld.Zone.DuelsTest do
  @moduledoc "The duel state machine and rules (pure)."
  use ExUnit.Case, async: true
  @moduletag :no_client_data

  alias BezgelorWorld.Zone.Duels

  alias BezgelorProtocol.Packets.World.{
    ServerDuelCancelWarning,
    ServerDuelChallenge,
    ServerDuelCountdown,
    ServerDuelLeftArea,
    ServerDuelResult,
    ServerDuelStart
  }

  @a 0x2000_0001
  @b 0x2000_0002
  @c 0x2000_0003

  defp view(guid, overrides \\ %{}) do
    Map.merge(
      %{
        guid: guid,
        character_id: guid - 0x2000_0000,
        name: "P#{guid - 0x2000_0000}",
        faction: 167,
        position: {0.0, 0.0, 0.0},
        alive?: true,
        in_combat?: false,
        ignoring_duels?: false,
        sanctuary?: false
      },
      overrides
    )
  end

  defp requested do
    {:ok, ds, _} =
      Duels.initiate(Duels.new(), view(@a), view(@b, %{position: {10.0, 0.0, 0.0}}), 0)

    ds
  end

  defp counting do
    {ds, _} = Duels.accept(requested(), @b, %{@a => {0.0, 0.0, 0.0}, @b => {10.0, 0.0, 0.0}}, 100)
    ds
  end

  defp active do
    %{id: id} = Duels.duel_of(counting(), @a)
    {ds, _} = Duels.timer(counting(), id, :countdown, 5_100)
    ds
  end

  defp sends(effects, guid), do: for({:send, ^guid, p} <- effects, do: p)

  defp result(effects, guid),
    do: Enum.find(sends(effects, guid), &match?(%ServerDuelResult{}, &1))

  defp event(effects, name),
    do:
      Enum.find_value(effects, fn
        {:event, ^name, s} -> s
        _ -> nil
      end)

  describe "initiate" do
    test "challenge both players and the onlookers, and expire the request later" do
      {:ok, ds, effects} = Duels.initiate(Duels.new(), view(@a), view(@b), 0)
      packet = %ServerDuelChallenge{challenger_unit_id: @a, opponent_unit_id: @b}

      assert sends(effects, @a) == [packet]
      assert sends(effects, @b) == [packet]
      assert {:onlookers, {@a, @b}, packet} in effects
      assert {:timer, 1, :request, Duels.request_timeout_ms()} in effects
      assert %{phase: :requested, challenger: @a, opponent: @b} = Duels.duel_of(ds, @b)
      # Nobody can hurt anybody yet.
      assert Duels.opponent(ds, @a) == nil
    end

    test "refusals, with the client's reason" do
      ds = requested()
      f = Duels.failures()

      cases = [
        {Duels.new(), view(@a, %{alive?: false}), view(@b), :you_dead},
        {Duels.new(), view(@a), nil, :invalid_target},
        {Duels.new(), view(@a), view(@a), :invalid_target},
        {ds, view(@a), view(@c), :you_have_request_pending},
        {ds, view(@c), view(@b), :player_has_request_pending},
        {active(), view(@a), view(@c), :you_dueling},
        {active(), view(@c), view(@a), :player_dueling},
        {Duels.new(), view(@a), view(@b, %{alive?: false}), :player_dead},
        {Duels.new(), view(@a, %{sanctuary?: true}), view(@b), :cannot_duel_here},
        {Duels.new(), view(@a), view(@b, %{sanctuary?: true}), :player_cannot_duel_there},
        {Duels.new(), view(@a), view(@b, %{faction: 166}), :same_faction_only},
        {Duels.new(), view(@a, %{in_combat?: true}), view(@b), :you_in_combat},
        {Duels.new(), view(@a), view(@b, %{in_combat?: true}), :player_in_combat},
        {Duels.new(), view(@a), view(@b, %{position: {41.0, 0.0, 0.0}}), :too_far},
        {Duels.new(), view(@a), view(@b, %{ignoring?: fn 1 -> true end}), :ignoring_you},
        {Duels.new(), view(@a), view(@b, %{ignoring_duels?: true}), :ignoring_duels}
      ]

      for {ds, c, t, reason} <- cases do
        assert {:error, ^reason} = Duels.initiate(ds, c, t, 0)
        assert is_integer(f[reason])
      end

      assert f.ignoring_duels == 15 and f.invalid_target == 12 and f.too_far == 8
    end

    test "range is horizontal: height doesn't count" do
      assert {:ok, _, _} =
               Duels.initiate(Duels.new(), view(@a), view(@b, %{position: {30.0, 80.0, 0.0}}), 0)
    end
  end

  describe "accept, decline, expiry" do
    test "accept: countdown to both, flag between them, dismount, countdown timer" do
      ds = requested()
      %{timers: _} = d = Duels.duel_of(ds, @a)
      ds = Duels.put_timer(ds, d.id, :request, make_ref())

      {ds, effects} = Duels.accept(ds, @b, %{@a => {0.0, 0.0, 0.0}, @b => {10.0, 0.0, 4.0}}, 100)
      countdown = %ServerDuelCountdown{challenger_unit_id: @a, opponent_unit_id: @b}

      assert sends(effects, @a) == [countdown] and sends(effects, @b) == [countdown]
      assert [{:cancel_timer, _}] = for({:cancel_timer, _} = e <- effects, do: e)
      assert {:flag, :spawn, d.id, {5.0, 0.0, 2.0}, 47128} in effects
      assert {:dismount, @a} in effects and {:dismount, @b} in effects
      assert {:timer, d.id, :countdown, Duels.countdown_ms()} in effects
      assert %{phase: :countdown, center: {5.0, +0.0, 2.0}} = Duels.duel_of(ds, @a)
    end

    test "a Dominion challenger plants the Dominion flag" do
      {:ok, ds, _} =
        Duels.initiate(Duels.new(), view(@a, %{faction: 166}), view(@b, %{faction: 166}), 0)

      {_ds, effects} = Duels.accept(ds, @b, %{@a => {0.0, 0.0, 0.0}, @b => {0.0, 0.0, 0.0}}, 1)
      assert Enum.any?(effects, &match?({:flag, :spawn, _, _, 47130}, &1))
    end

    test "only the challenged player can accept or decline" do
      assert Duels.accept(requested(), @a, %{}, 1) == :ignore
      assert Duels.decline(requested(), @a, 1) == :ignore
      assert Duels.accept(Duels.new(), @b, %{}, 1) == :ignore
    end

    test "decline: reason 4, challenger as winner, to the two only" do
      {ds, effects} = Duels.decline(requested(), @b, 1)

      assert %ServerDuelResult{winner_unit_id: @a, loser_unit_id: @b, reason: 4} =
               result(effects, @a)

      assert result(effects, @b) == result(effects, @a)
      refute Enum.any?(effects, &match?({:onlookers, _, _}, &1))
      assert Duels.duel_of(ds, @a) == nil and Duels.duel_of(ds, @b) == nil
      assert %{reason: :declined, phase: :requested} = event(effects, :finished)
    end

    test "a request expires: cancelled (reason 5), which closes the prompt" do
      {ds, effects} = Duels.timer(requested(), 1, :request, 30_000)
      assert %ServerDuelResult{reason: 5} = result(effects, @b)
      assert %{reason: :cancelled, cause: :expired, winner: nil} = event(effects, :finished)
      assert Duels.duel_of(ds, @a) == nil
    end

    test "stale timers are ignored" do
      assert Duels.timer(counting(), 1, :request, 1) == :ignore
      assert Duels.timer(Duels.new(), 7, :countdown, 1) == :ignore
    end
  end

  describe "countdown and start" do
    test "start: both get ServerDuelStart, can hurt each other and are checked against the area" do
      {ds, effects} = Duels.timer(counting(), 1, :countdown, 5_100)
      start = %ServerDuelStart{challenger_unit_id: @a, opponent_unit_id: @b}
      assert sends(effects, @a) == [start] and sends(effects, @b) == [start]
      assert {:opponent, @a, @b} in effects and {:opponent, @b, @a} in effects
      assert {:check_position, @a} in effects
      assert Duels.opponent(ds, @a) == @b and Duels.opponent(ds, @b) == @a
      assert Duels.active_duelists(ds) == MapSet.new([@a, @b])
    end

    test "leaving during the countdown cancels it" do
      {_ds, effects} = Duels.left(counting(), @a, :logout, 200)
      assert %ServerDuelResult{reason: 5} = result(effects, @b)
      assert %{reason: :cancelled, cause: :logout, phase: :countdown} = event(effects, :finished)
      assert Enum.any?(effects, &match?({:flag, :destroy, _}, &1)) == false
    end
  end

  describe "active duel" do
    test "the opponent's lethal blow: defeated (reason 0), seen by onlookers, opponents released" do
      ds = active()
      assert Duels.lethal_duel_blow?(ds, @b, @a)
      refute Duels.lethal_duel_blow?(ds, @b, @c)

      {ds, effects} = Duels.defeated(ds, @b, @a, 9_000)
      packet = %ServerDuelResult{winner_unit_id: @a, loser_unit_id: @b, reason: 0}
      assert result(effects, @a) == packet and result(effects, @b) == packet
      assert {:onlookers, {@a, @b}, packet} in effects
      assert {:opponent, @a, nil} in effects and {:opponent, @b, nil} in effects
      assert {:release, @a, @b} in effects and {:release, @b, @a} in effects

      assert %{winner: @a, loser: @b, reason: :defeated, duration_ms: 3_900} =
               event(effects, :finished)

      assert Duels.opponent(ds, @a) == nil
    end

    test "defeat needs the opponent" do
      assert Duels.defeated(active(), @b, @c, 1) == :ignore
      assert Duels.defeated(counting(), @b, @a, 1) == :ignore
    end

    test "forfeit: reason 2, the other player wins" do
      {_ds, effects} = Duels.forfeit(active(), @b, 6_000)

      assert %ServerDuelResult{winner_unit_id: @a, loser_unit_id: @b, reason: 2} =
               result(effects, @a)
    end

    test "forfeit before the start: a challenger withdraws, the challenged declines" do
      {_ds, effects} = Duels.forfeit(requested(), @a, 1)
      assert %ServerDuelResult{reason: 5} = result(effects, @a)
      {_ds, effects} = Duels.forfeit(requested(), @b, 1)
      assert %ServerDuelResult{reason: 4} = result(effects, @a)
      assert Duels.forfeit(Duels.new(), @a, 1) == :ignore
    end

    for cause <- [:logout, :teleport, :death, :mount, :sanctuary] do
      test "#{cause} during the duel forfeits it (reason 3)" do
        {_ds, effects} = Duels.left(active(), @a, unquote(cause), 7_000)

        assert %ServerDuelResult{winner_unit_id: @b, loser_unit_id: @a, reason: 3} =
                 result(effects, @b)

        assert %{cause: unquote(cause)} = event(effects, :finished)
      end
    end

    test "entering a sanctuary with a challenge pending declines it" do
      {_ds, effects} = Duels.left(requested(), @b, :sanctuary, 1)

      assert %ServerDuelResult{reason: 4, winner_unit_id: @a, loser_unit_id: @b} =
               result(effects, @b)

      {_ds, effects} = Duels.left(requested(), @a, :sanctuary, 1)
      assert %ServerDuelResult{reason: 5} = result(effects, @b)
    end

    test "a GM ends a duel: cancelled, no winner" do
      ds = active()
      %{id: id} = Duels.duel_of(ds, @a)
      {ds, effects} = Duels.cancel(ds, id, :gm, 8_000)
      assert %ServerDuelResult{reason: 5} = result(effects, @a)
      assert %{winner: nil, cause: :gm} = event(effects, :finished)
      assert Duels.list(ds) == []
      assert Duels.cancel(ds, id, :gm, 1) == :ignore
    end
  end

  describe "the area" do
    test "leave: warning and timer; come back: warning cancelled" do
      ds = active()
      %{id: id, center: center} = Duels.duel_of(ds, @a)
      assert center == {5.0, 0.0, 0.0}

      assert Duels.moved(ds, @a, {50.0, 0.0, 0.0}, 6_000) == :ignore

      {ds, effects} = Duels.moved(ds, @a, {56.0, 0.0, 0.0}, 6_000)
      assert sends(effects, @a) == [%ServerDuelLeftArea{}]
      assert {:timer, id, {:left_area, @a}, Duels.left_area_ms()} in effects

      # Still outside: nothing new.
      assert Duels.moved(ds, @a, {60.0, 0.0, 0.0}, 6_500) == :ignore

      ds = Duels.put_timer(ds, id, {:left_area, @a}, make_ref())
      {ds, effects} = Duels.moved(ds, @a, {20.0, 0.0, 0.0}, 7_000)
      assert sends(effects, @a) == [%ServerDuelCancelWarning{}]
      assert [{:cancel_timer, _}] = for({:cancel_timer, _} = e <- effects, do: e)
      assert Duels.timer(ds, id, {:left_area, @a}, 16_000) == :ignore
    end

    test "staying out until the warning runs out forfeits (reason 1)" do
      ds = active()
      %{id: id} = Duels.duel_of(ds, @a)
      {ds, _} = Duels.moved(ds, @b, {5.0, 0.0, 70.0}, 6_000)
      {_ds, effects} = Duels.timer(ds, id, {:left_area, @b}, 16_000)

      assert %ServerDuelResult{winner_unit_id: @a, loser_unit_id: @b, reason: 1} =
               result(effects, @a)
    end

    test "only active duels have an area" do
      assert Duels.moved(counting(), @a, {500.0, 0.0, 0.0}, 1) == :ignore
      assert Duels.moved(Duels.new(), @a, {500.0, 0.0, 0.0}, 1) == :ignore
    end
  end

  describe "rules" do
    test "duel opponents are hostile to each other, and to each other's pets" do
      a = %{guid: @a, type: :player, duel_opponent: @b}
      b = %{guid: @b, type: :player, duel_opponent: @a}
      c = %{guid: @c, type: :player}
      pet_of_b = %{guid: 0x4000_0001, type: :creature, owner_guid: @b, duel_opponent: @a}

      assert Duels.hostile?(a, b) and Duels.hostile?(b, a)
      assert Duels.hostile?(a, pet_of_b) and Duels.hostile?(pet_of_b, a)

      refute Duels.hostile?(a, c) or Duels.hostile?(c, a) or
               Duels.hostile?(c, %{guid: @a, type: :player})
    end

    test "only the duellist itself, its opponent and creatures affect a duellist" do
      a = %{guid: @a, type: :player, duel_opponent: @b}
      b = %{guid: @b, type: :player, duel_opponent: @a}
      c = %{guid: @c, type: :player}
      creature = %{guid: 0x4000_0009, type: :creature}

      assert Duels.interferes?(a, c)
      refute Duels.interferes?(a, a) or Duels.interferes?(a, b) or Duels.interferes?(a, creature)
      # A duellist may still help others, and outsiders each other.
      refute Duels.interferes?(c, a) or Duels.interferes?(c, %{guid: 0x2000_0004, type: :player})
    end
  end

  test "heals: not the opponent, and a duellist only by itself" do
    alias BezgelorWorld.Spell.SupportEffects
    base = %{type: :player, faction: 167, alive?: true, health: 100}
    a = Map.merge(base, %{guid: @a, duel_opponent: @b})
    b = Map.merge(base, %{guid: @b, duel_opponent: @a})
    c = Map.put(base, :guid, @c)

    assert SupportEffects.healable?(a, a)
    refute SupportEffects.healable?(b, a)
    refute SupportEffects.healable?(a, c)
    assert SupportEffects.healable?(c, a)
    assert SupportEffects.healable?(c, Map.put(base, :guid, 0x2000_0004))
  end

  test "client values come from GameFormula 896 and 953" do
    assert Duels.countdown_ms() == 5_000
    assert Duels.left_area_ms() == 10_000
  end
end
