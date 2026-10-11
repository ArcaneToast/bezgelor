defmodule BezgelorWorld.Cinematic.NoviceTutorialOnEnter do
  @moduledoc """
  The new-player arkship awakening (NF `NoviceTutorialOnEnter`, world 3460 "New
  Player Experience"): cryopods, the Nexus, Dorian (Exile) or Artemis
  (Dominion) as a flickering hologram with voice-over and ten subtitles; 50 s,
  a camera on the camera actor (attachment 7, then 8 at 31 s), scene flags at 0
  and 32.5 s, screen effects. Played by the tutorial map script on every entry.

  The player's seat attachment is 24, or 69 for Mechari, Mordesh, Granok,
  Human and Draken (NF; NF marks Human and Draken as unverified).
  """
  use BezgelorWorld.Cinematic

  @camera 73_425
  @cryopods 73_426
  @nexus 73_428
  @props 73_430
  @virtual_display 73_431
  @player 73_429
  @dorian 73_427
  @dorian_holo 73_446
  @artemis 73_484
  @artemis_holo 73_584
  @vo_artemis 50_912
  @vo_dorian 50_913

  # Faction2 Dominion; NF Race: Human 1, Granok 3, Mechari 12, Draken 13, Mordesh 16
  @dominion 166
  @races_slot_69 [1, 3, 12, 13, 16]

  @impl true
  def build(viewer) do
    dominion? = Map.get(viewer, :faction) == @dominion
    position = {41.972198486328125, -852.9459838867188, -532.7310180664062}
    angle = 3.1415929794311523
    # Immediate | HasInteractionPrereq
    flags = 0x2 + 0x4

    universal = [@camera, @cryopods, @nexus, @props, @virtual_display, @player]

    c =
      universal
      |> Enum.reduce(new(duration: 50_000, flags: 0x7, cancel: 2), fn id, c ->
        add_actor(c, actor(id, flags, angle, position), [visual_effect(45_237)])
      end)
      |> start_transition(transition(0, 0x1, 2, 1500, 0, 1500))
      |> end_transition(transition(48_500, 0x0, 0))

    slot = if Map.get(viewer, :race) in @races_slot_69, do: 69, else: 24
    c = set_player_actor(c, get_actor(c, @player), position, slot)

    {head, holo_id} = if dominion?, do: {@artemis, @artemis_holo}, else: {@dorian, @dorian_holo}
    holo = actor(holo_id, flags, angle, position)

    c =
      c
      |> add_actor(actor(head, flags, angle, position), [visual_effect(45_237)])
      |> add_actor(holo, [visual_effect(45_237), visual_effect(24_490)])
      |> actor_visibility(holo, 9600, true)
      |> actor_visibility(holo, 9700, false)
      |> actor_visibility(holo, 9800, true)
      |> actor_visibility(holo, 9933, false)
      |> actor_visibility(holo, 10_500, true)

    texts = if dominion?, do: dominion_texts(), else: exile_texts()
    c = Enum.reduce(texts, c, fn {text, start, end_}, c -> add_text(c, text, start, end_) end)

    camera_actor = get_actor(c, @camera)

    camera =
      camera_actor
      |> actor_camera(7, 0, true, 0, 1500, 0, 1500)
      |> camera_attach(camera_actor, 31_000, 8, 0, true)
      |> camera_transition(31_000, 3, 1500, 0, 1500)

    c
    |> add_camera(camera)
    |> scale_transition(2, 1500, 0, 1500)
    |> add_keyframes([
      flags_keyframe(0, 259_504),
      flags_keyframe(32_500, 262_143),
      visual_effect(50_800, viewer.guid, duration: 16_100),
      visual_effect(50_694, viewer.guid, delay: 16_100, duration: 16_400),
      visual_effect(49_483, viewer.guid, delay: 32_500, duration: 4000),
      visual_effect(50_700, viewer.guid, delay: 36_500),
      visual_effect(21_853, viewer.guid),
      visual_effect(if(dominion?, do: @vo_artemis, else: @vo_dorian), viewer.guid)
    ])
  end

  defp dominion_texts,
    do: [
      {750_178, 1700, 5100},
      {750_179, 5133, 12_033},
      {750_180, 12_067, 16_400},
      {750_181, 16_433, 20_433},
      {750_182, 20_467, 23_733},
      {750_183, 23_767, 27_867},
      {750_184, 27_900, 34_400},
      {750_185, 34_433, 41_067},
      {750_186, 41_100, 43_800},
      {750_187, 43_833, 49_500}
    ]

  defp exile_texts,
    do: [
      {750_164, 1300, 5767},
      {750_165, 5800, 11_567},
      {750_166, 11_600, 16_467},
      {750_167, 16_500, 20_733},
      {750_168, 20_767, 23_633},
      {750_169, 23_667, 28_333},
      {750_170, 28_367, 34_333},
      {750_171, 34_367, 40_833},
      {750_173, 40_867, 44_567},
      {750_174, 44_600, 49_500}
    ]
end
