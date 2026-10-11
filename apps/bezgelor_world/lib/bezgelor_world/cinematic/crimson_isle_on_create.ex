defmodule BezgelorWorld.Cinematic.CrimsonIsleOnCreate do
  @moduledoc """
  The Crimson Isle arrival (NF `CrimsonIsleOnCreate`): Mondo's voice-over
  (visual effect 30484), four subtitles, a spline camera (Spline2 72364), a
  white-out at 17 s. NF has no actors for it yet ("Need parse of Crimson Isle
  cinematic"). Played by the Crimson Isle map script to a player without
  "Mind the Mines, Scrap the Scrab" (5593).
  """
  use BezgelorWorld.Cinematic

  @vo_mondo 30_484

  @impl true
  def build(viewer) do
    new(id: 35, duration: 18_500, flags: 0x7, cancel: 2)
    |> start_transition(transition(0, 0x1 + 0x4, 1, 1500, 0, 1500))
    |> end_transition(transition(17_000, 0x0, 0))
    |> add_text(578_443, 1000, 2500)
    |> add_text(578_444, 2600, 8000)
    |> add_text(578_445, 8100, 12_600)
    |> add_text(578_446, 12_700, 16_500)
    |> add_camera(spline_camera(72_364, 0, 0, 1.0) |> camera_transition(0, 0, 1500, 0, 1500))
    |> scale_transition(2, 1500, 0, 1500)
    |> add_keyframes([visual_effect(@vo_mondo, viewer.guid, delay: 950)])
  end
end
