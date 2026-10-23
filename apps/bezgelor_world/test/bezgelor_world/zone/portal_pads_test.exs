defmodule BezgelorWorld.Zone.PortalPadsTest do
  @moduledoc """
  Instance portals the client offers no click for are walked into (`BezgelorWorld.Zone.PortalPads`):
  the Combat Training Room teleporters (InstancePortal rows 230-233, type 0) and the room's way
  out (70970, no row). Owner report 2026-10-21: the Dominion Tanking teleporter 71103 took a
  player with 10037 nowhere; the client sent nothing for it.
  """
  use BezgelorDb.DataCase

  alias BezgelorCore.{Entity, EntityId}
  alias BezgelorWorld.Quest.MemoryStore
  alias BezgelorWorld.Teleporters
  alias BezgelorWorld.Zone.{Instance, InstanceSupervisor, PortalPads}

  @character_id 4382

  # Bloodfire Village, Deradune: the Dominion Tanking teleporter (designed spawn at WorldLocation2
  # 50307) and where `/c tp quest 10037` put the owner, 6 units from it.
  @pad {-5629.34, -982.012, -870.078}
  @start {-5634.71, -982.09, -867.04}

  describe "walk_in?/1" do
    test "the training teleporters and the room's way out are walked into" do
      for id <- [71_103, 71_122, 71_123, 71_124, 70_970],
          do: assert(PortalPads.walk_in?(id), "#{id}")
    end

    test "so are Stormtalon's Lair's In and Out portals (rows 13 and 14, types 0 and 2)" do
      for id <- [23_700, 23_701], do: assert(PortalPads.walk_in?(id), "#{id}")
    end

    test "a portal the client clicks, one with an activate spell, and a person are not" do
      # Transport to Fragment Zero (InstancePortal 183, type 1, activate spell 78151); W1319 -
      # Transport to Steady Traveler (portal 15, type 1, spell 30475); M.A.C. the quest giver.
      for id <- [68_961, 23_765, 70_963], do: refute(PortalPads.walk_in?(id), "#{id}")
    end
  end

  describe "lit_rule/1 and lit?/2: the look the client gives a pad" do
    alias BezgelorWorld.Quest.QuestLog

    test "the training teleporters play AP_State0_Idle under their quests' prerequisite, else AP_State2_Idle" do
      # Creature2 modelSequenceIdAnimationPriority00/01 and prerequisiteIdPriority00.
      assert PortalPads.lit_rule(71_123) == [{1118, 38_064}, {1122, 0}]
      assert PortalPads.lit_rule(71_124) == [{1118, 38_063}, {1122, 0}]
      assert PortalPads.lit_rule(71_122) == [{1118, 38_062}, {1122, 0}]
      assert PortalPads.lit_rule(71_103) == [{1118, 38_061}, {1122, 0}]
    end

    test "a portal with no conditional look has no rule (always usable)" do
      for id <- [70_970, 23_700, 23_701], do: assert(PortalPads.lit_rule(id) == nil, "#{id}")
    end

    test "the Exile Healing pad is lit while 10043 or 10072 is accepted, the Tanking pad while 10070 or 10071 is" do
      healing = PortalPads.lit_rule(71_123)
      tanking = PortalPads.lit_rule(71_124)
      with_10043 = QuestLog.new([%{id: 10_043, state: 1, objectives: [0, 0]}])

      assert PortalPads.lit?(healing, with_10043)
      refute PortalPads.lit?(tanking, with_10043)
      refute PortalPads.lit?(healing, QuestLog.new())

      assert PortalPads.lit?(
               tanking,
               QuestLog.new([%{id: 10_071, state: 1, objectives: [0, 0, 0]}])
             )

      # Turned in (the owner, 2026-10-22): both are dim.
      done = QuestLog.new([%{id: 10_043, state: 3, objectives: [1, 4]}])
      refute PortalPads.lit?(healing, done)
      refute PortalPads.lit?(tanking, done)
    end

    test "nil (no rule) is always lit" do
      assert PortalPads.lit?(nil, QuestLog.new())
    end
  end

  describe "radius_of/1: the centre of each pad, half its unit's hit radius" do
    test "the Combat Training teleporters (hit radius 2.0) fire within 1.0; Stormtalon's Lair (1.0) within 0.5" do
      assert PortalPads.radius_of(71_123) == 1.0
      assert PortalPads.radius_of(71_103) == 1.0
      assert PortalPads.radius_of(70_970) == 1.0
      assert PortalPads.radius_of(23_700) == 0.5
    end
  end

  test "Teleporters.step/4 takes the trigger's radius" do
    pad = %{id: 1, position: {0.0, 0.0, 0.0}}
    {nil, armed} = Teleporters.step([pad], {10.0, 0.0, 0.0}, nil, 3.0)
    assert {nil, _} = Teleporters.step([pad], {3.5, 0.0, 0.0}, armed, 3.0)
    assert {%{id: 1}, _} = Teleporters.step([pad], {2.5, 0.0, 0.0}, armed, 3.0)
  end

  describe "in Deradune" do
    setup do
      instance_id = 900 + rem(System.unique_integer([:positive]), 90_000)
      zone = {22, instance_id}
      {:ok, _} = InstanceSupervisor.start_instance(22, instance_id, %{id: 22, name: "Deradune"})
      MemoryStore.reset(@character_id)

      on_exit(fn ->
        InstanceSupervisor.stop_instance(22, instance_id)
        MemoryStore.reset(@character_id)
      end)

      wait_until(fn -> pad_unit(zone) != nil end)
      {:ok, zone: zone, pad: pad_unit(zone)}
    end

    test "with 10037 taken, walking beside the teleporter does nothing and stepping onto it uses it",
         %{zone: zone, pad: pad} do
      seed_10037()
      guid = enter(zone, @start)

      Instance.player_moved(zone, guid, {-5631.5, -982.0, -865.0}, nil)
      Instance.player_moved(zone, guid, {-5626.0, -982.0, -866.5}, nil)
      refute_receive {:use_portal, _}, 300

      Instance.player_moved(zone, guid, @pad, nil)
      assert_receive {:use_portal, ^pad}, 2_000

      # Standing on it, it does not fire again; off and on again, it does.
      Instance.player_moved(zone, guid, {-5629.0, -982.0, -870.5}, nil)
      refute_receive {:use_portal, _}, 300
      Instance.player_moved(zone, guid, @start, nil)
      Instance.player_moved(zone, guid, @pad, nil)
      assert_receive {:use_portal, ^pad}, 2_000
    end

    test "standing at the edge (the pad's hit radius, 2 units) does not fire; near the centre does",
         %{zone: zone, pad: pad} do
      seed_10037()
      guid = enter(zone, @start)
      {px, py, pz} = @pad

      Instance.player_moved(zone, guid, {-5631.5, -982.0, -865.0}, nil)
      Instance.player_moved(zone, guid, {px + 2.0, py, pz}, nil)
      refute_receive {:use_portal, _}, 300

      Instance.player_moved(zone, guid, {px + 0.5, py, pz}, nil)
      assert_receive {:use_portal, ^pad}, 2_000
    end

    test "without 10037 the teleporter is not in view and does not fire", %{zone: zone} do
      guid = enter(zone, @start)
      Instance.player_moved(zone, guid, {-5631.5, -982.0, -865.0}, nil)
      Instance.player_moved(zone, guid, @pad, nil)
      refute_receive {:use_portal, _}, 500
    end

    test "a player who arrives on it is not sent through", %{zone: zone} do
      seed_10037()
      guid = enter(zone, @pad)
      Instance.player_moved(zone, guid, {-5629.0, -982.0, -870.5}, nil)
      refute_receive {:use_portal, _}, 500
    end
  end

  # Tremor Ridge, Algoroc: the Exile Healing (71123) and Tanking (71124) teleporters, 9.5 units
  # apart, and a spot 6 units from both (owner, 2026-10-22: Graoxa Sandsmasher, an Exile Medic,
  # turned in 10043 and walked onto the dim Tanking teleporter, and it took them in).
  @healing_pad {3718.261, -1022.48, -4639.043}
  @tanking_pad {3727.801, -1022.485, -4638.762}
  @between {3723.0, -1022.4, -4633.0}
  @aside {3723.0, -1022.4, -4632.0}

  describe "in Algoroc, a dim pad does not take the player in" do
    setup do
      instance_id = 900 + rem(System.unique_integer([:positive]), 90_000)
      zone = {51, instance_id}
      {:ok, _} = InstanceSupervisor.start_instance(51, instance_id, %{id: 51, name: "Algoroc"})
      MemoryStore.reset(@character_id)

      on_exit(fn ->
        InstanceSupervisor.stop_instance(51, instance_id)
        MemoryStore.reset(@character_id)
      end)

      wait_until(fn ->
        unit_at(zone, 71_123, @healing_pad) && unit_at(zone, 71_124, @tanking_pad)
      end)

      {:ok,
       zone: zone,
       healing: unit_at(zone, 71_123, @healing_pad),
       tanking: unit_at(zone, 71_124, @tanking_pad)}
    end

    test "with 10043 accepted the lit Healing pad takes the player, the dim Tanking pad does not",
         %{zone: zone, healing: healing} do
      seed(10_043, 1, [0, 0])
      guid = enter(zone, @between, faction: 167, class: 4)
      # The first move after entering only arms the pads (Teleporters.step/4).
      Instance.player_moved(zone, guid, @aside, nil)

      Instance.player_moved(zone, guid, @tanking_pad, nil)
      refute_receive {:use_portal, _}, 500

      Instance.player_moved(zone, guid, @between, nil)
      Instance.player_moved(zone, guid, @healing_pad, nil)
      assert_receive {:use_portal, ^healing}, 2_000
    end

    test "with 10043 turned in, neither pad takes the player", %{zone: zone} do
      seed(10_043, 3, [1, 4])
      guid = enter(zone, @between, faction: 167, class: 4)
      # The first move after entering only arms the pads (Teleporters.step/4).
      Instance.player_moved(zone, guid, @aside, nil)

      Instance.player_moved(zone, guid, @tanking_pad, nil)
      refute_receive {:use_portal, _}, 500
      Instance.player_moved(zone, guid, @between, nil)
      Instance.player_moved(zone, guid, @healing_pad, nil)
      refute_receive {:use_portal, _}, 500
    end

    test "with the Tanking quest 10070 accepted the Tanking pad takes the player", %{
      zone: zone,
      tanking: tanking
    } do
      seed(10_070, 1, [0, 0, 0])
      guid = enter(zone, @between, faction: 167, class: 1)
      Instance.player_moved(zone, guid, @aside, nil)

      Instance.player_moved(zone, guid, @tanking_pad, nil)
      assert_receive {:use_portal, ^tanking}, 2_000
    end
  end

  defp unit_at(zone, creature_id, position) do
    zone
    |> Instance.creatures_in_range(position, 3.0, true)
    |> Enum.find_value(&(&1.entity.creature_id == creature_id && &1.entity.guid))
  end

  defp seed(quest_id, state, objectives),
    do:
      MemoryStore.save_quest(@character_id, %{
        id: quest_id,
        state: state,
        flags: 2,
        objectives: objectives,
        reset: nil
      })

  defp pad_unit(zone) do
    zone
    |> Instance.creatures_in_range(@pad, 5.0, true)
    |> Enum.find_value(&(&1.entity.creature_id == 71_103 && &1.entity.guid))
  end

  defp wait_until(fun, tries \\ 100) do
    cond do
      fun.() ->
        :ok

      tries == 0 ->
        flunk("timed out")

      true ->
        Process.sleep(50)
        wait_until(fun, tries - 1)
    end
  end

  defp seed_10037,
    do:
      MemoryStore.save_quest(@character_id, %{
        id: 10_037,
        state: 1,
        flags: 2,
        objectives: [0, 0, 0],
        reset: nil
      })

  # The test process is the player's connection: it receives `{:use_portal, unit}`.
  defp enter(zone, position, opts \\ []) do
    player = %Entity{
      guid: EntityId.player(@character_id),
      type: :player,
      name: "Zala",
      level: 13,
      position: position,
      rotation: {0.0, 0.0, 0.0},
      health: 2000,
      max_health: 2000
    }

    faction = Keyword.get(opts, :faction, 166)

    character = %{
      id: @character_id,
      class: Keyword.get(opts, :class, 5),
      race: if(faction == 167, do: 1, else: 5),
      level: 13,
      total_xp: 30_000,
      faction_id: faction,
      name: "Zala"
    }

    :ok = Instance.enter(zone, player, character, self())
    EntityId.player(@character_id)
  end
end
