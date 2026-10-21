defmodule BezgelorWorld.Quest.QuestAbilityLinksTest do
  @moduledoc """
  How a SpellSuccess objective's spell reaches the player (bez-wts), one link per describe, with the
  real data of the quests the day-one runs reported as `spell_not_known`:

    * **after a ClientSideInteraction step** - Moodoo Voodoo (6667): "Construct the Moodie Fear
      Fetish" (34608, castMethod 5) is credited once the client answers its window, and the next
      objective's quest ability ("Use the Fear Fetish", 46291) goes on the tracker in the same burst.
      46291 is the Proxy of 34610 "Fear Fetish Mojo" (Spell4Effects 108390); no client table gives
      the player either spell, so the tracker shortcut is the link (a design,
      docs/design/designed-values.md, "Quest abilities");
    * **a quest item** - A Freebot Puzzle (3915): the Helix parts (Item2 7117, 7118, 7119, 7331,
      12052, `quest2IdActivationRequired` 3915) cast "Rebuilding Helix" (25306) when used
      (ItemSpecial 4099...: `spell4IdOnActivate` 25306);
    * **a sequential step** - Unnatural Selection (6918): "Feed Chick Veggie Mash" (38224) waits for
      the collections and the talk before it, and its shortcut with it.

  The server granted all four; the runs' blocker came from the bot (it read the quest log from the
  store, which showed the CSI step done before the shortcut packet was read; and it called an
  objective behind a given-up one "never granted"). `BezgelorWorld.DayOne.Knowledge.waits_on/3` is
  tested here too.
  """
  use BezgelorDb.DataCase

  alias BezgelorCore.{Entity, EntityId}
  alias BezgelorData.Store
  alias BezgelorProtocol.{ClientOracle, PacketReader}
  alias BezgelorWorld.DayOne.Knowledge
  alias BezgelorWorld.Quest.{Abilities, Info, MemoryStore, QuestLog}
  alias BezgelorWorld.Zone.{Instance, InstanceSupervisor, PlayerQuests}

  @character_id 4353
  @exile 167
  @dominion 166

  # Moodoo Voodoo
  @moodoo 6667
  @fetish_creation 34_608
  @fear_fetish 46_291
  @fear_fetish_mojo 34_610
  @construct 10_487
  @scare 10_488
  # A Moodie of TargetGroup 9131 (objective 10488's).
  @moodie 30_233

  # A Freebot Puzzle
  @freebot 3915
  @rebuild_helix 25_306
  @rebuild 5197
  @helix_parts [7117, 7118, 7119, 7331, 12_052]

  # Unnatural Selection
  @selection 6918
  @veggie_mash 38_224
  @feed_mash 13_076

  defp info(faction, level),
    do: %{
      character: %{id: nil, level: level, race: 1, class: 1, faction_id: faction},
      quests: QuestLog.new()
    }

  defp quest(id, objectives, state \\ 1),
    do: %{id: id, state: state, flags: 2, objectives: objectives, reset: nil}

  defp shortcuts(out),
    do: for({:player, :server_quest_spell_shortcut, data} <- out, do: decode_shortcut(data))

  defp decode_shortcut(data) do
    {:ok, spell, r} = PacketReader.read_bits(PacketReader.new(data), 18)
    {:ok, reason, r} = PacketReader.read_bits(r, 3)
    {:ok, source, r} = PacketReader.read_uint32(r)
    {:ok, add, _} = PacketReader.read_bits(r, 1)
    %{spell4_id: spell, reason: reason, source_id: source, add: add == 1}
  end

  defp decode_objective_update(data) do
    {:ok, quest, r} = PacketReader.read_bits(PacketReader.new(data), 15)
    {:ok, index, r} = PacketReader.read_uint32(r)
    {:ok, progress, _} = PacketReader.read_uint32(r)
    {quest, index, progress}
  end

  describe "after a ClientSideInteraction step: Moodoo Voodoo (6667)" do
    test "nothing at accept; the Fetish once both collections are done; the Fear Fetish once it is built" do
      {info, out} = PlayerQuests.push(info(@exile, 8), @moodoo)
      assert QuestLog.quest_state(info.quests, @moodoo) == QuestLog.state(:accepted)
      # "Construct" is sequential behind the two VirtualCollects: no shortcut yet.
      assert shortcuts(out) == []

      {info, _} = PlayerQuests.objective_advanced(info, @moodoo, 0, 16)
      {info, out} = PlayerQuests.objective_advanced(info, @moodoo, 1, 3)

      assert [%{spell4_id: @fetish_creation, reason: 2, source_id: @construct, add: true}] =
               shortcuts(out)

      {info, out} = PlayerQuests.spell_succeeded(info, @fetish_creation, [])

      assert [
               %{spell4_id: @fetish_creation, source_id: @construct, add: false},
               %{spell4_id: @fear_fetish, reason: 2, source_id: @scare, add: true}
             ] = shortcuts(out)

      assert PlayerQuests.quest_ability?(info, @fear_fetish)
      refute PlayerQuests.quest_ability?(info, @fetish_creation)
    end

    test "the Fetish is a ClientSideInteraction cast (Spell4Base castMethod 5)" do
      assert {:ok, spell} = Store.get(:spells, @fetish_creation)
      assert BezgelorWorld.Spell.CastMethod.of(spell) == 5
    end

    test "46291 is the Proxy of 34610 \"Fear Fetish Mojo\"; the tracker carries 46291 itself" do
      proxies =
        for e <- Store.get_spell4_effects(@fear_fetish_mojo),
            e.effectType == 0x1A,
            do: e.dataBits00

      assert @fear_fetish in proxies

      log = QuestLog.new([quest(@moodoo, [16, 3, 1, 0])])
      assert Abilities.wanted(log) == MapSet.new([{@fear_fetish, @scare}])
    end

    test "casting it at Moodies credits; the fifth cast takes it off the tracker" do
      info = %{info(@exile, 8) | quests: QuestLog.new([quest(@moodoo, [16, 3, 1, 0])])}

      # A cast that hits nothing of TargetGroup 9131 doesn't count.
      {info, out} = PlayerQuests.spell_succeeded(info, @fear_fetish, [])
      assert shortcuts(out) == []
      assert Enum.at(info.quests.quests[@moodoo].objectives, 3) == 0

      {info, all} =
        Enum.reduce(1..5, {info, []}, fn _, {info, acc} ->
          {info, out} = PlayerQuests.spell_succeeded(info, @fear_fetish, [@moodie])
          {info, acc ++ out}
        end)

      assert [%{spell4_id: @fear_fetish, source_id: @scare, add: false}] = shortcuts(all)
      refute PlayerQuests.quest_ability?(info, @fear_fetish)
    end

    test "abandoning the quest takes it off" do
      info = %{info(@exile, 8) | quests: QuestLog.new([quest(@moodoo, [16, 3, 1, 0])])}
      {_info, out} = PlayerQuests.abandon(info, @moodoo)
      assert [%{spell4_id: @fear_fetish, source_id: @scare, add: false}] = shortcuts(out)
    end
  end

  describe "the Fetish in a zone" do
    setup do
      world_id = 960_000 + System.unique_integer([:positive])
      {:ok, _} = InstanceSupervisor.start_instance(world_id, 1, %{id: world_id, name: "Test"})
      MemoryStore.reset(@character_id)

      on_exit(fn ->
        InstanceSupervisor.stop_instance(world_id, 1)
        MemoryStore.reset(@character_id)
      end)

      {:ok, zone: {world_id, 1}}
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

    defp enter(zone) do
      player = %Entity{
        guid: EntityId.player(@character_id),
        type: :player,
        name: "Tester",
        level: 8,
        position: {100.0, 0.0, 100.0},
        rotation: {0.0, 0.0, 0.0},
        health: 600,
        max_health: 600
      }

      character = %BezgelorDb.Schema.Character{
        id: @character_id,
        name: "Tester",
        class: 1,
        race: 1,
        level: 8,
        total_xp: 9000,
        faction_id: @exile
      }

      :ok = Instance.enter(zone, player, character, fake_connection())
      EntityId.player(@character_id)
    end

    defp collect(acc \\ []) do
      receive do
        {:sent, op, data} -> collect([{op, data} | acc])
      after
        1_000 -> Enum.reverse(acc)
      end
    end

    test "the answer to its window credits the step and puts the Fear Fetish on the tracker in one burst",
         %{zone: zone} do
      MemoryStore.save_quest(@character_id, quest(@moodoo, [16, 3, 0, 0]))
      guid = enter(zone)
      _ = collect()

      Instance.cast_objective_ability(zone, guid, %{
        spell4_id: @fetish_creation,
        target_id: 0,
        client_cast_id: 5
      })

      # The window waits for the client: nothing is credited before the answer.
      assert_receive {:sent, :server_spell_start, <<cast_id::little-32, _::bits>>}, 3_000
      refute_receive {:sent, :server_quest_objective_update, _}, 500

      # The client's first answer, at once: the interaction started (3). The cast lives on.
      Instance.client_side_interaction(zone, guid, cast_id, 3)
      refute_receive {:sent, :server_spell_interrupted1, _}, 500
      refute_received {:sent, :server_quest_objective_update, _}

      # The taps emptied the bar: success (1).
      Instance.client_side_interaction(zone, guid, cast_id, 1)
      burst = collect()
      ops = Enum.map(burst, &elem(&1, 0))

      update = Enum.find_index(ops, &(&1 == :server_quest_objective_update))
      assert update != nil
      assert {@moodoo, 2, 1} = decode_objective_update(burst |> Enum.at(update) |> elem(1))

      # The shortcuts follow the objective update: a client (or bot) that reads the step as done
      # from anywhere but this burst has not seen the new quest ability yet.
      after_update = burst |> Enum.drop(update + 1)
      added = for {:server_quest_spell_shortcut, data} <- after_update, do: decode_shortcut(data)

      assert [
               %{spell4_id: @fetish_creation, source_id: @construct, add: false},
               %{spell4_id: @fear_fetish, source_id: @scare, add: true}
             ] = added

      if ClientOracle.available?() do
        for {:server_quest_spell_shortcut, data} <- after_update,
            do: assert(:ok = ClientOracle.accepts?(:server_quest_spell_shortcut, data))
      end

      # ... and the store, which the bot reads its quest log from, already says so.
      assert %{objectives: [16, 3, 1, 0]} =
               Enum.find(MemoryStore.load(@character_id), &(&1.id == @moodoo))
    end

    # The Fetish's window (ClientSideInteraction 345, RapidTappingInverse) starts as it opens:
    # the client's answers are 3, then 1 (the bar emptied), or 0 (the 20 s ran out, or the
    # window went away).
    defp start_fetish(zone) do
      MemoryStore.save_quest(@character_id, quest(@moodoo, [16, 3, 0, 0]))
      guid = enter(zone)
      _ = collect()

      Instance.cast_objective_ability(zone, guid, %{spell4_id: @fetish_creation, target_id: 0, client_cast_id: 5})
      assert_receive {:sent, :server_spell_start, <<cast_id::little-32, _::bits>>}, 3_000
      {guid, cast_id}
    end

    defp assert_interrupted(cast_id, result, timeout) do
      assert_receive {:sent, :server_spell_interrupted1, data}, timeout
      assert {:ok, ^cast_id, r} = PacketReader.read_uint32(PacketReader.new(data))
      assert {:ok, ^result, _} = PacketReader.read_bits(r, 9)

      if ClientOracle.available?(),
        do: assert(:ok = ClientOracle.accepts?(:server_spell_interrupted1, data))
    end

    defp assert_not_credited do
      refute_receive {:sent, :server_quest_objective_update, _}, 500
      assert %{objectives: [16, 3, 0, 0]} = Enum.find(MemoryStore.load(@character_id), &(&1.id == @moodoo))
    end

    test "3, then 0: the cast ends (ClientSideInteractionFail) and the step is not credited", %{zone: zone} do
      {guid, cast_id} = start_fetish(zone)
      Instance.client_side_interaction(zone, guid, cast_id, 3)
      refute_receive {:sent, :server_spell_interrupted1, _}, 300

      Instance.client_side_interaction(zone, guid, cast_id, 0)
      assert_interrupted(cast_id, 0x92, 2_000)
      assert_not_credited()
    end

    test "2 (cancelled before it started): the cast ends (SpellCancelled), nothing credited", %{zone: zone} do
      {guid, cast_id} = start_fetish(zone)
      Instance.client_side_interaction(zone, guid, cast_id, 2)
      assert_interrupted(cast_id, 0x06, 2_000)
      assert_not_credited()
    end

    @tag timeout: 60_000
    test "3 and then nothing: the cast ends at the time limit (the row's 20 s and a 2 s grace)",
         %{zone: zone} do
      {guid, cast_id} = start_fetish(zone)
      Instance.client_side_interaction(zone, guid, cast_id, 3)

      refute_receive {:sent, :server_spell_interrupted1, _}, 21_000
      assert_interrupted(cast_id, 0x92, 3_000)
      assert_not_credited()

      # The client's own late 0 (its window gone with the cast) changes nothing.
      Instance.client_side_interaction(zone, guid, cast_id, 0)
      refute_receive {:sent, :server_spell_interrupted1, _}, 300
    end
  end

  describe "a quest item: A Freebot Puzzle (3915)" do
    test "the Helix parts are the quest's items and cast Rebuilding Helix when used" do
      for item <- @helix_parts do
        assert Store.item_quest_activation_required(item) == @freebot
        assert Knowledge.item_use_spell(item) == @rebuild_helix
      end
    end

    test "Rebuild Helix waits for the three parts, then is on the tracker; a cast credits it and takes it off" do
      info = %{info(@exile, 10) | quests: QuestLog.new([quest(@freebot, [1, 0, 0, 0])])}
      assert Abilities.wanted(info.quests) == MapSet.new()

      info = %{info | quests: QuestLog.new([quest(@freebot, [1, 1, 1, 0])])}
      assert Abilities.wanted(info.quests) == MapSet.new([{@rebuild_helix, @rebuild}])

      {info, out} = PlayerQuests.spell_succeeded(info, @rebuild_helix, [])
      assert [%{spell4_id: @rebuild_helix, source_id: @rebuild, add: false}] = shortcuts(out)
      assert QuestLog.quest_state(info.quests, @freebot) == QuestLog.state(:achieved)
    end
  end

  describe "a sequential step: Unnatural Selection (6918)" do
    test "Feed Chick Veggie Mash is on the tracker only after the collections and the talk" do
      assert Abilities.wanted(QuestLog.new([quest(@selection, [10, 7, 1, 0, 0, 0])])) ==
               MapSet.new()

      assert Abilities.wanted(QuestLog.new([quest(@selection, [10, 10, 0, 0, 0, 0])])) ==
               MapSet.new()

      assert Abilities.wanted(QuestLog.new([quest(@selection, [10, 10, 1, 0, 0, 0])])) ==
               MapSet.new([{@veggie_mash, @feed_mash}])
    end

    test "Knowledge.waits_on/3 names the step a sequential objective waits for" do
      {:ok, info} = Info.get(@selection)

      # "Collect Spotted Splorg" (13074) stuck at 7 of 10, as in the round-1 runs.
      assert {1, %{id: 13_074}} = Knowledge.waits_on(info, [10, 7, 1, 0, 0, 0], 3)
      assert Knowledge.waits_on(info, [10, 10, 1, 0, 0, 0], 3) == nil
      # Not sequential (flags 0): waits for nothing.
      assert Knowledge.waits_on(info, [0, 0, 0, 0, 0, 0], 1) == nil
    end

    test "the Dominion character gets the quest and nothing on the tracker at accept" do
      {info, out} = PlayerQuests.push(info(@dominion, 10), @selection)
      assert QuestLog.quest_state(info.quests, @selection) == QuestLog.state(:accepted)
      assert shortcuts(out) == []
    end
  end
end
