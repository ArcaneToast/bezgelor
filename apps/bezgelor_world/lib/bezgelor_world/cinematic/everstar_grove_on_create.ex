defmodule BezgelorWorld.Cinematic.EverstarGroveOnCreate do
  @moduledoc """
  The Everstar Grove arrival (NF `EverstarGroveOnCreate`): the Aurin ship and a
  Raptaruk, the player riding the ship (attachment 23), four subtitles, two
  spline cameras (Spline2 10822 then 10823), a white-out at 14.3 s. Played by
  the Everstar Grove map script to a player without "Nature's Uprising" (6296).

  NF deviation: NF builds the second camera as `Camera(10823, 4133, 0, 1f)`,
  which puts 4133 in the spline *mode* and 0 in the delay; its transition is at
  4133 ms, so the intent is clearly a delay of 4133 with mode 0, which is what
  is sent here.
  """
  use BezgelorWorld.Cinematic

  @aurin_ship 48_242
  @raptaruk 35_851

  @impl true
  def build(viewer) do
    position = {-773.25146484375, -904.217041015625, -2269.524658203125}
    ship = actor(@aurin_ship, 0x6, 3.1415929794311523, position)

    new(id: 35, duration: 15_333, flags: 0x7, cancel: 2)
    |> start_transition(transition(0, 0x1, 2, 1000, 0, 1500))
    |> end_transition(transition(14_333, 0x0, 0, 1000, 0, 1000))
    |> add_actor(ship, [visual_effect(11_096)])
    |> add_actor(actor(@raptaruk, 0x6, 3.1415929794311523, position), [visual_effect(11_096)])
    |> set_player_actor(ship, position, 23)
    |> add_text(578_488, 4000, 6400)
    |> add_text(578_489, 6500, 10_900)
    |> add_text(578_490, 11_000, 12_600)
    |> add_text(578_491, 12_700, 15_400)
    |> add_camera(spline_camera(10_822, 0, 0, 1.0) |> camera_transition(0, 0, 1500, 0, 1500))
    |> add_camera(spline_camera(10_823, 0, 4133, 1.0) |> camera_transition(4133, 0, 1500, 0, 1500))
    |> add_keyframes([
      visual_effect(21_853, viewer.guid),
      visual_effect(24_610, viewer.guid),
      visual_effect(24_612, viewer.guid)
    ])
  end
end
