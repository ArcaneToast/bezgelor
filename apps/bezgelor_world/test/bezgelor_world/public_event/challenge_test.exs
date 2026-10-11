defmodule BezgelorWorld.ChallengeTest do
  @moduledoc "The pure challenge logic on the real Challenge and ChallengeTier rows."
  use ExUnit.Case, async: true

  alias BezgelorProtocol.Packets.World.{ServerChallengeResult, ServerChallengeUpdate}
  alias BezgelorWorld.Challenge

  # 77 "Grinding Up Gronyx": Combat, TargetGroup 2248, tiers 3/6/8, area 786 (Algoroc 13).
  @gronyx 77
  @gronyx_tg 2248
  # 1044 "Skittering Slaughter": Combat, auto-start (0x20), tiers 6/10/20, start location 42359.
  @spiders 1044
  # 47 "Supply Run": General, time-tiered (0xC): goal 1 (tier 0 = 0 -> 1), silver 90 s left, gold 120 s left.
  @supply_run 47

  defp results(out), do: for({:send, %ServerChallengeResult{result: r, data: d}} <- out, do: {ServerChallengeResult.result(r), d})
  defp updates(out), do: for({:send, %ServerChallengeUpdate{challenges: cs}} <- out, c <- cs, do: c)

  defp unlocked(id) do
    {s, _} = Challenge.unlock(%Challenge{}, id, 0)
    s
  end

  test "table data: type, target, tiers, area, flags" do
    assert %{type: 0, target: @gronyx_tg, tiers: [3, 6, 8], restriction_zone: 786, time_tiered: false} = Challenge.info(@gronyx)
    assert %{type: 2, time_tiered: true, tiers: [0, 90_000, 120_000]} = Challenge.info(@supply_run)
    assert Challenge.goal(Challenge.info(@supply_run), 0) == 1
    assert Challenge.tiers_for(Challenge.info(@gronyx), 6) == 2
    assert Challenge.time_tiers(Challenge.info(@supply_run), 100_000) == 2
    assert Challenge.time_tiers(Challenge.info(@supply_run), 130_000) == 3
    assert Challenge.time_tiers(Challenge.info(@supply_run), 10_000) == 1
    # GameFormula 1268: 100 points per tier.
    assert Challenge.reward_points(3) == 300
  end

  test "challenge TargetGroups resolve through types 9 and 11 (Skeech Slayer: 8851 -> 2309, 8852)" do
    assert 8851 in Challenge.creature_groups(11_580)
    assert 8851 in Challenge.creature_groups(17_185)
    assert @gronyx_tg in Challenge.creature_groups(21_001)
    assert Challenge.creature_groups(999_999) == []
  end

  test "entering an area unlocks its challenges once: Update then Result Unlock" do
    {s, out} = Challenge.zones_entered(%Challenge{}, [786, 13], 0)
    assert {0, 0} in results(out)
    assert Enum.any?(updates(out), &(&1.id == @gronyx and &1.unlocked and not &1.activated))
    assert {:save, @gronyx, %{unlocked_at: _}} = Enum.find(out, &match?({:save, @gronyx, _}, &1))
    {_s, out} = Challenge.zones_entered(s, [786, 13], 10)
    refute Enum.any?(results(out), &(&1 == {0, 0}))
  end

  test "activate, tiers achieved, gold completes with rewards and a cooldown" do
    s = unlocked(@gronyx)
    {s, out} = Challenge.activate(s, @gronyx, 1_000, %{zones: [786, 13]})
    assert {1, 0} in results(out)
    assert [%{activated: true, goal_count: 3, time_total_active: 300_000, time_activated_dt: 300_000}] = updates(out)
    assert {:share, @gronyx} in out

    kill = {:kill, 21_001, [@gronyx_tg]}

    {s, out} = Enum.reduce(1..3, {s, []}, fn _, {s, _} -> Challenge.event(s, kill, 2_000, %{zones: [786]}) end)
    # Bronze reached: TierAchieved with the 0-based tier.
    assert {9, 0} in results(out)
    assert [%{current_tier: 1, current_count: 3, goal_count: 6}] = updates(out)

    {s, _} = Enum.reduce(1..3, {s, []}, fn _, {s, _} -> Challenge.event(s, kill, 3_000, %{zones: [786]}) end)
    {s, out} = Enum.reduce(1..2, {s, []}, fn _, {s, _} -> Challenge.event(s, kill, 4_000, %{zones: [786]}) end)

    assert {8, 3} in results(out)
    assert {:reward, @gronyx, 3, true} in out
    refute Challenge.active?(s, @gronyx)
    assert [%{activated: false, on_cooldown: true, completion_count: 1, last_reward_tier: 3}] = updates(out)

    # On cooldown now.
    {_s, out} = Challenge.activate(s, @gronyx, 5_000, %{zones: [786]})
    assert results(out) == [{11, 0}]
  end

  test "the timer runs out: with a tier it completes (TimerExpired, then Completed); without, it fails" do
    s = unlocked(@gronyx)
    {s, _} = Challenge.activate(s, @gronyx, 0, %{})
    {s, _} = Enum.reduce(1..4, {s, []}, fn _, {s, _} -> Challenge.event(s, {:kill, 1, [@gronyx_tg]}, 10, %{}) end)
    {s2, out} = Challenge.tick(s, 300_000, %{})
    assert [{4, 0}, {8, 1} | _] = results(out)
    assert {:reward, @gronyx, 1, false} in out
    refute Challenge.active?(s2, @gronyx)

    s = unlocked(@gronyx)
    {s, _} = Challenge.activate(s, @gronyx, 0, %{})
    {s, out} = Challenge.tick(s, 300_001, %{})
    assert {4, 0} in results(out)
    refute Enum.any?(out, &match?({:reward, _, _, _}, &1))
    assert s.records[@gronyx].failure_count == 1
  end

  test "leaving the area: a warning and the 10 s timer; coming back clears it; staying out fails" do
    s = unlocked(@gronyx)
    {s, _} = Challenge.activate(s, @gronyx, 0, %{zones: [786]})
    {s, out} = Challenge.tick(s, 1_000, %{zones: [13]})
    assert results(out) == [{12, 0}]
    assert [%{left_area: true, time_area_fail_dt: 10_000}] = updates(out)
    {s, out} = Challenge.tick(s, 2_000, %{zones: [786, 13]})
    assert results(out) == [{12, 0}]
    assert [%{left_area: false}] = updates(out)
    {s, _} = Challenge.tick(s, 3_000, %{zones: [13]})
    {_s, out} = Challenge.tick(s, 13_000, %{zones: [13]})
    assert {5, 0} in results(out)
  end

  test "refusals: not at the start location, outside the area, another of the type replaces" do
    s = unlocked(@spiders)
    {_s, out} = Challenge.activate(s, @spiders, 0, %{position: {0.0, 0.0, 0.0}})
    assert results(out) == [{7, 0}]

    s = unlocked(@gronyx)
    {_s, out} = Challenge.activate(s, @gronyx, 0, %{zones: [13]})
    assert results(out) == [{7, 0}]

    s = s |> Challenge.unlock(76, 0) |> elem(0)
    {s, _} = Challenge.activate(s, @gronyx, 0, %{})
    {s, out} = Challenge.activate(s, 76, 10, %{})
    assert [{3, 0}, {10, @gronyx}, {1, 0}] = results(out) |> Enum.sort_by(fn {r, _} -> {r != 3, r != 10} end)
    assert Challenge.active?(s, 76)
    refute Challenge.active?(s, @gronyx)
  end

  test "auto-start: a qualifying kill starts a Combat challenge with flag 0x20 and counts" do
    info = Challenge.info(@spiders)
    assert Bitwise.band(info.flags, 0x20) != 0
    s = unlocked(@spiders)
    {s, out} = Challenge.event(s, {:kill, 1, [info.target]}, 0, %{zones: [info.restriction_zone]})
    assert {1, 0} in results(out)
    assert s.active[@spiders].count == 1
  end

  test "time-tiered: reaching the goal with time left gives the tiers by the time remaining" do
    s = unlocked(@supply_run)
    {s, _} = Challenge.activate(s, @supply_run, 0, %{force: true})
    {_s, out} = Challenge.progress(s, @supply_run, 1, 170_000)
    # 130 s left: silver (90 s) and gold (120 s).
    assert {8, 3} in results(out)
  end

  test "sharing: an offer, accept starts it; an unanswered offer times out" do
    s = unlocked(@gronyx)
    {s, out} = Challenge.offered(s, @gronyx, 0x2000_0001, 0)
    assert [{:send, %{challenge_id: @gronyx, sharer_unit_id: 0x2000_0001}}] = out
    {s2, out} = Challenge.accept_shared(s, @gronyx, 10, %{zones: [786]})
    assert Challenge.active?(s2, @gronyx)
    refute {:share, @gronyx} in out

    {_s, out} = Challenge.tick(s, 30_000, %{})
    assert [{:send, %{challenge_id: @gronyx}}] = out
  end

  test "login: every unlocked challenge in one ServerChallengeUpdate" do
    s = %Challenge{} |> Challenge.unlock(@gronyx, 0) |> elem(0) |> Challenge.unlock(76, 0) |> elem(0)
    assert %ServerChallengeUpdate{challenges: [%{id: 76}, %{id: @gronyx}]} = Challenge.login_packet(s, 0)
  end
end
