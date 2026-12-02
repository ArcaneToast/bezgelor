defmodule BezgelorWorld.Test.ClientGround do
  @moduledoc """
  Where the client draws a unit the server creates: the ServerEntityCreate bytes the zone would send,
  read back, and the client's own ground correction applied to them.

  The client lowers a server-controlled unit only while its state has bit 0x100, which it derives
  from StateDefault in Walk mode (NexusForever's commands for a fresh entity, which the server sends
  unless a spawn keeps its height). It probes the terrain under the unit and draws the unit at most
  2 m lower, or raises it out of the terrain; with an explicit SetState and no 0x100 it only raises
  it (movement tick 0x1405b5070, docs/research/2026-10-09-client-error-logs.md). The terrain is the
  ground alone: a unit on a dock or a floor high above it is drawn 2 m into that floor.
  """

  import Bitwise

  alias BezgelorProtocol.{PacketReader, PacketWriter}
  alias BezgelorProtocol.Packets.World.ServerEntityCreate

  # ServerEntityCreate initial command ids
  @set_state 24
  @set_state_default 26
  # The client lowers a unit with the ground bit by at most this much.
  @max_drop 2.0
  # SetState's ground bit (NexusForever StateFlags.Unknown100)
  @ground_bit 0x100

  @doc "The ServerEntityCreate payload the zone sends for `creature_state`."
  @spec payload(map()) :: binary()
  def payload(creature_state) do
    packet = %{ServerEntityCreate.from_creature(creature_state) | time: 0}
    {:ok, writer} = ServerEntityCreate.write(packet, PacketWriter.new())
    PacketWriter.to_binary(writer)
  end

  @doc """
  The initial commands of a ServerEntityCreate payload, read back from the bytes:
  `{[{command_id, values}], position}`, position from SetPosition. `:unknown` for an entity model
  this reader does not know.
  """
  @spec commands(binary()) ::
          {[{non_neg_integer(), [non_neg_integer()]}], {float(), float(), float()}} | :unknown
  def commands(payload) do
    r = PacketReader.new(payload)
    {r, [type, _guid]} = bits(r, [32, 6])

    case model_widths(type) do
      nil ->
        :unknown

      widths ->
        {r, _} = bits(r, widths ++ [8])
        {:ok, stat_count, r} = PacketReader.read_bits(r, 5)

        r =
          Enum.reduce(1..stat_count//1, r, fn _, r ->
            {:ok, _stat, r} = PacketReader.read_bits(r, 5)
            {:ok, stat_type, r} = PacketReader.read_bits(r, 2)
            {r, _} = bits(r, if(stat_type == 2, do: [32, 32], else: [32]))
            r
          end)

        {r, _} = bits(r, [32])
        {:ok, count, r} = PacketReader.read_bits(r, 5)

        {_, commands, position} =
          Enum.reduce(1..count//1, {r, [], nil}, fn _, {r, commands, position} ->
            {:ok, id, r} = PacketReader.read_bits(r, 5)
            {r, values} = bits(r, command_widths(id))
            values = Enum.reverse(values)

            position =
              case {id, values} do
                {2, [x, y, z, _blend]} -> {f32(x), f32(y), f32(z)}
                _ -> position
              end

            {r, [{id, values} | commands], position}
          end)

        {Enum.reverse(commands), position}
    end
  end

  @doc """
  Whether the client keeps the unit on the ground (state bit 0x100): StateDefault (Walk mode), or a
  SetState with the bit.
  """
  @spec ground_bit?([{non_neg_integer(), [non_neg_integer()]}]) :: boolean()
  def ground_bit?(commands) do
    Enum.any?(commands, fn
      {@set_state_default, _} -> true
      {@set_state, [state]} -> (state &&& @ground_bit) != 0
      _ -> false
    end)
  end

  @doc """
  Where the client draws the unit of `creature_state` in world `world_id`: the position its
  ServerEntityCreate gives, corrected as the client does against the terrain
  (`BezgelorData.Terrain`). Without terrain under it, or for an entity model the reader does not
  know, the server's position.
  """
  @spec drawn_position(non_neg_integer(), map()) :: {float(), float(), float()}
  def drawn_position(world_id, creature_state) do
    case commands(payload(creature_state)) do
      {commands, {x, y, z}} ->
        case BezgelorData.Terrain.height_at(world_id, x, z) do
          ground when is_number(ground) ->
            offset = ground - y
            offset = if ground_bit?(commands), do: max(offset, -@max_drop), else: max(offset, 0.0)
            {x, y + offset, z}

          _ ->
            {x, y, z}
        end

      _ ->
        creature_state.entity.position
    end
  end

  # The entity model's fields after the type, by entity type (ServerEntityCreate.write_entity_model).
  defp model_widths(type) do
    cond do
      type in ServerEntityCreate.unit_model_types() ->
        [18, 8]

      type == ServerEntityCreate.platform_type() ->
        [18, 8]

      type == ServerEntityCreate.instance_portal_type() ->
        [18, 32]

      type in [
        ServerEntityCreate.mailbox_type(),
        ServerEntityCreate.door_type(),
        ServerEntityCreate.bind_point_type(),
        ServerEntityCreate.harvest_unit_type()
      ] ->
        [18]

      true ->
        nil
    end
  end

  defp command_widths(id) do
    case id do
      1 -> [32]
      2 -> [32, 32, 32, 1]
      8 -> [16, 16, 16, 1]
      10 -> [1]
      11 -> [16, 16, 16, 1]
      13 -> [1]
      14 -> [32, 32, 32, 1]
      22 -> [16, 1]
      24 -> [32]
      26 -> [1]
      27 -> [32]
      29 -> [1]
    end
  end

  defp bits(r, widths) do
    Enum.reduce(widths, {r, []}, fn w, {r, acc} ->
      {:ok, v, r} = PacketReader.read_bits(r, w)
      {r, [v | acc]}
    end)
  end

  defp f32(bits) do
    <<f::float-32>> = <<bits::32>>
    f
  end
end
