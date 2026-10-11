defmodule BezgelorWorld.Cinematic.NoviceTutorialCombatProjector do
  @moduledoc """
  The New Player Experience's combat simulation intro (NF
  `NoviceTutorialCombatProjector`, a retail capture NF never plays): 10 s
  over the Warfare Woods battlefield of world 3460, a Dominion Legionnaire
  and Exile elites fighting, battle beasts, sim-mines and turrets, two
  subtitles, and a white-out at 8.5 s. The player stands at the simulation's
  start (WorldLocation2 51615, -50.5 -861.4 307.8), where the camera actor is.

  NF has it for the Exile side only (the actors are "EXILE_*"); the NPE plays
  it when an Exile finishes "Navigating Nexus" at the Combat Projector
  (`BezgelorWorld.Npe`). No Dominion counterpart was captured.
  """
  use BezgelorWorld.Cinematic

  @camera 73_556
  @player 73_557
  @scanlines 74_973
  @house_projector 74_872
  @legionnaire 74_891
  @elite 74_890
  @battle_beast 74_831
  @mine 74_832
  @mine1 74_833
  @mine2 74_834
  @turret 74_835

  # Immediate | HasInteractionPrereq
  @flags 0x2 + 0x4
  @start {-50.53350067138672, -861.4010009765625, 307.8080139160156}

  @battle_beasts [
    {0.2617994248867035, {-143.91900634765625, -878.0020141601562, 298.3970031738281}},
    {5.7072272300720215, {-158.04800415039062, -878.0889892578125, 310.0090026855469}},
    {1.2566372156143188, {-169.03700256347656, -875.8829956054688, 321.718994140625}},
    {3.263766050338745, {-135.74000549316406, -876.4180297851562, 313.6470031738281}},
    {1.0646508932113647, {-162.6269989013672, -875.2310180664062, 333.4490051269531}},
    {1.29154372215271, {-106.08899688720703, -874.8889770507812, 337.2950134277344}},
    {5.724680423736572, {-130.56100463867188, -875.2139892578125, 341.260009765625}},
    {3.5953786373138428, {-146.36500549316406, -873.5659790039062, 351.25201416015625}},
    {4.031711101531982, {-118.93599700927734, -872.9459838867188, 370.3340148925781}},
    {4.031711101531982, {-118.93599700927734, -872.9459838867188, 370.3340148925781}}
  ]

  @impl true
  def build(viewer) do
    angle = 3.1415929794311523

    c =
      new(duration: 10_000, flags: 0x7, cancel: 2)
      |> start_transition(transition(0, 0x1, 2, 1500, 0, 1500))
      |> end_transition(transition(8500, 0x0, 0, 1500, 0, 1500))
      |> add_actor(actor(@camera, @flags, angle, @start), [visual_effect(45_237)])
      |> add_actor(actor(@player, @flags, angle, @start), [visual_effect(45_237)])
      |> add_actor(actor(@scanlines, @flags, angle, @start), [visual_effect(45_237)])
      |> add_actor(
        actor(@house_projector, @flags, 0.00001, {-176.33399963378906, -847.9630126953125, 625.9929809570312}),
        [visual_effect(1362)]
      )
      |> add_actor(
        actor(@legionnaire, @flags, -1.2217305898666382, {-116.96399688720703, -860.35498046875, 544.64501953125}),
        [visual_effect(50_722), visual_effect(50_723)]
      )
      |> add_actor(
        actor(@legionnaire, @flags, 0.7155850529670715, {-116.96399688720703, -860.35498046875, 544.64501953125}),
        [visual_effect(2224), visual_effect(2310), visual_effect(2309)]
      )
      |> add_actor(
        actor(@elite, @flags, 1.9024090766906738, {-112.6760025024414, -860.2139892578125, 543.1400146484375}),
        [visual_effect(50_720, 0, delay: 2500)]
      )
      |> add_actor(
        actor(@elite, @flags, -2.4085545539855957, {-133.89700317382812, -859.5999755859375, 585.364990234375}),
        [visual_effect(50_720, 0, delay: 3100)]
      )

    c =
      Enum.reduce(@battle_beasts, c, fn {yaw, position}, c ->
        add_actor(c, actor(@battle_beast, @flags, yaw, position, delay: 6000))
      end)

    c =
      c
      |> add_actor(actor(@mine, @flags, 0.0, {-70.44529724121094, -868.8389892578125, 383.5530090332031}))
      |> add_actor(actor(@mine1, @flags, 0.0, {-87.8593978881836, -868.8389892578125, 414.0379943847656}))
      |> add_actor(actor(@mine2, @flags, 0.0, {-119.41000366210938, -868.8389892578125, 424.9620056152344}))
      |> add_actor(actor(@turret, @flags, 0.523598849773407, {-112.69000244140625, -864.7138671875, 470.8169860839844}))
      |> add_actor(actor(@turret, @flags, -0.05235988274216652, {-105.66100311279297, -865.0139770507812, 502.4620056152344}))

    c = set_player_actor(c, get_actor(c, @player), @start, 71)

    camera_actor = get_actor(c, @camera)

    c
    |> add_text(749_303, 1500, 6400)
    |> add_text(749_304, 6500, 14_900)
    |> add_camera(actor_camera(camera_actor, 7, 0, true, 0, 1500, 0, 1500))
    |> scale_transition(2, 1500, 0, 1500)
    |> add_keyframes([
      visual_effect(21_853, viewer.guid),
      visual_effect(50_915, viewer.guid),
      visual_effect(50_760, viewer.guid, duration: 3000),
      visual_effect(50_761, viewer.guid, delay: 3000)
    ])
  end
end
