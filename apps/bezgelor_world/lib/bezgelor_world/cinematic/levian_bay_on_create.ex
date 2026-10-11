defmodule BezgelorWorld.Cinematic.LevianBayOnCreate do
  @moduledoc """
  The Levian Bay arrival (NF `LevianBayOnCreate`): three ship actors and a copy
  of the player, five subtitles, a camera attached to the first ship
  (attachments 7, 8 at 6.3 s, 9 at 23.6 s), a white-out at 32.5 s. Played by the
  Levian Bay map script to a player without "Lighting the Way" (6780).
  """
  use BezgelorWorld.Cinematic

  @impl true
  def build(viewer) do
    position = {-3784.26953125, -988.6632690429688, -6188.072265625}
    # Immediate | HasInteractionPrereq | Unknown08
    flags = 0x2 + 0x4 + 0x8

    c =
      new(id: 28, duration: 34_033, flags: 0x7, cancel: 2)
      |> start_transition(transition(0, 0x1, 2, 1000, 0, 1500))
      |> end_transition(transition(32_533, 0x0, 0))
      |> add_actor(actor(50_444, flags, 3.1415929794311523, position), [visual_effect(20_016), visual_effect(20_016)])
      |> add_actor(actor(50_441, flags, 3.1415929794311523, position), [visual_effect(20_016)])
      |> add_actor(actor(50_442, flags, 3.1415929794311523, position), [visual_effect(20_016)])
      |> add_actor(
        actor(0, 0x1 + 0x2 + 0x4, -1.134464144706726, {-3858.369384765625, -973.4382934570312, -6048.97216796875}),
        [visual_effect(21_598, 0, delay: 26_000)]
      )
      |> add_text(578_464, 4500, 6567)
      |> add_text(578_465, 6633, 10_200)
      |> add_text(578_466, 10_300, 11_400)
      |> add_text(578_467, 11_500, 13_600)
      |> add_text(578_468, 13_700, 18_000)

    ship = get_actor(c, 50_444)

    camera =
      ship
      |> actor_camera(7, 0, true, 0)
      |> camera_attach(ship, 6333, 8)
      |> camera_transition(6333, 0, 1500, 0, 1500)
      |> camera_attach(ship, 23_600, 9)
      |> camera_transition(23_600, 0, 1500, 0, 1500)

    c
    |> add_camera(camera)
    |> scale_transition(2, 1500, 0, 1500)
    |> add_keyframes([
      visual_effect(30_667, viewer.guid),
      visual_effect(21_853, viewer.guid),
      visual_effect(29_743, viewer.guid),
      visual_effect(27_968, viewer.guid),
      visual_effect(30_489, viewer.guid, delay: 4367),
      visual_effect(0, viewer.guid, remove_on_camera_end: true)
    ])
  end
end
