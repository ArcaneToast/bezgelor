defmodule BezgelorWorld.Quest.EmoteObjectiveTest do
  @moduledoc """
  Emote objectives (player report 61, bez-sm6l; bez-596): "Shout at Tempest Refuge Citizens"
  (QuestObjective 7562, quest 5207) did nothing when the player used /shout at a citizen. A
  ClientEmote reached the achievement feed only; no quest objective was ever credited by one.

  The emote an objective wants is in its text, not in the row, so the rules here are checked on
  every objective whose text names an emote as well as on this one.
  """
  use BezgelorDb.DataCase

  alias BezgelorCore.{Entity, EntityId}
  alias BezgelorData.Store
  alias BezgelorWorld.CreatureManager
  alias BezgelorWorld.Quest.{Info, MemoryStore, ObjectiveRules, Relations}
  alias BezgelorWorld.Zone.{Instance, InstanceSupervisor}

  @shout 237
  @cheer 28
  @kneel 20
  @makeitrain 404
  @threaten 402

  @character_id 4747
  @pos {5090.9, -902.4, -2357.6}

  defp groups(creature_id), do: Relations.target_groups(creature_id)

  defp objective(quest_id, objective_id) do
    {:ok, info} = Info.get(quest_id)
    Enum.find(info.objectives, &(&1.id == objective_id))
  end

  describe "which emote an objective wants" do
    test "Tempest Refuge (5207, 7562) wants /shout; the Emotes table says 237 is /shout" do
      assert {:ok, %{universalCommand00: "shout"}} = Store.get(:emotes, @shout)
      assert ObjectiveRules.emote_ids(objective(5207, 7562)) == MapSet.new([@shout])
    end

    test "the Fate's Landing shrines (9689) want /kneel, /drink, /cry and /bow, named in the text" do
      assert ObjectiveRules.emote_ids(objective(9_689, 18_563)) |> MapSet.to_list() == [@kneel]
    end

    test "an objective that names no emote wants none" do
      # "Rescue Exile Prisoners": an ActivateEntity with a TargetGroup, no emote in the text.
      refute ObjectiveRules.emote_objective?(%{
               id: 4745,
               type: 5,
               data: 0,
               flags: 7,
               target_group: 7261
             })

      refute ObjectiveRules.emote_objective?(%{id: 0, type: 5})
    end

    test "every objective that names an emote is credited by that emote at its own targets, and by no other" do
      emote_objectives =
        for row <- Store.list(:quest_objectives),
            objective = %{
              id: row.id,
              type: row.type,
              data: row.data,
              flags: row.flags,
              target_group: row.targetGroupIdRewardPane
            },
            ObjectiveRules.emote_objective?(objective),
            do: objective

      # 17 objectives in the client data today: the Tempest Refuge citizens, the shrines and the
      # /makeitrain, /threaten and /fear targets.
      assert length(emote_objectives) >= 17

      for o <- emote_objectives do
        [emote_id | _] = MapSet.to_list(ObjectiveRules.emote_ids(o))

        targets =
          for creature <- Store.list(:creatures_full),
              id = Map.get(creature, :ID) || Map.get(creature, :id),
              ObjectiveRules.emote_matches?(o, id, emote_id, groups(id)),
              do: id

        assert targets != [],
               "objective #{o.id}: no creature is credited by its emote #{emote_id}"

        # Another emote credits nothing, whoever it is aimed at.
        other =
          Enum.find(
            [@shout, @cheer, @kneel, @makeitrain, @threaten],
            &(not MapSet.member?(ObjectiveRules.emote_ids(o), &1))
          )

        refute Enum.any?(targets, &ObjectiveRules.emote_matches?(o, &1, other, groups(&1)))
      end
    end
  end

  describe "which unit it is aimed at" do
    test "/shout at a Tempest Refuge Citizen counts; at a stranger, or another emote, does not" do
      o = objective(5207, 7562)

      for citizen <- [21_039, 21_041, 21_053] do
        assert ObjectiveRules.emote_matches?(o, citizen, @shout, groups(citizen))
        refute ObjectiveRules.emote_matches?(o, citizen, @cheer, groups(citizen))
      end

      refute ObjectiveRules.emote_matches?(o, 12_345, @shout, groups(12_345))
    end

    test "each of the Bribe, Threaten and Cower targets (21529 to 21531) takes only its own emote" do
      bribe = objective(10_640, 21_529)
      threaten = objective(10_640, 21_530)

      assert ObjectiveRules.emote_matches?(bribe, 75_922, @makeitrain, groups(75_922))
      refute ObjectiveRules.emote_matches?(bribe, 75_922, @threaten, groups(75_922))
      assert ObjectiveRules.emote_matches?(threaten, 75_923, @threaten, groups(75_923))
      refute ObjectiveRules.emote_matches?(threaten, 75_923, @makeitrain, groups(75_923))
    end
  end

  describe "in the zone (ClientEmote, report 61)" do
    setup do
      world_id = 960_000 + System.unique_integer([:positive])
      {:ok, _} = InstanceSupervisor.start_instance(world_id, 1, %{id: world_id, name: "Test"})
      MemoryStore.reset(@character_id)

      on_exit(fn ->
        InstanceSupervisor.stop_instance(world_id, 1)
        MemoryStore.reset(@character_id)
      end)

      MemoryStore.save_quest(@character_id, %{
        id: 5207,
        state: 1,
        flags: 2,
        objectives: [0],
        reset: nil
      })

      {:ok, zone: {world_id, 1}, w: world_id}
    end

    defp at(n), do: {elem(@pos, 0) + n * 1.0, elem(@pos, 1), elem(@pos, 2)}

    defp spawn_creature(w, creature_id, position) do
      {:ok, guid} = CreatureManager.spawn_creature(1, position, w)

      :ok =
        Instance.update_creature({w, 1}, guid, fn c ->
          entity =
            %{c.entity | creature_id: creature_id, health: 100}
            |> Map.put(:properties, %{33 => 0.0, 101 => 0.0, 58 => 0.0, 164 => 0.0})

          c
          |> Map.put(:entity, entity)
          |> Map.put(:spawn_def, %{faction1: 219, faction2: 219, entity_type: 0})
          |> Map.put(:spawn_position, position)
        end)

      guid
    end

    defp connection do
      test = self()

      spawn_link(fn ->
        loop = fn loop ->
          receive do
            {:"$gen_cast", {:send_packet, opcode, data}} -> send(test, {:sent, opcode, data})
            other -> send(test, {:conn, other})
          end

          loop.(loop)
        end

        loop.(loop)
      end)
    end

    defp enter(zone) do
      player = %Entity{
        guid: EntityId.player(@character_id),
        type: :player,
        name: "Tester",
        level: 14,
        position: @pos,
        rotation: {0.0, 0.0, 0.0},
        health: 600,
        max_health: 600
      }

      character = %{
        id: @character_id,
        class: 7,
        race: 16,
        level: 14,
        total_xp: 0,
        faction_id: 167
      }

      :ok = Instance.enter(zone, player, character, connection())
      EntityId.player(@character_id)
    end

    defp progress, do: MemoryStore.dump(@character_id).quests[5207].objectives

    defp eventually(fun, timeout \\ 3_000) do
      deadline = System.monotonic_time(:millisecond) + timeout
      wait(fun, deadline)
    end

    defp wait(fun, deadline) do
      cond do
        fun.() -> true
        System.monotonic_time(:millisecond) > deadline -> false
        true -> Process.sleep(25) && wait(fun, deadline)
      end
    end

    test "/shout at a targeted citizen credits the objective, once per citizen", %{
      zone: zone,
      w: w
    } do
      one = spawn_creature(w, 21_039, at(3))
      two = spawn_creature(w, 21_041, at(-4))
      guid = enter(zone)

      Instance.entity_emote(zone, guid, one, @shout)
      assert eventually(fn -> progress() == [1] end)

      # The same citizen again is the same warning.
      Instance.entity_emote(zone, guid, one, @shout)
      Process.sleep(200)
      assert progress() == [1]

      Instance.entity_emote(zone, guid, two, @shout)
      assert eventually(fn -> progress() == [2] end)
    end

    test "another emote, or a citizen out of reach, credits nothing", %{zone: zone, w: w} do
      near = spawn_creature(w, 21_039, at(3))
      far = spawn_creature(w, 21_041, at(60))
      guid = enter(zone)

      Instance.entity_emote(zone, guid, near, @cheer)
      Instance.entity_emote(zone, guid, far, @shout)
      Process.sleep(300)
      assert progress() == [0]
    end

    test "/shout with no target credits the nearest citizen it has not counted", %{
      zone: zone,
      w: w
    } do
      _near = spawn_creature(w, 21_039, at(3))
      _next = spawn_creature(w, 21_041, at(8))
      guid = enter(zone)

      Instance.entity_emote(zone, guid, 0, @shout)
      assert eventually(fn -> progress() == [1] end)
      Instance.entity_emote(zone, guid, 0, @shout)
      assert eventually(fn -> progress() == [2] end)
      # No third citizen: the shouts are not counted twice for the same ones.
      Instance.entity_emote(zone, guid, 0, @shout)
      Process.sleep(300)
      assert progress() == [2]
    end
  end
end
