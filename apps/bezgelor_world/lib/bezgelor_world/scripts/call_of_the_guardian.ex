defmodule BezgelorWorld.Scripts.CallOfTheGuardian do
  @moduledoc """
  "Call a Greenbough Guardian in Point Firestorm to destroy Firestorm Flingatron catapults"
  (Greenbough Guardian 6672, QuestObjective 10392, three Firestorm Flingatrons 30840): what a cast
  of the quest's ability, Spell4 34493 "Call of the Guardian", sets off. The spell itself only
  sends a RavelSignal (effect 81, signal 10742) to retail's server script, which we do not have;
  `BezgelorWorld.Quest.ZoneAbilities` puts it on the tracker and the zone hands this script the
  Flingatron the cast is for (the nearest unused one within the ring the Flingatrons wear, 9.95 m).

  What the client tables give (derived):

    * the guardian: Creature2 51696 "Q6672 - Stationary Greenbough Guardian - Witch Giant"
      ("Greenbough Guardian", faction 1021 Greenbough Guardians, level 7, model scale 0.8), whose
      name text (473687) was written with the cast's prerequisite text (473451, "You must be near a
      Catapult in Point Firestorm") and the spell's tooltips (474118-474120, "Calls a Greenbough
      Guardian to destroy Dominion Catapults"), and whose action set 2759 ("Attacks random test")
      swings at random. The quest's other guardian, 30831 (the same Witch Giant, no action set),
      is the earlier one; neither has a spawn, so retail summoned it. (31734, a Taxi, is the
      guardian of the next quest, Q6805.)
    * its smash: Spell4 45917 "Unearthing Smash" ("Q6672 [TELEGRAPH] Witch Giant - Unearthing
      Smash"), a Multiphase spell of three phases (SpellPhase 1000, 466 and 34 ms): the
      melee-telegraph swing on the caster (VisualEffect 27350), then in phase 1, 1466 ms in, the
      ground-dirt explosion on the target (Spell4Visual 13996) with its sound (14001); a Fluff on
      the target and a RavelSignal (21825, "it landed", for retail's script). Range 25 m.
    * the Flingatron's destroyed look is the client's own: Creature2 30840 plays AP_State1_Idle
      (ModelSequence 1120, modelSequenceIdAnimationPriority00) instead of AP_State0_Idle (1118)
      under prerequisite 11343, whose first condition is type 94, the unit's own bit in the
      objective's checklist progress (`BezgelorWorld.Quest.Info.checklist?/1`; the quest achieved
      or completed are the others), and ModelSequenceTransition 1 plays AP_State0_State1 (1109)
      between them. So the use, which sets that Flingatron's bit (its QuestChecklistIdx), is what
      wrecks it on the player's screen, and the wreck stays (a unit the client shows as done is
      not taken from view).

  The sequence (designed where the tables are silent; docs/design/designed-values.md, "Quest
  abilities"):

    1. the cast goes off: the guardian appears beside the Flingatron, 6 m from it and square to
       the player's line to it (so it stands on neither of them), facing it; everyone nearby sees
       it (world phasing is not built);
    2. 1000 ms later it casts Unearthing Smash at the Flingatron;
    3. when the smash lands (its phase 1: the SpellPhase delays up to it, 1466 ms) the use counts
       (`{:use_unit, ...}`: the objective's credit, once per Flingatron, with its checklist bit,
       so the client shows it wrecked);
    4. 2000 ms after that the guardian goes.
  """
  use BezgelorWorld.Script, spell: 34_493

  alias BezgelorData.Store
  alias BezgelorWorld.Script.Context
  alias BezgelorWorld.Scripts.BossKit

  @guardian 51_696
  @smash 45_917
  # The SpellPhase orderIndex of the smash whose visuals land on the target (13996, 14001).
  @impact_phase 1

  # Designed: where the guardian stands (metres from the Flingatron) and the beats of the sequence.
  @stand_off 6.0
  @appear_ms 1_000
  @leave_ms 2_000

  @impl true
  def on_cast(player, _spell4_id, [unit], ctx) when is_integer(unit) do
    with %{position: at} <- Context.creature(ctx, unit),
         %{position: from} <- Context.player(ctx, player) do
      tag = {:guardian, player, unit}
      spot = beside(at, from, @stand_off)
      data = %{player: player, unit: unit, tag: tag}

      [
        {:spawn, @guardian, spot, tag: tag, yaw: BossKit.yaw_toward(spot, at)},
        {:set_flags, {:spawned, tag}, %{passive: true, invulnerable: true, stationary: true}},
        {:auto_attack, {:spawned, tag}, false},
        {:timer, {:smash, tag}, @appear_ms, data}
      ]
    else
      _ -> :ok
    end
  end

  def on_cast(_player, _spell4_id, _targets, _ctx), do: :ok

  @impl true
  def on_timer({:smash, _}, %{tag: tag, unit: unit} = data, _ctx),
    do: [{:cast, {:spawned, tag}, @smash, unit}, {:timer, {:landed, tag}, smash_lands_ms(), data}]

  def on_timer({:landed, _}, %{player: player, unit: unit, tag: tag} = data, _ctx) do
    [
      {:use_unit, player, unit},
      {:log, :debug,
       "[Script] Call of the Guardian: #{player}'s guardian smashed Flingatron #{unit}"},
      {:timer, {:leave, tag}, @leave_ms, data}
    ]
  end

  def on_timer({:leave, _}, %{tag: tag}, _ctx), do: [{:despawn, {:spawned, tag}}]

  def on_timer(_name, _data, _ctx), do: :ok

  @doc """
  Ms from the start of the smash to its impact: the SpellPhase delays of Spell4 #{@smash} up to
  phase #{@impact_phase} (1000 + 466).
  """
  def smash_lands_ms do
    @smash
    |> Store.get_spell_phases()
    |> Enum.filter(&((Map.get(&1, :orderIndex, 0) || 0) <= @impact_phase))
    |> Enum.map(&(Map.get(&1, :phaseDelay, 0) || 0))
    |> Enum.sum()
  end

  # The point `distance` from `at`, square to the line from `at` to `from` (on the ground of `at`).
  defp beside({ax, ay, az}, {fx, _fy, fz}, distance) do
    dx = fx - ax
    dz = fz - az
    length = :math.sqrt(dx * dx + dz * dz)
    {ux, uz} = if length < 0.01, do: {1.0, 0.0}, else: {dx / length, dz / length}
    {ax - uz * distance, ay, az + ux * distance}
  end
end
