defmodule BezgelorWorld.Shiphand.DeepSpaceExplorationTest do
  @moduledoc """
  Deep Space Exploration in a real zone instance (ScriptCase), every packet checked by the client oracle when it is available:
  the Starhelm, the ship on end and its life support, the hatch into the Steel Serpent, its lasers, cells, forces, Captain
  Rotfin, the crew, the cortex and the escape hatch; the upside-down ship's engine room, Riptide and the restabilizer; the crew at
  the Starlab. The group is taken from place to place as the steps begin.
  """
  use BezgelorWorld.ScriptCase, async: false
  import BezgelorWorld.ShiphandHelpers

  alias BezgelorWorld.Scripts.DeepSpaceExploration

  @event 447

  defp zone, do: shiphand_zone(DeepSpaceExploration, DeepSpaceExploration.Event, @event)

  defp near?(location, wl_id), do: assert_in_delta(elem(location.position, 2), elem(wl(wl_id), 2), 1.0)

  test "from the Starhelm to the crew at the Starlab, through four places; gold with every optional objective" do
    zone = zone()
    player = enter_sturdy(zone, connection(), position: wl(38_906), id: 7_701)
    flush()

    assert eventually(fn -> event(zone, @event) end, 3_000)
    for id <- [1843, 1848, 2156, 2112, 2108, 1988, 4706], do: assert(%{status: :active} = objective(zone, @event, id))

    # The Starhelm: gather, talk to Captain Tyrania. The ship is taken (phase 1): the group is on end in the Starlab.
    move(zone, player, wl(39_025))
    await_status(zone, @event, 1843, :succeeded)
    advance(zone, @event, 1844)
    near?(await_teleport(), 39_183)
    assert eventually(fn -> count_of(zone, 48_994) + count_of(zone, 49_799) == 8 and count_of(zone, 49_043) == 1 end, 10_000)
    advance(zone, @event, 1851, 8)
    await_status(zone, @event, 1851, :succeeded)

    # The airlock hatch leads into the Steel Serpent (phase 2).
    advance(zone, @event, 2000)
    near?(await_teleport(), 39_172)
    assert eventually(fn -> count_of(zone, 49_427) == 1 and count_of(zone, 49_073) + count_of(zone, 49_074) + count_of(zone, 49_075) + count_of(zone, 49_076) == 6 end, 10_000)
    advance(zone, @event, 1965)
    await_status(zone, @event, 1845, :active)
    assert eventually(fn -> count_of(zone, 48_991) == 1 and count_of(zone, 49_800) == 1 end, 10_000)
    advance(zone, @event, 1845, 4)
    await_status(zone, @event, 1846, :active)
    assert eventually(fn -> count_of(zone, 49_406) == 1 end, 10_000)
    kill_all(zone, [48_702, 48_705, 48_706, 48_713, 48_714, 48_738, 48_740, 48_742, 48_762])
    await_status(zone, @event, 1846, :succeeded)

    # Captain Rotfin's quarters, by entering them; Rotfin.
    await_status(zone, @event, 1999, :active)
    move(zone, player, wl(39_584))
    await_status(zone, @event, 1999, :succeeded)
    assert eventually(fn -> count_of(zone, 48_703) == 1 end, 10_000)
    kill_all(zone, [48_703])
    await_status(zone, @event, 1998, :succeeded)

    # The crew, the cortex (Irontide the optional miniboss), the escape hatch.
    await_status(zone, @event, 1847, :active)
    advance(zone, @event, 1847, 8)
    await_status(zone, @event, 1849, :active)
    assert eventually(fn -> count_of(zone, 48_996) == 1 and count_of(zone, 49_404) == 1 end, 10_000)
    kill_all(zone, [49_404])
    await_status(zone, @event, 1988, :succeeded)
    advance(zone, @event, 1849)
    await_status(zone, @event, 1850, :active)
    move(zone, player, wl(39_175))
    await_status(zone, @event, 1850, :succeeded)

    # The upside-down ship (phase 8): the engine valves, Riptide (9), the restabilizer (10), the wait.
    near?(await_teleport(), 39_178)
    assert eventually(fn -> count_of(zone, 48_992) == 5 and count_of(zone, 50_024) == 10 end, 10_000)
    advance(zone, @event, 1853, 5)
    await_status(zone, @event, 1852, :active)
    assert eventually(fn -> count_of(zone, 48_704) == 1 end, 10_000)
    kill_all(zone, [48_704])
    await_status(zone, @event, 1852, :succeeded)
    await_status(zone, @event, 2100, :active)
    assert eventually(fn -> count_of(zone, 50_041) == 1 end, 10_000)
    advance(zone, @event, 2100)
    await_status(zone, @event, 2118, :active)
    await_status(zone, @event, 2118, :succeeded, 40_000)

    # The ship is right side up (phase 11): the six crew at the Starlab end the mission.
    near?(await_teleport(), 39_512)
    assert eventually(fn -> count_of(zone, 49_474) == 1 and count_of(zone, 49_480) == 1 end, 10_000)

    # The optional objectives, then the last talk.
    advance(zone, @event, 1848, 6)
    advance(zone, @event, 2156)
    advance(zone, @event, 2112, 4)
    advance(zone, @event, 2108, 8)
    advance(zone, @event, 1968, 6)
    await_status(zone, @event, 2435, :active)
    move(zone, player, wl(43_358))
    assert eventually(fn -> match?(%{status: :success}, event(zone, @event)) end, 10_000)
    assert event(zone, @event).medals == %{7_701 => 3}
    assert_action(zone, {:match, :finish, :success})
    assert_packets_accepted()
  end
end
