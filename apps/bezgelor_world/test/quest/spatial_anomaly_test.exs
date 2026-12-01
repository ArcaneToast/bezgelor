defmodule BezgelorWorld.Quest.SpatialAnomalyTest do
  @moduledoc """
  Spatial Anomaly (5684, Crimson Isle): its only step, 8476 "Follow the Spatial Anomaly and Try to
  Catch It", completes at a marker beside Researcher Zum on a plateau 75 m above the ground, and
  nothing in the client data leads up there (production reports 26, 114, 126; bez-012g). A designed
  place at the foot of the plateau (the Tier 1 discovery spot, WorldLocation2 24644) completes it
  too, and an objective teleport then lifts the player to the plateau marker, 4 m from Zum.
  """
  use ExUnit.Case, async: true

  alias BezgelorData.Store
  alias BezgelorWorld.ObjectiveTeleports
  alias BezgelorWorld.Quest.{Info, ObjectiveRules}

  @world 870
  # Where reports 114 and 126 stood, 1.5 m from the discovery indicator 11254.
  @foot {-7715.4, -936.1, -602.4}
  # The ground below Zum's marker, 25 m from the foot: outside the spot's 15 m radius.
  @far_ground {-7660.0, -941.0, -460.0}
  @plateau {-7690.9, -863.6, -596.6}

  defp objective do
    {:ok, info} = Info.get(5684)
    Enum.find(info.objectives, &(&1.id == 8476))
  end

  test "the step has its own marker (the plateau) and the designed spot at the foot" do
    assert 18_214 in objective().locations
    assert 24_644 in objective().locations
  end

  test "standing at the foot of the plateau completes the step; the ground far from it does not" do
    assert ObjectiveRules.at_location?(objective(), @world, @foot)
    refute ObjectiveRules.at_location?(objective(), @world, @far_ground)
  end

  test "the plateau marker still completes it for a player who is up there" do
    assert ObjectiveRules.at_location?(objective(), @world, @plateau)
  end

  test "completing it lifts the player to the plateau, next to Researcher Zum" do
    entries = Map.get(ObjectiveTeleports.all().by_quest, 5684, [])

    assert [%{objective: 8476, to: to}] = entries
    assert to.world_id == @world
    {x, y, z} = to.position
    {:ok, zum} = Store.get_world_location(18_884)
    assert abs(x - zum.position0) < 6 and abs(z - zum.position2) < 6
    assert abs(y - zum.position1) < 3
  end
end
