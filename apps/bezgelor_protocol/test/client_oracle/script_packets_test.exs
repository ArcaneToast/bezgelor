defmodule BezgelorProtocol.ClientOracle.ScriptPacketsTest do
  @moduledoc """
  The server messages the zone scripting layer sends that aren't covered by
  their own families, checked against the client's parser: door entities
  (ServerEntityCreate EntityType 4) and their open/closed StandState, NPC chat
  lines (NPCSay, NPCYell, NPCWhisper), interrupt armor (Stat 21), a creature's
  faction change and animated emote.
  """
  use ExUnit.Case, async: true

  @moduletag :client_oracle

  alias BezgelorProtocol.ClientOracle

  alias BezgelorProtocol.Packets.World.{
    Chat.ServerChat,
    ServerEmote,
    ServerEntityCreate,
    ServerEntityFaction,
    ServerEntityStandState,
    ServerEntityStatUpdateInteger
  }

  @door 0x1000_0451

  defp cut(payload), do: binary_part(payload, 0, byte_size(payload) - 1)

  defp check(packet) do
    module = packet.__struct__
    payload = ClientOracle.encode(module, packet)
    assert :ok = ClientOracle.accepts?(module.opcode(), payload)
    assert {:error, _} = ClientOracle.accepts?(module.opcode(), cut(payload))
    {:ok, %{struct: struct}} = ClientOracle.unpack(module.opcode(), payload)
    {payload, struct || ""}
  end

  defp hex32(n), do: <<n::little-32>> |> Base.encode16(case: :lower)

  # Stormtalon's Lair: "e312 - Stone wall - Blade-Wind Door" (Creature2 35180).
  defp door_state(open?) do
    %{
      entity: %BezgelorCore.Entity{
        guid: @door,
        type: :creature,
        name: "Stone wall",
        level: 1,
        position: {-70.0, -11.5, 123.6},
        rotation: {1.57, 0.0, 0.0},
        health: 101,
        max_health: 101,
        creature_id: 35_180,
        faction: 219
      },
      template: %{display_info: 0, max_health: 101, level: 1, faction: :neutral},
      ai: BezgelorCore.AI.new({-70.0, -11.5, 123.6}, wander_enabled: false),
      spawn_def: %{entity_type: 4, creature_id: 35_180, faction1: 219, faction2: 219},
      door_open: open?,
      world_id: 382
    }
  end

  test "a door entity: the door model (creature id), 101 health, StandState closed or open" do
    for {open?, stand} <- [{false, 3}, {true, 4}] do
      packet = ServerEntityCreate.from_creature(door_state(open?))
      assert packet.entity_type == 4
      assert {12, 2, stand} in packet.stats

      payload = ClientOracle.encode(ServerEntityCreate, packet)
      assert :ok = ClientOracle.accepts?(:server_entity_create, payload)
      assert {:error, _} = ClientOracle.accepts?(:server_entity_create, binary_part(payload, 0, byte_size(payload) - 4))
    end
  end

  test "a door opens and closes: ServerEntityStandState State1 / State0" do
    for stand <- [4, 3] do
      {_payload, struct} = check(%ServerEntityStandState{unit_id: @door, stand_state: stand})
      assert struct =~ hex32(@door)
    end
  end

  test "NPC chat: NPCSay, NPCYell and NPCWhisper lines from a creature" do
    for channel <- [20, 21, 22] do
      {_payload, struct} =
        check(%ServerChat{channel_type: channel, from_name: "Kraggar the Earth-Render", text: "The ground trembles!", unit_id: @door})

      assert struct != ""
    end
  end

  test "interrupt armor: Stat InterruptArmour (21)" do
    {_payload, struct} = check(%ServerEntityStatUpdateInteger{unit_id: @door, stat: 21, value: 3})
    assert struct =~ hex32(@door)
  end

  test "a creature's faction changes (ServerEntityFaction)" do
    check(%ServerEntityFaction{unit_id: @door, faction: 1264})
  end

  test "a creature's animated emote (ServerEmote)" do
    {_payload, struct} = check(%ServerEmote{emotes_id: 22, source_unit_id: @door})
    assert struct =~ hex32(@door)
  end
end
