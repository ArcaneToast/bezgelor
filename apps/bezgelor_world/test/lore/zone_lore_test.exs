defmodule BezgelorWorld.Lore.ZoneLoreTest do
  @moduledoc """
  Lore driven through a real zone instance and a real tracker: using a
  datacube object unlocks it (and every packet the player is sent is checked
  against the client's parser), it counts towards zone completion and
  achievements, walking reveals the zone map, and a use from too far away, of
  a creature that isn't there, or by a plain activation of a journal changes
  what it should.
  """
  use ExUnit.Case, async: false

  alias BezgelorCore.{Entity, EntityId}
  alias BezgelorProtocol.{ClientOracle, PacketReader}
  alias BezgelorWorld.CreatureManager
  alias BezgelorWorld.Lore.{Datacubes, ZoneCompletion}
  alias BezgelorWorld.Progress
  alias BezgelorWorld.Progress.{Achievements, MemoryStore}
  alias BezgelorWorld.Zone.{Instance, InstanceSupervisor}

  @character_id 4545
  @position {4125.596, -686.9635, -5246.481}
  # Deployment Orders: a journal 40 units from where the player stands (volume 39)
  @orders_position {4064.9, -676.5085, -5239.008}

  setup do
    world_id = 960_000 + System.unique_integer([:positive])
    {:ok, _} = InstanceSupervisor.start_instance(world_id, 1, %{id: world_id, name: "Test"})
    MemoryStore.reset(@character_id)

    on_exit(fn ->
      Progress.stop(@character_id)
      InstanceSupervisor.stop_instance(world_id, 1)
      MemoryStore.reset(@character_id)
    end)

    {:ok, zone: {world_id, 1}, world_id: world_id}
  end

  # A datacube / journal object of `creature_id` at `position` with a checklist index.
  defp spawn_object(world_id, creature_id, position, idx \\ 0) do
    {:ok, guid} = CreatureManager.spawn_creature(1, position, world_id)

    :ok =
      Instance.update_creature({world_id, 1}, guid, fn c ->
        c
        |> Map.put(:entity, %{c.entity | creature_id: creature_id, position: position})
        |> Map.put(:spawn_def, %{entity_type: 10, quest_checklist_idx: idx, faction1: 0, faction2: 0})
      end)

    guid
  end

  defp fake_connection do
    test = self()

    spawn_link(fn ->
      loop = fn loop ->
        receive do
          {:"$gen_cast", {:send_packet, opcode, data}} -> send(test, {:sent, opcode, data})
        end

        loop.(loop)
      end

      loop.(loop)
    end)
  end

  defp join(zone, world_id, conn, level \\ 3) do
    player = %Entity{
      guid: EntityId.player(@character_id),
      type: :player,
      name: "Reader",
      level: level,
      position: @position,
      rotation: {0.0, 0.0, 0.0},
      health: 600,
      max_health: 600
    }

    character = %{
      id: @character_id,
      name: "Reader",
      class: 1,
      race: 1,
      level: level,
      total_xp: 0,
      faction_id: 167,
      active_path: 0,
      world_id: world_id,
      world_zone_id: 35,
      title: 0
    }

    :ok = Instance.enter(zone, player, character, conn)
    {:ok, _} = Progress.start_tracker(conn, character)
    Progress.attach_zone(@character_id, zone, player.guid)
    player.guid
  end

  defp receive_packet(opcode, timeout \\ 1_000) do
    assert_receive {:sent, ^opcode, data}, timeout
    if ClientOracle.available?(), do: assert(:ok = ClientOracle.accepts?(opcode, data))
    data
  end

  defp lore do
    {:ok, state} = Progress.state(@character_id)
    state.lore
  end

  test "using a datacube unlocks it, tells the client and counts for the zone", %{zone: zone, world_id: world_id} do
    conn = fake_connection()
    me = join(zone, world_id, conn)
    # Primal Disruptor (datacube 5), no activate spell: ClientActivateUnit
    datacube = spawn_object(world_id, 11_098, @position)

    :ok = Instance.activate_unit(zone, me, datacube, :plain)

    data = receive_packet(:server_datacube_update)
    assert {:ok, 5, reader} = PacketReader.read_bits(PacketReader.new(data), 14)
    assert {:ok, 0x7FFF_FFFF, _} = PacketReader.read_bits(reader, 32)

    assert lore().datacubes == %{{:datacube, 5} => 0x7FFF_FFFF}

    # zone completion: 1 of the Northern Wilds' 5 datacubes
    completion = ZoneCompletion.all(lore(), 1) |> Enum.find(&(&1.map_zone_id == 1))
    assert completion.done.datacubes == 1
    assert completion.goals.datacubes == 5
    assert completion.percent > 0
  end

  test "using it again changes nothing", %{zone: zone, world_id: world_id} do
    conn = fake_connection()
    me = join(zone, world_id, conn)
    datacube = spawn_object(world_id, 11_098, @position)

    :ok = Instance.activate_unit(zone, me, datacube, :plain)
    receive_packet(:server_datacube_update)

    :ok = Instance.activate_unit(zone, me, datacube, :plain)
    refute_receive {:sent, :server_datacube_update, _}, 300
  end

  test "a journal needs the activate cast: its entry is the object's checklist index", %{zone: zone, world_id: world_id} do
    conn = fake_connection()
    me = join(zone, world_id, conn)
    journal = spawn_object(world_id, 37_235, @position, 0)

    # (Its activate spell, the instant 1817, takes the journal's activateSpellCastTime: 2 s.)
    :ok = Instance.activate_unit(zone, me, journal, :cast)
    data = receive_packet(:server_datacube_volume_update, 4_000)
    assert {:ok, 39, reader} = PacketReader.read_bits(PacketReader.new(data), 14)
    assert {:ok, 1, _} = PacketReader.read_bits(reader, 32)

    completion = ZoneCompletion.all(lore(), 1) |> Enum.find(&(&1.map_zone_id == 1))
    assert completion.done.journals == 1
  end

  test "an object out of reach isn't picked up", %{zone: zone, world_id: world_id} do
    conn = fake_connection()
    me = join(zone, world_id, conn)
    far = spawn_object(world_id, 11_098, {@position |> elem(0) |> Kernel.+(500.0), -686.9, -5246.4})

    :ok = Instance.activate_unit(zone, me, far, :plain)
    refute_receive {:sent, :server_datacube_update, _}, 300
    assert lore().datacubes == %{}
  end

  test "a unit that isn't there, and an ordinary creature, do nothing", %{zone: zone, world_id: world_id} do
    conn = fake_connection()
    me = join(zone, world_id, conn)
    ordinary = spawn_object(world_id, 1, @position)

    :ok = Instance.activate_unit(zone, me, 0x0100_0042, :plain)
    :ok = Instance.activate_unit(zone, me, ordinary, :plain)
    refute_receive {:sent, :server_datacube_update, _}, 300
    assert lore().datacubes == %{}
  end

  test "using a lockbox counts for its achievement, and a tale part by part", %{zone: zone, world_id: world_id} do
    conn = fake_connection()
    me = join(zone, world_id, conn)
    # Adventure Awaits!: a tale in two parts (datacube 828), the parts are two spawns of one creature
    first = spawn_object(world_id, 72_077, @position, 1)
    second = spawn_object(world_id, 72_077, @position, 0)

    # (2 s each: the lockbox's activateSpellCastTime.)
    :ok = Instance.activate_unit(zone, me, first, :cast)
    data = receive_packet(:server_datacube_update, 4_000)
    assert {:ok, 828, reader} = PacketReader.read_bits(PacketReader.new(data), 14)
    assert {:ok, 2, _} = PacketReader.read_bits(reader, 32)
    refute Datacubes.complete?(:datacube, 828, 2)

    :ok = Instance.activate_unit(zone, me, second, :cast)
    data = receive_packet(:server_datacube_update, 4_000)
    assert {:ok, 828, reader} = PacketReader.read_bits(PacketReader.new(data), 14)
    assert {:ok, 3, _} = PacketReader.read_bits(reader, 32)

    completion = ZoneCompletion.all(lore(), 1) |> Enum.find(&(&1.map_zone_id == 1))
    assert completion.done.tales == 1
  end

  test "walking reveals the zone map and sends it", %{zone: zone, world_id: world_id} do
    conn = fake_connection()
    me = join(zone, world_id, conn)

    :ok = Instance.player_moved(zone, me, {4110.7099609375, -660.8599853515625, -5145.47998046875}, {0.0, 0.0, 0.0})

    data = receive_packet(:server_zone_map)
    assert <<1, 0, 0, 0, count, 0, 0, 0, bits::binary-size(count)>> = data
    assert bits != :binary.copy(<<0>>, count)

    assert map_size(lore().zone_map) == 1
  end

  test "an achievement for revealing the whole map is not given for a few steps", %{zone: zone, world_id: world_id} do
    conn = fake_connection()
    me = join(zone, world_id, conn)
    :ok = Instance.player_moved(zone, me, @orders_position, {0.0, 0.0, 0.0})
    receive_packet(:server_zone_map)
    {:ok, state} = Progress.state(@character_id)
    refute Achievements.completed?(state.achievements, 3494)
  end

  test "movement within 10 units reveals nothing more and is not even reported", %{zone: zone, world_id: world_id} do
    conn = fake_connection()
    me = join(zone, world_id, conn)
    {x, y, z} = @orders_position
    :ok = Instance.player_moved(zone, me, @orders_position, {0.0, 0.0, 0.0})
    receive_packet(:server_zone_map)
    :ok = Instance.player_moved(zone, me, {x + 2.0, y, z}, {0.0, 0.0, 0.0})
    refute_receive {:sent, :server_zone_map, _}, 300
  end
end
