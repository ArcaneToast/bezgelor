defmodule BezgelorWorld.Cinematic.NorthernWildsOnCreate do
  @moduledoc """
  The Northern Wilds arrival (NF `NorthernWildsOnCreate`): the Exile drop pod
  lands, 11 s, two subtitles, a spline camera (Spline2 3997). Played by the
  Northern Wilds map script to a player without "Reporting for Duty" (3480).
  Values are NF's, from a retail capture.
  """
  use BezgelorWorld.Cinematic

  @granok_drop_pod 13_649

  @impl true
  def build(viewer) do
    position = {4110.7099609375, -660.8599853515625, -5145.47998046875}

    c =
      new(id: 35, duration: 11_000, flags: 0x7, cancel: 2)
      |> start_transition(transition(0, 0x1 + 0x4, 1, 1500, 0, 1500))
      |> add_actor(actor(13_562, 0, 0.33161258697509766, position), [
        visual_effect(7913),
        visual_effect(5705, 0, delay: 950)
      ])
      |> add_actor(
        actor(14_125, 0, 0.33161258697509766, {4110.7099609375, -658.8698120117188, -5145.47998046875}, delay: 950),
        []
      )
      |> add_text(578_135, 2900, 5700)
      |> add_text(578_136, 5800, 11_000)
      |> add_camera(spline_camera(3997, 0, 0, 1.0) |> camera_transition(0, 0, 1500, 0, 1500))
      |> scale_transition(2, 1500, 0, 1500)

    pod =
      case visible(viewer, @granok_drop_pod) do
        nil -> []
        drop_pod -> [visual_effect(7913, drop_pod)]
      end

    add_keyframes(
      c,
      pod ++
        [
          visual_effect(8345, viewer.guid),
          visual_effect(8341, viewer.guid, delay: 950),
          visual_effect(8344, viewer.guid, delay: 3000),
          visual_effect(8340, viewer.guid, delay: 5800),
          visual_effect(8342, viewer.guid, delay: 7000)
        ]
    )
  end

  defp visible(%{visible_creature: fun}, creature_id) when is_function(fun, 1), do: fun.(creature_id)
  defp visible(_viewer, _creature_id), do: nil
end
