# The cinematic family (0x0210-0x0232) and ClientCinematicState (0x0720).
#
# Layouts are the client's (decompiled pack/unpack functions, as collected in
# docs/community/protocol/messages.json, family "Cinematics"); NexusForever's
# models (Network.World/Message/Model/Cinematic) agree on every field. Fields
# are bit-packed with no alignment between them, like every NF message. Every
# server message here is checked against the client's parser in
# test/client_oracle/cinematic_packets_test.exs.
#
# An earlier set of cinematic packet modules (ServerCinematicActor,
# ServerCinematicVisualEffect, ServerCinematicTransition, ...) used invented
# layouts: actor and visual effect positions carried a rotation quaternion the
# client doesn't read, and ServerCinematicText a 32-bit text id where the client
# reads 21 bits plus one. They were removed with the F3 scripting layer.

defmodule BezgelorProtocol.Packets.World.Cinematic do
  @moduledoc """
  Defines the cinematic messages from a field list (`defmessage/3`): each field
  is `{name, kind, default}` with kind `:u32`, `:u16`, `:u64`, `:f32`, `:bool`
  or `{:bits, n}`, written in order with `PacketWriter.write_bits/3` (no
  alignment). Positions are three `:f32` fields (`x`, `y`, `z`) taken from a
  `position: {x, y, z}` key, as NF's `Position` model writes them.
  """

  alias BezgelorProtocol.PacketWriter

  @doc false
  defmacro defmessage(module, opcode, fields) do
    quote bind_quoted: [module: module, opcode: opcode, fields: fields] do
      keys = Enum.map(fields, fn {name, _kind, default} -> {name, default} end)

      defmodule module do
        @moduledoc "#{inspect(module)} (`#{opcode}`): #{Enum.map_join(fields, ", ", fn {n, k, _} -> "#{n} #{BezgelorProtocol.Packets.World.Cinematic.describe(k)}" end)}."
        @behaviour BezgelorProtocol.Packet.Writable

        @fields fields
        @opcode opcode
        defstruct keys

        @impl true
        def opcode, do: @opcode

        @impl true
        def write(%__MODULE__{} = packet, writer),
          do: {:ok, BezgelorProtocol.Packets.World.Cinematic.write_fields(writer, packet, @fields)}
      end
    end
  end

  @doc false
  def describe(:u32), do: "uint32"
  def describe(:u16), do: "uint16"
  def describe(:u64), do: "uint64"
  def describe(:f32), do: "float"
  def describe(:bool), do: "1 bit"
  def describe(:position), do: "position (3 floats)"
  def describe({:bits, n}), do: "#{n} bits"

  @doc false
  def write_fields(writer, packet, fields) do
    Enum.reduce(fields, writer, fn {name, kind, _default}, w -> field(w, kind, Map.fetch!(packet, name)) end)
  end

  defp field(w, :u32, v), do: PacketWriter.write_bits(w, trunc(v), 32)
  defp field(w, :u16, v), do: PacketWriter.write_bits(w, trunc(v), 16)
  defp field(w, :u64, v), do: PacketWriter.write_bits(w, trunc(v), 64)
  defp field(w, :f32, v), do: PacketWriter.write_float32_bits(w, v / 1)
  defp field(w, :bool, v), do: PacketWriter.write_bits(w, if(v, do: 1, else: 0), 1)
  defp field(w, {:bits, n}, v), do: PacketWriter.write_bits(w, trunc(v), n)

  defp field(w, :position, {x, y, z}),
    do: w |> field(:f32, x) |> field(:f32, y) |> field(:f32, z)
end

defmodule BezgelorProtocol.Packets.World.CinematicMessages do
  @moduledoc """
  The server cinematic messages, one module each (see the file header). The
  ones NexusForever's cinematics use:

    * ServerCinematicNotify - start (flags, cancel mode, duration, CinematicId)
      and, with only the duration, the end of a cinematic
    * ServerCinematicCamera - a transition (CameraAddFlags; NF's `Transition`)
    * ServerCinematicActorAdd / ActorAngle / ActorVisibility - cinematic-only units
    * ServerCinematicVisualEffectAdd / VisualEffectEnd - visual effects on a unit
    * ServerCinematicPlatformAdd - the player's actor rides another actor
    * ServerCinematicStart, ServerCinematic022B, ServerCinematicTransitionPosition
    * ServerCinematicText - subtitles (Delay, LocalizedTextId 21 bits)
    * ServerCinematicCameraSpline / CameraAttach / CameraTransition - cameras
    * ServerCinematicScaleTransition - NF's ServerCinematicTransitionDurationSet
    * ServerCinematicFlags - NF's FlagsKeyframe
    * ServerCinematicComplete
  """
end

defmodule BezgelorProtocol.Packets.World.CinematicMessages.Definitions do
  @moduledoc false
  require BezgelorProtocol.Packets.World.Cinematic
  import BezgelorProtocol.Packets.World.Cinematic, only: [defmessage: 3]

  alias BezgelorProtocol.Packets.World

  defmessage(World.ServerCinematicComplete, :server_cinematic_complete, [])

  defmessage(World.ServerCinematicPlatformAdd, :server_cinematic_platform_add, [
    {:delay, :u32, 0},
    {:actor_unit_id, :u32, 0},
    {:platform_unit_id, :u32, 0},
    {:attachment_id, :u32, 0}
  ])

  defmessage(World.ServerCinematicTransitionPosition, :server_cinematic_transition_position, [
    {:delay, :u32, 0},
    {:position, :position, {0.0, 0.0, 0.0}}
  ])

  defmessage(World.ServerCinematicCameraAttach, :server_cinematic_camera_attach, [
    {:attach_type, :u32, 0},
    {:attach_id, :u32, 0},
    {:delay, :u32, 0},
    {:parent_unit_id, :u32, 0},
    {:use_rotation, :bool, true}
  ])

  defmessage(World.ServerCinematicCameraPosVel, :server_cinematic_camera_pos_vel, [
    {:delay, :u32, 0},
    {:position, :position, {0.0, 0.0, 0.0}},
    {:velocity, :position, {0.0, 0.0, 0.0}},
    {:target, :bool, false}
  ])

  defmessage(World.ServerCinematicCameraSpline, :server_cinematic_camera_spline, [
    {:delay, :u32, 0},
    {:spline_id, :u32, 0},
    {:spline_mode, :u32, 0},
    {:speed, :f32, 1.0},
    {:target, :bool, false},
    {:use_rotation, :bool, true}
  ])

  defmessage(World.ServerCinematicCameraTransition, :server_cinematic_camera_transition, [
    {:delay, :u32, 0},
    {:type, :u32, 0},
    {:duration_start, :u16, 1500},
    {:duration_mid, :u16, 0},
    {:duration_end, :u16, 1500}
  ])

  defmessage(World.ServerCinematicCameraSubject, :server_cinematic_camera_subject, [
    {:delay, :u32, 0},
    {:unit_id, :u32, 0},
    {:target, :bool, false}
  ])

  defmessage(World.ServerCinematicCamera, :server_cinematic_camera, [
    {:delay, :u32, 0},
    {:flags, :u32, 0},
    {:end_transition, :u32, 0},
    {:duration_start, :u16, 0},
    {:duration_mid, :u16, 0},
    {:duration_end, :u16, 0}
  ])

  defmessage(World.ServerCinematicPlayerControl, :server_cinematic_player_control, [
    {:delay, :u32, 0},
    {:allow, :bool, false}
  ])

  defmessage(World.ServerCinematicFullScreenEffectAdd, :server_cinematic_full_screen_effect_add, [
    {:delay, :u32, 0},
    {:full_screen_effect_id, :u32, 0}
  ])

  defmessage(World.ServerCinematicMissileActorAdd, :server_cinematic_missile_actor_add, [
    {:delay, :u32, 0},
    {:missile_actor_unit_id, :u32, 0},
    {:from_unit_id, :u32, 0},
    {:to_unit_id, :u32, 0},
    {:spell4_client_missile_id, :u32, 0}
  ])

  defmessage(World.ServerCinematicVisualEffectAdd, :server_cinematic_visual_effect_add, [
    {:delay, :u32, 0},
    {:visual_effect_unique_id, :u32, 0},
    {:visual_effect_id, {:bits, 17}, 0},
    {:unit_id, :u32, 0},
    {:position, :position, {0.0, 0.0, 0.0}},
    {:remove_on_camera_end, :bool, false}
  ])

  defmessage(World.ServerCinematicActorRemove, :server_cinematic_actor_remove, [
    {:delay, :u32, 0},
    {:unit_id, :u32, 0}
  ])

  defmessage(World.ServerCinematicPlatformDetachActor, :server_cinematic_platform_detach_actor, [
    {:delay, :u32, 0},
    {:unit_id, :u32, 0}
  ])

  defmessage(World.ServerCinematicAdvanceToEnding, :server_cinematic_advance_to_ending, [
    {:unused, {:bits, 8}, 0}
  ])

  defmessage(World.ServerCinematicActorVisibility, :server_cinematic_actor_visibility, [
    {:delay, :u32, 0},
    {:unit_id, :u32, 0},
    {:hide, :bool, false},
    {:affect_only_players, :bool, false}
  ])

  defmessage(World.ServerCinematicCameraRotation, :server_cinematic_camera_rotation, [
    {:delay, :u32, 0},
    {:yaw, :f32, 0.0},
    {:pitch, :f32, 0.0}
  ])

  defmessage(World.ServerCinematicScaleTransition, :server_cinematic_scale_transition, [
    {:type, :u32, 2},
    {:duration_start, :u16, 1500},
    {:duration_mid, :u16, 0},
    {:duration_end, :u16, 1500}
  ])

  defmessage(World.ServerCinematicFullScreenEffectRemove, :server_cinematic_full_screen_effect_remove, [
    {:delay, :u32, 0},
    {:full_screen_effect_id, :u32, 0}
  ])

  defmessage(World.ServerCinematicMissileActorRemove, :server_cinematic_missile_actor_remove, [
    {:delay, :u32, 0},
    {:missile_actor_unit_id, :u32, 0}
  ])

  defmessage(World.ServerCinematicVisualEffectEnd, :server_cinematic_visual_effect_end, [
    {:delay, :u32, 0},
    {:visual_effect_unique_id, :u32, 0}
  ])

  defmessage(World.ServerCinematicStartTime, :server_cinematic_start_time, [
    {:sequence_offset, :u32, 0}
  ])

  defmessage(World.ServerCinematicFlags, :server_cinematic_flags, [
    {:delay, :u32, 0},
    {:flags, :u32, 0}
  ])

  defmessage(World.ServerCinematicActorAdd, :server_cinematic_actor_add, [
    {:delay, :u32, 0},
    {:create_flags, :u16, 0},
    {:texture_lod_bias, :u16, 10},
    {:unit_id, :u32, 0},
    {:creature2_id, :u32, 0},
    {:movement_mode, :u32, 3},
    {:position, :position, {0.0, 0.0, 0.0}},
    {:active_prop_id, :u64, 0},
    {:world_socket_id, :u32, 0}
  ])

  defmessage(World.ServerCinematicStoryPanelDialogHide, :server_cinematic_story_panel_dialog_hide, [
    {:delay, :u32, 0}
  ])

  defmessage(World.ServerCinematicText, :server_cinematic_text, [
    {:delay, :u32, 0},
    {:localized_text_id, {:bits, 21}, 0},
    {:unused, :bool, false}
  ])

  defmessage(World.ServerCinematic022B, :server_cinematic022b, [
    {:delay, :u32, 0},
    {:unknown1, :bool, false}
  ])

  defmessage(World.ServerCinematicEnd, :server_cinematic_end, [
    {:set_game_camera, :bool, false},
    {:yaw, :f32, 0.0},
    {:pitch, :f32, 0.0}
  ])

  defmessage(World.ServerCinematicWhiteOut, :server_cinematic_white_out, [])

  defmessage(World.ServerCinematicStart, :server_cinematic_start, [
    {:delay, :u32, 0},
    {:show, :bool, false},
    {:animate, :bool, false}
  ])

  defmessage(World.ServerCinematicActorSpline, :server_cinematic_actor_spline, [
    {:delay, :u32, 0},
    {:unit_id, :u32, 0},
    {:spline_id, :u32, 0},
    {:spline_speed, :f32, 1.0},
    {:spline_mode, :u32, 0},
    {:use_rotation, :bool, true},
    {:strafe, :bool, false}
  ])

  defmessage(World.ServerCinematicActorAngle, :server_cinematic_actor_angle, [
    {:delay, :u32, 0},
    {:unit_id, :u32, 0},
    {:angle, :f32, 0.0}
  ])

  defmessage(World.ServerCinematicActorMode, :server_cinematic_actor_mode, [
    {:delay, :u32, 0},
    {:unit_id, :u32, 0},
    {:mode, :u32, 0}
  ])

  defmessage(World.ServerCinematicNotify, :server_cinematic_notify, [
    {:flags, :u16, 0},
    {:cancel_mode, :u16, 0},
    {:delay, :u32, 0},
    {:cinematic_id, {:bits, 14}, 0}
  ])
end

defmodule BezgelorProtocol.Packets.World.ClientCinematicState do
  @moduledoc """
  ClientCinematicState (0x0720): the client's cinematic playback moved to a new
  state (NF `CinematicState`: 0 Initialising, 1 Finishing, 2 Playing, 3 Ended,
  4 Cancelling), sent for cinematics started with the NotifyServer flag.
  Client pack layout: `state` 8 bits, `notify_of_cancelled_camera_action` 1 bit.
  """
  @behaviour BezgelorProtocol.Packet.Readable

  alias BezgelorProtocol.PacketReader

  defstruct state: 0, notify_of_cancelled_camera_action: false

  @impl true
  def opcode, do: :client_cinematic_state

  @impl true
  def read(reader) do
    with {:ok, state, reader} <- PacketReader.read_bits(reader, 8),
         {:ok, notify, reader} <- PacketReader.read_bits(reader, 1) do
      {:ok, %__MODULE__{state: state, notify_of_cancelled_camera_action: notify == 1}, reader}
    end
  end
end
