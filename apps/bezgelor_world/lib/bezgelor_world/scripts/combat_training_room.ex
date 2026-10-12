defmodule BezgelorWorld.Scripts.CombatTrainingRoom do
  @moduledoc """
  The Combat Training Room (world 3406, `combat-training-room.json`): the
  instanced map the four "Support Training" quests of Algoroc send the player
  to (#103). Nothing in the client tables or NexusForever says how the
  training targets behave (the retail scripts are server side), so this is a
  designed script (docs/design/designed-values.md, "Combat Training Room"):

    * arriving in a room counts as entering its WorldZone (4821 Healing, 4819
      Tanking): the EnterZone objectives of the quests;
    * M.A.C. (`BezgelorWorld.Scripts.CombatTrainingRoom.Healing`) stands hurt;
      when he is healed to full, everybody in the room gets credit for the
      healing objectives and he is hurt again;
    * the Holo-Assailants (`...Tanking`) never die: the first hit or threat of
      a player on one credits the taunt objectives, and it forgets its
      attackers 2.5 s later so that it can be taunted again.

  The objectives credited are those of the Support Training quests whose
  TargetGroup holds the creature (`objective_ids/1`).
  """
  use BezgelorWorld.Script, map: 3406, kind: :instanced_map

  require Logger

  # WorldZones: the Healing room and the Tanking room (positive x is Healing).
  @healing_zone 4821
  @tanking_zone 4819
  @enter_zone 17

  @doc """
  The training dummies (M.A.C. of the healing rooms, the Holo-Assailants of the
  tanking rooms). Their objectives are credited by this script alone: talking to
  or pressing F on one doesn't count as healing or taunting it.
  """
  def dummies, do: [70_966, 70_967, 70_968, 70_975, 71_382, 71_386]

  @doc "The Support Training quests."
  def quests, do: [10043, 10072, 10070, 10071]

  @doc """
  QuestObjective ids of the Support Training quests that are about
  `creature_id` (ActivateEntity with a TargetGroup holding it).
  """
  @spec objective_ids(non_neg_integer()) :: [non_neg_integer()]
  def objective_ids(creature_id) do
    groups = BezgelorWorld.Quest.Relations.target_groups(creature_id)

    for quest_id <- quests(),
        {:ok, info} <- [BezgelorWorld.Quest.Info.get(quest_id)],
        o <- info.objectives,
        o.type == 5 and o.target_group in groups,
        do: o.id
  end

  @doc "Credit actions for `players` (unit ids) on the objectives about `creature_id`."
  def credit(players, creature_id) do
    ids = objective_ids(creature_id)

    if players != [] do
      Logger.info("[Instance] Combat Training Room: #{length(players)} player(s) credited for creature #{creature_id} (objectives #{inspect(ids)})")
      :telemetry.execute([:bezgelor, :training_room, :credit], %{count: length(players)}, %{creature_id: creature_id})
    end

    for guid <- players, id <- ids, do: {:advance_objective, guid, id, 1}
  end

  @impl true
  def on_add_to_map(%{type: :player, guid: guid, position: {x, _y, _z}}, _ctx) do
    zone = if x > 0, do: @healing_zone, else: @tanking_zone
    [{:quest_objective, guid, @enter_zone, zone, 1}]
  end

  def on_add_to_map(_entity, _ctx), do: :ok
end

defmodule BezgelorWorld.Scripts.CombatTrainingRoom.Healing do
  @moduledoc """
  M.A.C. of the Healing room (Creature2 70967): hurt to #{25}% of his health,
  checked every second; healed to full, the players within 80 units get the
  healing objectives and he is hurt again.
  """
  use BezgelorWorld.Script, creature: [70_967]

  alias BezgelorWorld.Script.Context
  alias BezgelorWorld.Scripts.CombatTrainingRoom

  @hurt_pct 25
  @check_ms 1_000
  @room_range 80.0

  @impl true
  def on_add_to_map(_ctx) do
    [
      {:set_flags, :self, %{passive: true, stationary: true}},
      {:set_health, :self, {:pct, @hurt_pct}},
      {:timer, :check, @check_ms}
    ]
  end

  @impl true
  def on_timer(:check, _data, ctx) do
    case Context.owner(ctx) do
      %{alive?: true, health_pct: pct, position: position} when pct >= 99.5 ->
        players = for p <- Context.players_in_range(ctx, position, @room_range), do: p.guid

        CombatTrainingRoom.credit(players, 70_967) ++
          [{:set_health, :self, {:pct, @hurt_pct}}, {:timer, :check, @check_ms}]

      _ ->
        [{:timer, :check, @check_ms}]
    end
  end

  def on_timer(_name, _data, _ctx), do: :ok
end

defmodule BezgelorWorld.Scripts.CombatTrainingRoom.Tanking do
  @moduledoc """
  The Holo-Assailants of the Tanking room (Creature2 70975 blue, 71386 red):
  a player's first hit or threat credits the taunt objectives; 2.5 s later the
  assailant forgets its attackers (and is at full health) so that it can be
  taunted again.
  """
  use BezgelorWorld.Script, creature: [70_975, 71_386]

  alias BezgelorWorld.Script.Context
  alias BezgelorWorld.Scripts.CombatTrainingRoom

  @reset_ms 2_500

  @impl true
  def on_add_to_map(_ctx),
    do: {[{:set_flags, :self, %{passive: true, stationary: true}}, {:auto_attack, :self, false}], %{engaged?: false}}

  @impl true
  def on_threat_add(guid, ctx), do: engaged(guid, ctx)

  @impl true
  def on_damaged(attacker, _amount, ctx), do: engaged(attacker, ctx)

  @impl true
  def on_timer(:forget, _data, _ctx), do: {[{:evade, :self}], %{engaged?: false}}
  def on_timer(_name, _data, _ctx), do: :ok

  defp engaged(guid, ctx) do
    state = Context.state(ctx) || %{engaged?: false}

    with false <- state.engaged?,
         %{} <- Context.player(ctx, guid),
         %{creature_id: creature_id} <- Context.owner(ctx) do
      {CombatTrainingRoom.credit([guid], creature_id) ++ [{:timer, :forget, @reset_ms}], %{state | engaged?: true}}
    else
      _ -> :ok
    end
  end
end
