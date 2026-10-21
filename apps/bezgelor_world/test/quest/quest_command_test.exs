defmodule BezgelorWorld.Quest.QuestCommandTest do
  @moduledoc """
  The tester command `/c quest` in a zone instance, on real data: "Skeech Incursion" (5960, a Dominion
  task) for a level 6 Dominion character. `prep` completes the quests before it, `add` gives it whatever
  they say, `complete` and `finish` hand it in with its rewards, `reset` takes it away again. Each sends
  the client the packets of the normal path (every one passes the client's parser when the oracle is
  available) and is written to the quest store, which is read back after the zone has the log.
  """
  use BezgelorDb.DataCase

  alias BezgelorCore.{Entity, EntityId}
  alias BezgelorProtocol.{ClientOracle, PacketReader}
  alias BezgelorWorld.CreatureManager
  alias BezgelorWorld.Quest.{Experience, Info, MemoryStore, QuestLog, Relations}
  alias BezgelorWorld.Zone.{Instance, InstanceSupervisor, PlayerQuests}

  @character_id 4343
  @quest 5960
  @caretaker 26071
  # The chain of 5960 (Quest.Chain): preq_quest fields and Prerequisite rows, earlier quests first.
  @chain [5855, 5856, 5857, 5868, 6789, 5859, 5860, 5959]
  # Levian Bay, near the Caretaker (creature_spawns.json).
  @position {1000.0, -500.0, -1000.0}

  setup do
    world_id = 950_000 + System.unique_integer([:positive])
    {:ok, _} = InstanceSupervisor.start_instance(world_id, 1, %{id: world_id, name: "Test"})
    MemoryStore.reset(@character_id)

    on_exit(fn ->
      InstanceSupervisor.stop_instance(world_id, 1)
      MemoryStore.reset(@character_id)
    end)

    zone = {world_id, 1}
    guid = enter(zone, fake_connection())
    {:ok, zone: zone, guid: guid, world_id: world_id}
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

  # A level 6 Dominion Human.
  defp enter(zone, conn) do
    player = %Entity{
      guid: EntityId.player(@character_id),
      type: :player,
      name: "Tester",
      level: 6,
      position: @position,
      rotation: {0.0, 0.0, 0.0},
      health: 600,
      max_health: 600
    }

    character = %{
      id: @character_id,
      class: 1,
      race: 1,
      level: 6,
      total_xp: Experience.min_xp_for_level(6),
      faction_id: 166
    }

    :ok = Instance.enter(zone, player, character, conn)
    EntityId.player(@character_id)
  end

  defp cmd(zone, guid, request) do
    assert {:ok, reply} = Instance.quest_command(zone, guid, request)
    reply
  end

  # Every packet the zone has sent so far, oldest first, each checked by the client oracle when present.
  defp flush(acc \\ []) do
    receive do
      {:sent, opcode, data} ->
        if ClientOracle.available?(), do: assert(:ok = ClientOracle.accepts?(opcode, data))
        flush([{opcode, data} | acc])
    after
      300 -> Enum.reverse(acc)
    end
  end

  # [{quest id, state}] of the quest state changes.
  defp state_changes(packets) do
    for {:server_quest_state_change, data} <- packets do
      {:ok, quest_id, r} = PacketReader.read_bits(PacketReader.new(data), 15)
      {:ok, state, _} = PacketReader.read_uint32(r)
      {quest_id, state}
    end
  end

  defp objective_updates(packets) do
    for {:server_quest_objective_update, data} <- packets do
      {:ok, quest_id, r} = PacketReader.read_bits(PacketReader.new(data), 15)
      {:ok, index, r} = PacketReader.read_uint32(r)
      {:ok, completed, _} = PacketReader.read_uint32(r)
      {quest_id, index, completed}
    end
  end

  defp stored(quest_id), do: get_in(MemoryStore.dump(@character_id), [:quests, quest_id])

  # The log a relog would load.
  defp reloaded, do: PlayerQuests.load(%{id: @character_id})

  test "the Caretaker gives 5960, and its chain is what prep completes" do
    assert Relations.givers(@quest) == [@caretaker]
    assert {:ok, @chain, false} = BezgelorWorld.Quest.Chain.required(@quest)
  end

  test "prep completes the chain, then the normal accept offers 5960", %{
    zone: zone,
    guid: guid,
    world_id: w
  } do
    {:ok, pos_guid} = CreatureManager.spawn_creature(1, @position, w)

    :ok =
      Instance.update_creature(zone, pos_guid, fn c ->
        Map.put(c, :entity, %{c.entity | creature_id: @caretaker, health: 1000})
      end)

    flush()

    # Without the chain done, the giver does not offer it: the accept is refused and nothing is sent.
    Instance.quest_accept(zone, guid, @quest)
    assert flush() == []
    assert stored(@quest) == nil

    assert {:prepped, @quest, done, false, [], nil} = cmd(zone, guid, {:prep, @quest})
    assert done == @chain
    packets = flush()

    # The client is told each earlier quest went Accepted, Achieved, Completed, in chain order.
    changes = state_changes(packets)
    assert Enum.filter(changes, &(elem(&1, 0) == 5959)) == [{5959, 1}, {5959, 2}, {5959, 3}]
    assert Enum.uniq(for {id, 3} <- changes, do: id) == @chain
    refute Enum.any?(changes, &(elem(&1, 0) == @quest))

    # Stored as real completions, and the log a relog loads has them.
    for id <- @chain, do: assert(%{state: 3} = stored(id))
    log = reloaded()
    for id <- @chain, do: assert(QuestLog.quest_state(log, id) == 3)
    assert QuestLog.quest_state(log, @quest) == nil

    # Prep again: nothing left to complete.
    assert {:prepped, @quest, [], false, [], nil} = cmd(zone, guid, {:prep, @quest})

    # The real accept path takes it now.
    Instance.quest_accept(zone, guid, @quest)
    assert [{@quest, 1}] = Enum.filter(state_changes(flush()), &(elem(&1, 0) == @quest))
    assert %{state: 1} = stored(@quest)
  end

  test "add gives 5960 at once, with its tracker and objectives, and says what it skipped", %{
    zone: zone,
    guid: guid
  } do
    flush()

    assert {:added, @quest, skipped} = cmd(zone, guid, {:add, @quest})
    assert Enum.any?(skipped, &String.contains?(&1, "first")), "skipped: #{inspect(skipped)}"

    assert [{@quest, 1}] = state_changes(flush())
    {:ok, info} = Info.get(@quest)
    assert %{state: 1, flags: flags, objectives: objectives} = stored(@quest)
    assert Bitwise.band(flags, QuestLog.tracked_flag()) != 0
    assert objectives == List.duplicate(0, length(info.objectives))

    assert {:list, [%{id: @quest, state: 1, progress: [{0, 1000}, {0, 5}]}]} =
             cmd(zone, guid, :list)

    # Taking it twice is refused, and nothing is sent.
    assert {:already_have, @quest} = cmd(zone, guid, {:add, @quest})
    assert flush() == []
  end

  test "complete fills the objectives, finish hands in with the rewards", %{
    zone: zone,
    guid: guid
  } do
    assert {:no_quest, @quest} = cmd(zone, guid, {:complete, @quest})
    assert {:no_quest, @quest} = cmd(zone, guid, {:finish, @quest})

    {:added, @quest, _} = cmd(zone, guid, {:add, @quest})
    flush()

    assert {:ready, @quest} = cmd(zone, guid, {:complete, @quest})
    packets = flush()
    # (The second objective is a checklist: the client reads a bit per unit, five of them.)
    assert [{0, 1000}, {1, mask}] =
             Enum.sort(for {@quest, i, c} <- objective_updates(packets), do: {i, c})

    assert mask |> Integer.digits(2) |> Enum.count(&(&1 == 1)) == 5
    assert [{@quest, 2}] = state_changes(packets)
    assert %{state: 2, objectives: [1000, 5]} = stored(@quest)
    assert {:list, [%{id: @quest, state: 2}]} = cmd(zone, guid, :list)
    assert {:already_ready, @quest} = cmd(zone, guid, {:complete, @quest})

    assert {:finished, @quest, true} = cmd(zone, guid, {:finish, @quest})
    packets = flush()
    assert [{@quest, 3}] = state_changes(packets)
    assert Enum.any?(packets, &match?({:server_experience_gained, _}, &1))
    assert %{state: 3} = stored(@quest)
    # Quest2Reward money (credits) was paid.
    assert get_in(MemoryStore.dump(@character_id), [:currency, 1]) ==
             Info.reward_money(elem(Info.get(@quest), 1))

    assert QuestLog.quest_state(reloaded(), @quest) == 3

    assert {:list, []} = cmd(zone, guid, :list)
    assert {:already_done, @quest} = cmd(zone, guid, {:finish, @quest})
  end

  test "finish on a quest still in progress fills the objectives first", %{zone: zone, guid: guid} do
    {:added, @quest, _} = cmd(zone, guid, {:add, @quest})
    flush()
    assert {:finished, @quest, true} = cmd(zone, guid, {:finish, @quest})
    assert [{@quest, 2}, {@quest, 3}] = state_changes(flush())
  end

  test "reset takes the quest out of the log and history, and add gives it again", %{
    zone: zone,
    guid: guid
  } do
    assert {:no_trace, @quest} = cmd(zone, guid, {:reset, @quest})

    {:added, @quest, _} = cmd(zone, guid, {:add, @quest})
    {:ready, @quest} = cmd(zone, guid, {:complete, @quest})
    {:finished, @quest, _} = cmd(zone, guid, {:finish, @quest})
    flush()

    assert {:reset, @quest, 3} = cmd(zone, guid, {:reset, @quest})
    assert [{@quest, 6}] = state_changes(flush())
    assert stored(@quest) == nil
    assert QuestLog.quest_state(reloaded(), @quest) == nil

    # Done twice over: the second time there is nothing to reset.
    assert {:no_trace, @quest} = cmd(zone, guid, {:reset, @quest})

    assert {:added, @quest, _} = cmd(zone, guid, {:add, @quest})
    assert [{@quest, 1}] = state_changes(flush())
    assert %{state: 1, objectives: [0, 0]} = stored(@quest)

    # An active quest resets too.
    assert {:reset, @quest, 1} = cmd(zone, guid, {:reset, @quest})
    assert stored(@quest) == nil
  end

  test "add on a finished quest forgets the history first, so a relog does not bring it back", %{
    zone: zone,
    guid: guid
  } do
    {:added, @quest, _} = cmd(zone, guid, {:add, @quest})
    {:finished, @quest, _} = cmd(zone, guid, {:finish, @quest})
    assert %{state: 3} = stored(@quest)

    assert {:added, @quest, _} = cmd(zone, guid, {:add, @quest})
    assert %{state: 1} = stored(@quest)
    assert QuestLog.quest_state(reloaded(), @quest) == 1
  end
end

defmodule BezgelorWorld.Quest.QuestCommandPersistenceTest do
  @moduledoc """
  `/c quest` against the database (`BezgelorWorld.Quest.DbStore`): what a relog loads after each command.
  """
  use BezgelorDb.DataCase

  alias BezgelorCore.{Entity, EntityId}
  alias BezgelorWorld.Quest.{DbStore, Experience, QuestLog}
  alias BezgelorWorld.Zone.{Instance, InstanceSupervisor}

  @quest 5960
  @chain [5855, 5856, 5857, 5868, 6789, 5859, 5860, 5959]

  setup do
    saved = Application.fetch_env(:bezgelor_world, :quest_store)
    Application.put_env(:bezgelor_world, :quest_store, DbStore)

    on_exit(fn ->
      case saved do
        {:ok, v} -> Application.put_env(:bezgelor_world, :quest_store, v)
        :error -> Application.delete_env(:bezgelor_world, :quest_store)
      end
    end)

    {_account, character} = account_with_character(%{race: 1, faction_id: 166})
    world_id = 951_000 + System.unique_integer([:positive])
    {:ok, _} = InstanceSupervisor.start_instance(world_id, 1, %{id: world_id, name: "Test"})
    on_exit(fn -> InstanceSupervisor.stop_instance(world_id, 1) end)

    test = self()
    conn = spawn_link(fn -> forward(test) end)

    player = %Entity{
      guid: EntityId.player(character.id),
      type: :player,
      name: "Tester",
      level: 6,
      position: {1000.0, -500.0, -1000.0},
      rotation: {0.0, 0.0, 0.0},
      health: 600,
      max_health: 600
    }

    info = %{
      id: character.id,
      class: 1,
      race: 1,
      level: 6,
      total_xp: Experience.min_xp_for_level(6),
      faction_id: 166
    }

    zone = {world_id, 1}
    :ok = Instance.enter(zone, player, info, conn)
    {:ok, zone: zone, guid: player.guid, character_id: character.id}
  end

  defp forward(test) do
    receive do
      {:"$gen_cast", {:send_packet, opcode, data}} -> send(test, {:sent, opcode, data})
    end

    forward(test)
  end

  defp cmd(zone, guid, request) do
    assert {:ok, reply} = Instance.quest_command(zone, guid, request)
    reply
  end

  defp relog(character_id), do: character_id |> DbStore.load() |> QuestLog.new()

  test "every command is in the database when the player logs in again", %{
    zone: zone,
    guid: guid,
    character_id: id
  } do
    assert {:prepped, @quest, done, false, [], nil} = cmd(zone, guid, {:prep, @quest})
    assert done == @chain
    log = relog(id)
    for quest_id <- @chain, do: assert(QuestLog.quest_state(log, quest_id) == 3)
    assert QuestLog.quest_state(log, @quest) == nil

    assert {:added, @quest, _} = cmd(zone, guid, {:add, @quest})
    assert QuestLog.quest_state(relog(id), @quest) == 1

    assert {:ready, @quest} = cmd(zone, guid, {:complete, @quest})
    assert %{state: 2, objectives: [1000, 5]} = relog(id).quests[@quest]

    assert {:finished, @quest, true} = cmd(zone, guid, {:finish, @quest})
    assert QuestLog.quest_state(relog(id), @quest) == 3

    # Reset removes the active row and the history row: a relog does not bring it back.
    assert {:reset, @quest, 3} = cmd(zone, guid, {:reset, @quest})
    assert QuestLog.quest_state(relog(id), @quest) == nil

    # Add on a finished quest forgets its history, so it comes back as Accepted.
    {:added, @quest, _} = cmd(zone, guid, {:add, @quest})
    {:finished, @quest, _} = cmd(zone, guid, {:finish, @quest})
    assert {:added, @quest, _} = cmd(zone, guid, {:add, @quest})
    assert QuestLog.quest_state(relog(id), @quest) == 1
  end
end
