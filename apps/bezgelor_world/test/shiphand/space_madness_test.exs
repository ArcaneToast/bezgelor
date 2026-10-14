defmodule BezgelorWorld.Shiphand.SpaceMadnessTest do
  @moduledoc """
  Space Madness in a real zone instance (ScriptCase), every packet checked by the client oracle when it is available: the
  captain, the major, the airlock, the panicked workers, the lab, the hazmat suit, the four stages of madness (each ends with its
  boss, whose death brings the next stage in), the livestock, the air scrubbers' waves and the engineering computer.
  """
  use BezgelorWorld.ScriptCase, async: false
  import BezgelorWorld.ShiphandHelpers

  alias BezgelorWorld.Scripts.SpaceMadness

  @event 390

  defp zone, do: shiphand_zone(SpaceMadness, SpaceMadness.Event, @event)

  defp tick(zone, holdout), do: trigger(zone, "SpaceMadness", :on_timer, [{:holdout, holdout}, nil])

  # Plays a holdout to its end: for each wave, ticks until one of the wave's creatures stands (a wave of the theme drawn), kills them all.
  defp run_holdout(zone, holdout, waves) do
    for {ids, n} <- Enum.with_index(waves, 1) do
      assert eventually(
               fn ->
                 tick(zone, holdout)
                 Enum.any?(ids, &(alive_of(zone, &1) > 0))
               end,
               20_000
             ),
             "wave #{n} of #{holdout} did not come"

      kill_all(zone, ids)
    end

    # the last wave is counted on the next look
    assert eventually(fn -> tick(zone, holdout) && true end, 500)
  end

  test "from Captain Tero to the engineering computer: the stages follow one another; gold with every optional objective" do
    zone = zone()
    player = enter_sturdy(zone, connection(), position: wl(37_466), id: 7_701)
    flush()

    assert eventually(fn -> event(zone, @event) end, 3_000)
    for id <- [1579, 1594, 1596, 4705], do: assert(%{status: :active} = objective(zone, @event, id))

    advance(zone, @event, 1579)
    advance(zone, @event, 1588)
    move(zone, player, wl(37_702))
    await_status(zone, @event, 1602, :succeeded)

    # The observation deck: the computer and the workers the nightmares attack (phase 1).
    await_status(zone, @event, 1589, :active)
    assert eventually(fn -> count_of(zone, 46_062) + count_of(zone, 46_063) == 8 end, 10_000)
    advance(zone, @event, 1589)
    kill_all(zone, [46_131, 46_721, 46_720])
    await_status(zone, @event, 1590, :succeeded)
    advance(zone, @event, 1596, 6)

    # The lab, the hazmat suit.
    move(zone, player, wl(37_621))
    await_status(zone, @event, 1591, :succeeded)
    advance(zone, @event, 1592)
    await_status(zone, @event, 1656, :active)
    advance(zone, @event, 1656)

    # The lab's four waves come one after the other, each counted when it is cleared; the last is Exact Change 3.0.
    await_status(zone, @event, 1662, :active)
    run_holdout(zone, "lab", [[46_131, 46_720], [46_721, 46_124], [46_723, 46_722], [46_483, 46_186]])
    await_status(zone, @event, 1662, :succeeded)

    # The livestock (phase 6), the helms for the workers (optional).
    await_status(zone, @event, 1593, :active)
    assert eventually(fn -> count_of(zone, 45_903) + count_of(zone, 45_904) == 6 end, 10_000)
    kill_all(zone, [45_724, 45_726, 45_727, 45_728, 45_729, 45_730])
    await_status(zone, @event, 1593, :succeeded)
    advance(zone, @event, 1594, 6)

    # The air scrubbers and their six waves of a theme (the boss in the sixth).
    await_status(zone, @event, 1595, :active)
    advance(zone, @event, 1595)
    await_status(zone, @event, 2115, :active)

    run_holdout(zone, "scrubbers", [
      [46_661, 46_714, 46_476, 46_621],
      [46_856, 46_858, 48_098, 48_099, 48_345, 48_346],
      [46_881, 46_882, 48_101, 48_102, 48_347, 48_348],
      [46_883, 46_884, 48_103, 48_104, 48_349, 48_350],
      [46_885, 46_887, 48_105, 48_106, 48_351, 48_352],
      [46_889, 48_107, 48_353]
    ])

    await_status(zone, @event, 2115, :succeeded)

    # The engineering computer ends the mission.
    advance(zone, @event, 1603)
    assert %{status: :success} = event(zone, @event)
    assert event(zone, @event).medals == %{7_701 => 3}
    assert_action(zone, {:match, :finish, :success})
    assert_packets_accepted()
  end
end
