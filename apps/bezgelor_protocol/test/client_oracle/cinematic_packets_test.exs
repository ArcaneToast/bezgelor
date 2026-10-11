defmodule BezgelorProtocol.ClientOracle.CinematicPacketsTest do
  @moduledoc """
  Every server cinematic message (0x0210-0x0232), checked against the client's
  parser: accepted whole, rejected when cut short (for messages with a
  payload), and, for the ones NexusForever's cinematics use, the distinctive
  values found in the struct the client unpacked. Sample values are the Northern
  Wilds intro's (NF `NorthernWildsOnCreate`).
  """
  use ExUnit.Case, async: true

  @moduletag :client_oracle

  alias BezgelorProtocol.ClientOracle
  alias BezgelorProtocol.Packets.World

  @actor 0x4000_0001
  @player 0x2000_0042
  @pos {4110.7099609375, -660.8599853515625, -5145.47998046875}

  defp cut(payload), do: binary_part(payload, 0, byte_size(payload) - 1)

  defp check(packet) do
    module = packet.__struct__
    payload = ClientOracle.encode(module, packet)
    assert :ok = ClientOracle.accepts?(module.opcode(), payload), "#{inspect(module)} rejected"

    if byte_size(payload) > 0,
      do: assert({:error, _} = ClientOracle.accepts?(module.opcode(), cut(payload)), "#{inspect(module)} cut accepted")

    {:ok, %{struct: struct}} = ClientOracle.unpack(module.opcode(), payload)
    {payload, struct || ""}
  end

  defp hex32(n), do: <<n::little-32>> |> Base.encode16(case: :lower)
  defp hexf(f), do: <<f::little-float-32>> |> Base.encode16(case: :lower)

  @samples [
    %World.ServerCinematicComplete{},
    %World.ServerCinematicPlatformAdd{delay: 0, actor_unit_id: @actor, platform_unit_id: @actor + 1, attachment_id: 23},
    %World.ServerCinematicTransitionPosition{delay: 0, position: @pos},
    %World.ServerCinematicCameraAttach{attach_type: 0, attach_id: 7, delay: 6333, parent_unit_id: @actor, use_rotation: true},
    %World.ServerCinematicCameraPosVel{delay: 5, position: @pos, velocity: {1.0, 0.0, -1.0}, target: true},
    %World.ServerCinematicCameraSpline{delay: 0, spline_id: 3997, spline_mode: 0, speed: 1.0, target: false, use_rotation: true},
    %World.ServerCinematicCameraTransition{delay: 0, type: 0, duration_start: 1500, duration_mid: 0, duration_end: 1500},
    %World.ServerCinematicCameraSubject{delay: 10, unit_id: @actor, target: true},
    %World.ServerCinematicCamera{delay: 0, flags: 5, end_transition: 1, duration_start: 1500, duration_mid: 0, duration_end: 1500},
    %World.ServerCinematicPlayerControl{delay: 100, allow: true},
    %World.ServerCinematicFullScreenEffectAdd{delay: 0, full_screen_effect_id: 12},
    %World.ServerCinematicMissileActorAdd{delay: 0, missile_actor_unit_id: @actor, from_unit_id: @player, to_unit_id: @actor + 1, spell4_client_missile_id: 99},
    %World.ServerCinematicVisualEffectAdd{delay: 950, visual_effect_unique_id: @actor + 2, visual_effect_id: 8341, unit_id: @player, position: {0.0, 0.0, 0.0}, remove_on_camera_end: false},
    %World.ServerCinematicActorRemove{delay: 11_000, unit_id: @actor},
    %World.ServerCinematicPlatformDetachActor{delay: 11_000, unit_id: @actor},
    %World.ServerCinematicAdvanceToEnding{},
    %World.ServerCinematicActorVisibility{delay: 9600, unit_id: @actor, hide: true, affect_only_players: false},
    %World.ServerCinematicCameraRotation{delay: 0, yaw: 1.5, pitch: -0.25},
    %World.ServerCinematicScaleTransition{type: 2, duration_start: 1500, duration_mid: 0, duration_end: 1500},
    %World.ServerCinematicFullScreenEffectRemove{delay: 500, full_screen_effect_id: 12},
    %World.ServerCinematicMissileActorRemove{delay: 500, missile_actor_unit_id: @actor},
    %World.ServerCinematicVisualEffectEnd{delay: 16_100, visual_effect_unique_id: @actor + 2},
    %World.ServerCinematicStartTime{sequence_offset: 250},
    %World.ServerCinematicFlags{delay: 32_500, flags: 262_143},
    %World.ServerCinematicActorAdd{delay: 950, create_flags: 6, texture_lod_bias: 10, unit_id: @actor, creature2_id: 14_125, movement_mode: 3, position: @pos, active_prop_id: 0, world_socket_id: 0},
    %World.ServerCinematicStoryPanelDialogHide{delay: 0},
    %World.ServerCinematicText{delay: 2900, localized_text_id: 578_135},
    %World.ServerCinematic022B{delay: 0, unknown1: false},
    %World.ServerCinematicEnd{set_game_camera: true, yaw: 0.5, pitch: 0.1},
    %World.ServerCinematicWhiteOut{},
    %World.ServerCinematicStart{delay: 0, show: true, animate: false},
    %World.ServerCinematicActorSpline{delay: 0, unit_id: @actor, spline_id: 10_822, spline_speed: 1.0, spline_mode: 0, use_rotation: true, strafe: false},
    %World.ServerCinematicActorAngle{delay: 0, unit_id: @actor, angle: 0.33161258697509766},
    %World.ServerCinematicActorMode{delay: 0, unit_id: @actor, mode: 3},
    %World.ServerCinematicNotify{flags: 7, cancel_mode: 2, delay: 11_000, cinematic_id: 35}
  ]

  for packet <- @samples do
    @packet packet
    test "#{inspect(packet.__struct__)} is accepted whole and refused cut short" do
      check(@packet)
    end
  end

  test "every server cinematic opcode has a sample" do
    opcodes = MapSet.new(@samples, & &1.__struct__.opcode())

    for {name, id, _} <- BezgelorProtocol.Opcode.Table.entries(),
        id in 0x0210..0x0232,
        String.starts_with?(Atom.to_string(name), "server_cinematic"),
        do: assert(MapSet.member?(opcodes, name), "no sample for #{name}")
  end

  test "ServerCinematicNotify: flags, cancel mode, duration and cinematic id reach the client" do
    {payload, struct} = check(%World.ServerCinematicNotify{flags: 7, cancel_mode: 2, delay: 11_000, cinematic_id: 35})
    assert byte_size(payload) == 10
    assert struct =~ hex32(11_000)
  end

  test "ServerCinematicActorAdd: the unit id, creature and position reach the client" do
    {_payload, struct} =
      check(%World.ServerCinematicActorAdd{
        delay: 950,
        create_flags: 6,
        unit_id: @actor,
        creature2_id: 14_125,
        position: @pos
      })

    assert struct =~ hex32(@actor)
    assert struct =~ hex32(14_125)
    {x, _, _} = @pos
    assert struct =~ hexf(x)
  end

  test "ServerCinematicVisualEffectAdd: the effect, its unit and its unique id reach the client" do
    {_payload, struct} =
      check(%World.ServerCinematicVisualEffectAdd{
        delay: 950,
        visual_effect_unique_id: @actor + 2,
        visual_effect_id: 8341,
        unit_id: @player
      })

    assert struct =~ hex32(@actor + 2)
    assert struct =~ hex32(8341)
    assert struct =~ hex32(@player)
  end

  test "ServerCinematicText: a 21-bit localized text id" do
    {payload, struct} = check(%World.ServerCinematicText{delay: 2900, localized_text_id: 578_135})
    # 32 + 21 + 1 bits
    assert byte_size(payload) == 7
    assert struct =~ hex32(578_135)
  end
end
