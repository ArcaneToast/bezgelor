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

    # The stages of madness: fire first; each boss's death brings the next stage in.
    await_status(zone, @event, 1662, :active)
    assert eventually(fn -> count_of(zone, 46_889) == 1 and count_of(zone, 48_107) == 0 end, 10_000)
    kill_all(zone, [46_889])
    assert eventually(fn -> count_of(zone, 48_107) == 1 and count_of(zone, 48_353) == 0 end, 10_000), "the electric stage"
    kill_all(zone, [48_107])
    assert eventually(fn -> count_of(zone, 48_353) == 1 and count_of(zone, 46_483) == 0 end, 10_000), "the shadow stage"
    kill_all(zone, [48_353])
    assert eventually(fn -> count_of(zone, 46_483) == 1 end, 10_000), "the lab event boss"
    assert %{count: 3} = objective(zone, @event, 1662)
    kill_all(zone, [46_483])
    await_status(zone, @event, 1662, :succeeded)

    # The livestock (phase 6), the helms for the workers (optional).
    await_status(zone, @event, 1593, :active)
    assert eventually(fn -> count_of(zone, 45_903) + count_of(zone, 45_904) == 6 end, 10_000)
    kill_all(zone, [45_724, 45_726, 45_727, 45_728, 45_729, 45_730])
    await_status(zone, @event, 1593, :succeeded)
    advance(zone, @event, 1594, 6)

    # The air scrubbers and their six waves (phase 7).
    await_status(zone, @event, 1595, :active)
    advance(zone, @event, 1595)
    await_status(zone, @event, 2115, :active)
    assert eventually(fn -> count_of(zone, 46_882) + count_of(zone, 48_104) + count_of(zone, 48_349) == 6 end, 10_000)
    kill_all(zone, [46_882, 48_104, 48_349])
    await_status(zone, @event, 2115, :succeeded)

    # The engineering computer ends the mission.
    advance(zone, @event, 1603)
    assert %{status: :success} = event(zone, @event)
    assert event(zone, @event).medals == %{7_701 => 3}
    assert_action(zone, {:match, :finish, :success})
    assert_packets_accepted()
  end

  test "a stage boss of the veteran rows brings the same next stage" do
    # the map script's table, not a zone: the veteran rows are listed with the normal ones
    zone = zone()
    enter_sturdy(zone, connection(), position: wl(37_466), id: 7_701)
    flush()
    assert eventually(fn -> event(zone, @event) end, 3_000)
    Instance.scripts(zone, {:trigger, Enum.find(script_list(zone), &(&1.module == SpaceMadness)).id, :on_unit_death, [%{type: :creature, creature_id: 69_153}, nil]})
    assert_action(zone, {:public_event, :phase, 390, 3})
  end
end
