defmodule BezgelorWorld.Spell.Caster do
  @moduledoc """
  One unit's casting state and the cast lifecycle, as pure functions.

  Mirrors NexusForever `Spell` (Cast -> CheckCast -> SpellStart -> after CastTime
  Execute -> cooldown + SpellGo) and the cooldown parts of `SpellManager`. The
  zone instance owns a `Caster` per player and performs the returned actions:

    * `{:to_caster, opcode, payload}` - send to the casting player
    * `{:to_all, opcode, payload}` - send to every player in the zone (including the caster)
    * `{:schedule, delay_ms, cast_id}` - call `execute/5` for `cast_id` after the delay
    * `{:damage, target_guid, amount}` - take `amount` health from a unit (a
      creature, or a player hit by a creature); the zone applies it and tells
      whoever sees it (health update, death)
    * `{:schedule_queued, delay_ms, channel}` - call `cast_queued/4` for that
      global cooldown channel after the delay
    * `{:schedule_threshold, delay_ms, spell4_id}` - call `threshold_expired/3` after the delay
    * `{:apply_aura, target_guid, aura}` - a lasting effect (crowd control,
      property modifier, fluff) lands on a unit for `aura.duration` ms
    * `{:spell_success, spell4_id, target_guids}` - the spell executed, hitting
      those units (besides the caster): quest SpellSuccess objectives
    * `{:quest_advance, target_guid, objective_id, amount}` - a QuestAdvanceObjective
      effect (0x2A) hit a unit: that player's QuestObjective advances
    * `{:summon_mount, player_guid, effect}` - a SummonMount effect: the zone
      summons the player's mount (`BezgelorWorld.Zone.Mounts`), after ServerSpellGo
    * `{:unlock_mount, player_guid, spell4_id}` - an UnlockMount effect: the
      mount spell joins the player's spells

  Threshold (multi-tap) spells, castMethod 6 with a `thresholdTime` and
  Spell4Thresholds rows (e.g. Relentless Strikes 32078 -> 32079 -> 32080): the
  first press casts the spell and opens a window (ServerSpellThresholdStart);
  each further press inside it casts the next row's spell (parented to the
  first) and advances it (ServerSpellThresholdUpdate); after the last row, or
  when the window expires, it closes (ServerSpellThresholdClear with
  ProcessCooldown) and the first spell's cooldown starts. NexusForever has the
  packets but no logic; the flow follows the client's handlers (see
  docs/research/2026-10-10-spell-thresholds.md).

  A player cast blocked only by the global cooldown is queued (one slot per
  global cooldown channel, the latest press wins) and cast when the global
  cooldown ends, instead of being rejected. The client expects this: it sends casts its own check reports as
  Queued (CastResult 0x13D), and with continuous casting it resends a held key
  every ~100 ms. NexusForever rejects them (SpellGlobalCooldown), which the
  client shows as "You can't do that yet".

  All times are monotonic milliseconds supplied by the caller.

  Execution (NexusForever `Spell.Execute`): place the telegraphs, select targets
  (the caster, the primary target, units inside each telegraph), run each
  Spell4Effects row on the targets its TargetFlags select, then send the combat
  logs and ServerSpellGo with the per-target effect results. Handled effects:
  Damage (8) and Proxy (26, the target casts another spell; only the caster can
  cast so far). Other effect types are skipped, as NexusForever skips effects it
  has no handler for.

  Not yet modelled: other threshold cast methods (charge-up, press-hold,
  rapid-tap), channelled casts, ability charges,
  cast prerequisites, crowd-control conditions, creature casters.
  """

  alias BezgelorCore.Telegraph
  alias BezgelorData.Store
  alias BezgelorProtocol.{PacketWriter, Teleport}
  alias BezgelorWorld.Faction
  alias BezgelorWorld.Spell.{DamageCalculator, Prerequisite, Unit, Vital}

  alias BezgelorProtocol.Packets.World.{
    ServerCombatLog,
    ServerSpellCastResult,
    ServerSpellCooldownStart,
    ServerSpellGo,
    ServerSpellInterrupted1,
    ServerSpellThresholdClear,
    ServerSpellThresholdStart,
    ServerSpellThresholdUpdate,
    ServerSpellStart
  }

  # CastResult (NexusForever Game.Static/Spell/CastResult.cs)
  @cast_result_spell_unknown 0x04
  @cast_result_spell_cancelled 0x06
  @cast_result_spell_global_cooldown 0x0E
  @cast_result_spell_cooldown 0x0F
  @cast_result_caster_movement 0x16

  # SpellEffectTargetFlags
  @target_caster 0x01
  @target_primary 0x02
  @target_telegraph 0x04

  # SpellEffectType
  @effect_vital_modifier 0x01
  @effect_damage 0x08
  @effect_proxy 0x1A
  @effect_quest_advance_objective 0x2A
  @effect_teleport 0x41
  @effect_cc_state_set 0x04
  @effect_unit_property_modifier 0x0B
  @effect_fluff 0x11
  @effect_rapid_transport 0x8B
  @effect_summon_mount 0x24
  @effect_unlock_mount 0x7D

  # Lasting effect types kept as auras on their targets.
  @aura_types [@effect_cc_state_set, @effect_unit_property_modifier, @effect_fluff]

  # CombatResult
  @combat_result_avoid 0
  @combat_result_hit 2

  # Units are searched this far beyond a telegraph's own radius (hit radii and
  # the 3D distance used by the creature search).
  @search_margin 20.0

  # Times are monotonic ms, which are usually negative on the BEAM: "no cooldown"
  # is nil / absent, never 0.
  defstruct next_cast_id: 1,
            global_cooldowns: %{},
            cooldowns: %{},
            pending: %{},
            queued: %{},
            thresholds: %{}

  @type t :: %__MODULE__{
          next_cast_id: pos_integer(),
          global_cooldowns: %{channel() => integer()},
          cooldowns: %{non_neg_integer() => integer()},
          pending: %{pos_integer() => map()},
          queued: %{channel() => request()},
          thresholds: %{non_neg_integer() => map()}
        }

  @typedoc "A global cooldown channel (GlobalCooldownEnum)."
  @type channel :: non_neg_integer()

  @type request :: %{
          required(:spell4_base_id) => non_neg_integer(),
          optional(:tier) => pos_integer(),
          optional(:target_id) => non_neg_integer(),
          optional(:client_cast_id) => non_neg_integer()
        }

  @type action ::
          {:to_caster, atom(), binary()}
          | {:to_all, atom(), binary()}
          | {:schedule, non_neg_integer(), pos_integer()}
          | {:damage, non_neg_integer(), non_neg_integer()}
          | {:modify_vital, non_neg_integer(), non_neg_integer(), integer()}
          | {:schedule_queued, non_neg_integer(), channel()}
          | {:schedule_threshold, non_neg_integer(), non_neg_integer()}
          | {:spell_success, non_neg_integer(), [non_neg_integer()]}
          | {:quest_advance, non_neg_integer(), non_neg_integer(), pos_integer()}

  @typedoc """
  How execution sees the world: `units_near.(position, radius)` returns candidate
  units (`BezgelorWorld.Spell.Unit` maps) and `unit.(guid)` one unit or nil.
  `random` (C# `Random.Next` semantics) and `effect_id` let tests fix the
  damage rolls and effect ids.
  """
  @type world :: %{
          optional(:units_near) => (tuple(), float() -> [map()]),
          optional(:unit) => (non_neg_integer() -> map() | nil),
          optional(:random) => (integer(), integer() -> integer()),
          optional(:effect_id) => (-> non_neg_integer())
        }

  @doc "New, idle caster."
  @spec new() :: t()
  def new, do: %__MODULE__{}

  @doc """
  A caster with spell cooldowns carried over from another zone instance
  (`%{spell4_id => remaining_ms}`): NexusForever's SpellManager belongs to the
  player, so cooldowns survive a teleport.
  """
  @spec with_cooldowns(t(), %{non_neg_integer() => non_neg_integer()}, integer()) :: t()
  def with_cooldowns(%__MODULE__{} = caster, remaining, now) do
    cooldowns = for {id, ms} <- remaining, ms > 0, into: caster.cooldowns, do: {id, now + ms}
    %{caster | cooldowns: cooldowns}
  end

  @doc "Spell cooldowns still running at `now`: `%{spell4_id => remaining_ms}`."
  @spec remaining_cooldowns(t(), integer()) :: %{non_neg_integer() => pos_integer()}
  def remaining_cooldowns(%__MODULE__{cooldowns: cooldowns}, now) do
    for {id, until} <- cooldowns, until > now, into: %{}, do: {id, until - now}
  end

  @doc "CastResult codes used by this module."
  def cast_results do
    %{
      spell_unknown: @cast_result_spell_unknown,
      spell_cancelled: @cast_result_spell_cancelled,
      spell_global_cooldown: @cast_result_spell_global_cooldown,
      spell_cooldown: @cast_result_spell_cooldown,
      caster_movement: @cast_result_caster_movement
    }
  end

  @doc """
  Start casting. `unit` is the caster's entity (guid, position, rotation).
  Returns the new state and the actions to perform.
  """
  @spec cast(t(), request(), map(), integer()) :: {t(), [action()]}
  def cast(%__MODULE__{} = caster, request, unit, now) do
    tier = Map.get(request, :tier, 1)
    client_cast_id = Map.get(request, :client_cast_id, 0)

    with {:ok, spell4} <- fetch_spell4(request, tier),
         {:ok, spell4, cast_request, threshold} <- threshold_step(caster, spell4, request, now),
         :ok <- check_cast(caster, spell4, cast_request, unit, now) do
      cast_id = caster.next_cast_id
      {caster, actions} = start(caster, spell4, cast_request, unit, now)
      {caster, threshold_actions} = advance_threshold(caster, threshold, cast_id, now)
      {caster, actions ++ threshold_actions}
    else
      :error ->
        {caster, [cast_result(client_cast_id, 0, @cast_result_spell_unknown)]}

      {:error, @cast_result_spell_global_cooldown, channel} ->
        queue(caster, channel, request, now)

      {:error, result, spell4_id} ->
        {caster, [cast_result(client_cast_id, spell4_id, result)]}
    end
  end

  @doc """
  A threshold spell's window may have expired: close it (ServerSpellThresholdClear)
  and start the spell's cooldown. Ignored if it was closed or reopened since.
  """
  @spec threshold_expired(t(), non_neg_integer(), integer()) :: {t(), [action()]}
  def threshold_expired(%__MODULE__{} = caster, spell4_id, now) do
    case Map.get(caster.thresholds, spell4_id) do
      %{expires_at: expires_at} = open when expires_at <= now ->
        close_threshold(caster, open, now)

      _ ->
        {caster, []}
    end
  end

  @doc """
  The global cooldown `channel` a queued cast was waiting for has ended: cast it
  (it's queued again if the global cooldown was extended meanwhile).
  """
  @spec cast_queued(t(), channel(), map(), integer()) :: {t(), [action()]}
  def cast_queued(%__MODULE__{} = caster, channel, unit, now) do
    case Map.pop(caster.queued, channel) do
      {nil, _} -> {caster, []}
      {request, queued} -> cast(%{caster | queued: queued}, request, unit, now)
    end
  end

  @doc "When global cooldown `channel` ends (nil if it isn't running)."
  @spec global_cooldown_until(t(), channel()) :: integer() | nil
  def global_cooldown_until(%__MODULE__{} = caster, channel \\ 0),
    do: Map.get(caster.global_cooldowns, channel)

  # -- thresholds ----------------------------------------------------------------

  # What a press of `spell4` casts: with its threshold window open, the next
  # Spell4Thresholds row's spell (parented to it); otherwise the spell itself,
  # opening a window if it's a threshold spell. Returns the threshold step to
  # apply once the cast starts.
  defp threshold_step(caster, spell4, request, now) do
    case Map.get(caster.thresholds, spell4.id) do
      %{expires_at: expires_at, index: index, rows: rows} = open when expires_at > now ->
        row = Enum.at(rows, index)

        case Store.get(:spells, row.spell4IdToCast) do
          {:ok, next} ->
            tap =
              Map.merge(request, %{
                spell4_id: next.id,
                parent_spell4_id: spell4.id,
                root_spell4_id: spell4.id
              })

            {:ok, next, tap, {:advance, open}}

          :error ->
            :error
        end

      _ ->
        case thresholds(spell4) do
          [] -> {:ok, spell4, request, nil}
          rows -> {:ok, spell4, request, {:open, spell4, rows}}
        end
    end
  end

  defp thresholds(%{threshold_time: time} = spell4) when is_integer(time) and time > 0,
    do: Store.get_spell4_thresholds(spell4.id)

  defp thresholds(_spell4), do: []

  defp advance_threshold(caster, nil, _cast_id, _now), do: {caster, []}

  defp advance_threshold(caster, {:open, spell4, rows}, cast_id, now) do
    open = %{
      spell4: spell4,
      rows: rows,
      index: 0,
      expires_at: now + spell4.threshold_time
    }

    {%{caster | thresholds: Map.put(caster.thresholds, spell4.id, open)},
     [
       {:to_caster, :server_spell_threshold_start,
        encode(%ServerSpellThresholdStart{
          spell4_id: spell4.id,
          root_spell4_id: spell4.id,
          server_unique_id: cast_id
        })},
       {:schedule_threshold, spell4.threshold_time, spell4.id}
     ]}
  end

  # The client shows threshold `index + 1` (stage 2 after the first tap).
  defp advance_threshold(caster, {:advance, open}, _cast_id, now) do
    index = open.index + 1

    update =
      {:to_caster, :server_spell_threshold_update,
       encode(%ServerSpellThresholdUpdate{spell4_id: open.spell4.id, current_threshold: index})}

    if index >= length(open.rows) do
      {caster, clear} = close_threshold(caster, open, now)
      {caster, [update | clear]}
    else
      open = %{open | index: index}
      {%{caster | thresholds: Map.put(caster.thresholds, open.spell4.id, open)}, [update]}
    end
  end

  # Close a window: ThresholdClear (ProcessCooldown) and the spell's cooldown,
  # which threshold spells start here rather than on their first execution.
  defp close_threshold(caster, open, now) do
    spell4 = open.spell4
    caster = %{caster | thresholds: Map.delete(caster.thresholds, spell4.id)}

    clear =
      {:to_caster, :server_spell_threshold_clear,
       encode(%ServerSpellThresholdClear{spell4_id: spell4.id, process_cooldown: true})}

    {caster, cooldown_actions} = start_cooldown(caster, spell4, now)
    {caster, [clear | cooldown_actions]}
  end

  defp start_cooldown(caster, %{cooldown: cooldown} = spell4, now)
       when is_integer(cooldown) and cooldown > 0 do
    {%{caster | cooldowns: Map.put(caster.cooldowns, spell4.id, now + cooldown)},
     [
       {:to_caster, :server_spell_cooldown_start,
        encode(%ServerSpellCooldownStart{spell4_id: spell4.id, time_remaining_ms: cooldown})}
     ]}
  end

  defp start_cooldown(caster, _spell4, _now), do: {caster, []}

  # Queue a cast blocked by global cooldown `channel`. Only the first queued
  # cast schedules the wake-up; later presses replace the request.
  defp queue(caster, channel, request, now) do
    actions =
      if Map.has_key?(caster.queued, channel),
        do: [],
        else: [{:schedule_queued, max(caster.global_cooldowns[channel] - now, 0), channel}]

    {%{caster | queued: Map.put(caster.queued, channel, request)}, actions}
  end

  @doc """
  Execute a pending cast whose cast time has elapsed. `unit` is the caster
  (a `BezgelorWorld.Spell.Unit` map, or at least guid, position and rotation);
  `world` supplies the units it can hit.
  """
  @spec execute(t(), pos_integer(), map(), integer(), world()) :: {t(), [action()]}
  def execute(%__MODULE__{} = caster, cast_id, unit, now, world \\ %{}) do
    case Map.pop(caster.pending, cast_id) do
      {nil, _} ->
        # Cancelled or already executed.
        {caster, []}

      {cast, pending} ->
        spell4 = cast.spell4
        caster = %{caster | pending: pending}

        # Threshold spells start their cooldown when their window closes.
        {caster, cooldown_actions} =
          if thresholds(spell4) == [],
            do: start_cooldown(caster, spell4, now),
            else: {caster, []}

        # Player telegraphs are placed at execution, at the caster's current
        # position and facing (NexusForever SelectTargets -> InitialiseTelegraphs).
        telegraphs = telegraphs(spell4, unit)
        targets = select_targets(cast, unit, telegraphs, world)

        params = %{taxi_node: Map.get(cast, :taxi_node)}
        {targets, effect_actions, proxies} = execute_effects(spell4, unit, targets, world, params)

        effect_actions =
          Enum.map(effect_actions, fn
            {:apply_aura, target, aura} -> {:apply_aura, target, Map.put(aura, :cast_id, cast_id)}
            action -> action
          end)

        # Teleports go after ServerSpellGo: NexusForever's TeleportTo only
        # queues the map change, which happens after the cast has finished;
        # so does a summoned mount (added to the map at its next update).
        {teleports, effect_actions} =
          Enum.split_with(effect_actions, &match?({tag, _, _} when tag in [:teleport, :summon_mount], &1))

        # Proxy effects: the caster casts the proxied spell (at the target the
        # proxy hit, if not itself), which runs through the same loop (not
        # user-initiated, parented to this spell).
        {caster, proxy_actions} =
          Enum.reduce(proxies, {caster, []}, fn proxied, {caster, acc} ->
            request =
              proxied
              |> Map.delete(:proxy_effect_id)
              |> Map.merge(%{
                user_initiated: false,
                parent_spell4_id: spell4.id,
                root_spell4_id: root_spell4_id(cast, spell4)
              })

            {caster, actions} = cast(caster, request, unit, now)
            {caster, acc ++ actions}
          end)

        go =
          encode(%ServerSpellGo{
            server_unique_id: cast_id,
            primary_destination: unit.position,
            target_infos: target_infos(targets),
            initial_positions: [initial_position(unit)],
            telegraph_positions: Enum.map(telegraphs, &telegraph_position(&1, unit))
          })

        hit = for t <- targets, t.unit.guid != unit.guid, uniq: true, do: t.unit.guid

        {caster,
         cooldown_actions ++
           effect_actions ++
           [{:to_all, :server_spell_go, go}, {:spell_success, spell4.id, hit}] ++
           teleports ++ proxy_actions}
    end
  end

  @doc """
  The caster moved: cancel casts with a cast time (NexusForever cancels every
  cast with CastTime > 0 on movement, with ServerSpellInterrupted1).
  """
  @spec moved(t()) :: {t(), [action()]}
  def moved(%__MODULE__{} = caster) do
    {cancelled, kept} =
      Enum.split_with(caster.pending, fn {_id, cast} -> cast.spell4.cast_time > 0 end)

    actions =
      Enum.map(cancelled, fn {id, _cast} -> interrupted(id, @cast_result_caster_movement) end)

    {%{caster | pending: Map.new(kept)}, actions}
  end

  @doc """
  The player cancelled a cast (ClientSpellStopCast): NexusForever
  `UnitEntity.CancelSpellCast` cancels it with SpellCancelled. Casts that already
  executed (or don't exist) are ignored.
  """
  @spec stop(t(), non_neg_integer()) :: {t(), [action()]}
  def stop(%__MODULE__{} = caster, cast_id) do
    case Map.pop(caster.pending, cast_id) do
      {nil, _} ->
        {caster, []}

      {_cast, pending} ->
        {%{caster | pending: pending}, [interrupted(cast_id, @cast_result_spell_cancelled)]}
    end
  end

  @doc "Is anything being cast?"
  @spec casting?(t()) :: boolean()
  def casting?(%__MODULE__{pending: pending}), do: map_size(pending) > 0

  # NexusForever Spell.CheckCast (cooldown and global cooldown parts), plus the
  # caster's vital requirements (Spell4 casterInnateRequirement, which
  # NexusForever doesn't check). Vitals come before the global cooldown so a
  # cast that can't be afforded isn't queued.
  defp check_cast(caster, spell4, request, unit, now) do
    requirements = Map.get(spell4, :caster_innate_requirements, [])

    with false <- active?(Map.get(caster.cooldowns, spell4.id), now),
         :ok <- Vital.check_requirements(unit, requirements) do
      check_global_cooldown(caster, spell4, request, now)
    else
      true -> {:error, @cast_result_spell_cooldown, spell4.id}
      {:error, vital} -> {:error, Vital.cast_result(vital), spell4.id}
    end
  end

  # A global cooldown block reports its channel (the cast is queued on it).
  # Unlike NexusForever, casts proxied by another spell aren't blocked: the
  # global cooldown belongs to the cast the player started (the Warrior
  # auto-attack, paced by its own channel, proxies Relentless Strikes, which is
  # paced by the abilities' channel).
  defp check_global_cooldown(caster, spell4, request, now) do
    channel = blocking_channel(spell4)

    if user_initiated?(request) and channel != nil and
         active?(Map.get(caster.global_cooldowns, channel), now),
       do: {:error, @cast_result_spell_global_cooldown, channel},
       else: :ok
  end

  # GlobalCooldownEnum ("this isn't entirely correct, research
  # GlobalCooldownEnum", NexusForever, which only applies enum 0). Read from
  # the tables: 0 is the abilities' shared global cooldown; 2 is a channel of
  # its own, used by every class's auto-attack (spell4IdAttackPrimary00, e.g.
  # Sword Strike 55543 with a 1000 ms "global" cooldown: the unarmed punch
  # it replaces is literally "Punch - 1 Sec GCD", enum 0) and by quest items
  # and portals. Its own channel paces the auto-attack, which the client
  # resends about every 380 ms while the button is held, without blocking
  # abilities. Enums 1 and 3 aren't blocked (NexusForever).
  @gcd_abilities 0
  @gcd_own 2

  defp blocking_channel(%{global_cooldown_enum: @gcd_own}), do: @gcd_own
  defp blocking_channel(%{global_cooldown_enum: @gcd_abilities}), do: @gcd_abilities
  defp blocking_channel(_spell4), do: nil

  # The channel a cast's global cooldown starts on.
  defp starting_channel(%{global_cooldown_enum: @gcd_own}), do: @gcd_own
  defp starting_channel(_spell4), do: @gcd_abilities

  defp start(caster, spell4, request, unit, now) do
    cast_id = caster.next_cast_id

    global_cooldown =
      case user_initiated?(request) && Store.get_spell_cooldown_time(spell4.global_cooldown_id) do
        ms when is_integer(ms) and ms > 0 -> ms
        _ -> 0
      end

    cast = %{
      spell4: spell4,
      client_cast_id: Map.get(request, :client_cast_id, 0),
      target_id: Map.get(request, :target_id, 0),
      root_spell4_id: Map.get(request, :root_spell4_id, 0),
      # SpellParameters.TaxiNode (Rapid Transport), for the RapidTransport effect.
      taxi_node: Map.get(request, :taxi_node),
      started_at: now
    }

    channel = starting_channel(spell4)

    global_cooldowns =
      if global_cooldown > 0,
        do:
          Map.put(
            caster.global_cooldowns,
            channel,
            later(Map.get(caster.global_cooldowns, channel), now + global_cooldown)
          ),
        else: caster.global_cooldowns

    caster = %{
      caster
      | next_cast_id: cast_id + 1,
        global_cooldowns: global_cooldowns,
        pending: Map.put(caster.pending, cast_id, cast)
    }

    start_packet =
      encode(%ServerSpellStart{
        server_unique_id: cast_id,
        spell4_id: spell4.id,
        root_spell4_id: Map.get(request, :root_spell4_id, 0),
        parent_spell4_id: Map.get(request, :parent_spell4_id, 0),
        caster_id: unit.guid,
        # NexusForever sends the caster as primary target for player casts; a
        # creature's attack names its victim (the client animates it at them).
        primary_target_id: primary_target(unit, request),
        field_position: unit.position,
        yaw: yaw(unit),
        initial_positions: [initial_position(unit)],
        user_initiated_spell_cast: user_initiated?(request)
      })

    {caster,
     [
       {:to_all, :server_spell_start, start_packet},
       {:schedule, spell4.cast_time + effect_delay(spell4), cast_id}
     ]}
  end

  # Spell4Effects delayTime: the effects land that long after the cast goes off
  # (Kick 166 ms, Relentless Strikes' strike 266 ms), when the animation's blow
  # connects. NexusForever ignores it, so damage showed at the start of the
  # swing (2026-10-10 client test). Execution, and with it ServerSpellGo and
  # the effects, waits for the earliest effect's delay; effects with later
  # delays aren't staggered further.
  defp effect_delay(spell4) do
    spell4.id
    |> Store.get_spell4_effects()
    |> Enum.map(&(Map.get(&1, :delayTime) || 0))
    |> Enum.min(fn -> 0 end)
  end

  defp primary_target(%{type: :creature}, %{target_id: target}) when is_integer(target) and target > 0,
    do: target

  defp primary_target(unit, _request), do: unit.guid

  defp fetch_spell4(%{spell4_id: id}, _tier), do: Store.get(:spells, id)
  defp fetch_spell4(request, tier), do: Store.get_spell4_for_tier(request.spell4_base_id, tier)

  defp active?(until, now), do: is_integer(until) and until > now

  defp user_initiated?(request), do: Map.get(request, :user_initiated, true)

  defp root_spell4_id(%{root_spell4_id: root}, _spell4) when is_integer(root) and root > 0,
    do: root

  defp root_spell4_id(_cast, spell4), do: spell4.id

  # -- targets and effects (NexusForever SelectTargets / ExecuteEffects) --------

  # Targets in selection order: %{flags, unit, effects: []}. A unit inside two
  # telegraphs is selected twice, as in NexusForever.
  defp select_targets(cast, unit, telegraphs, world) do
    primary =
      with id when is_integer(id) and id != 0 <- cast.target_id,
           false <- id == unit.guid,
           lookup when is_function(lookup, 1) <- Map.get(world, :unit),
           %{} = target <- lookup.(id) do
        [target(@target_primary, target)]
      else
        _ -> []
      end

    telegraphed =
      for t <- telegraphs,
          candidate <- units_near(world, t.position, Telegraph.search_radius(t) + @search_margin),
          candidate.guid != unit.guid,
          Telegraph.inside?(t, candidate.position, Map.get(candidate, :hit_radius, 1.0)),
          do: target(@target_telegraph, candidate)

    [target(@target_caster, unit) | primary] ++ telegraphed
  end

  defp target(flags, unit), do: %{flags: flags, unit: unit, effects: []}

  defp units_near(world, position, radius) do
    case Map.get(world, :units_near) do
      fun when is_function(fun, 2) -> fun.(position, radius)
      _ -> []
    end
  end

  # Run every effect row on its targets. Returns the targets with their effect
  # results, the actions (combat logs, damage) and the spells proxied to the caster.
  defp execute_effects(spell4, caster_unit, targets, world, params) do
    random = Map.get(world, :random)
    calc_opts = if random, do: [random: random], else: []

    spell4.id
    |> Store.get_spell4_effects()
    |> Enum.reduce({targets, [], []}, fn effect, {targets, actions, proxies} ->
      flags = Map.get(effect, :targetFlags, 0)
      type = Map.get(effect, :effectType, 0)

      cond do
        type in [@effect_teleport, @effect_rapid_transport] ->
          effect_id = next_effect_id(world)

          targets
          |> Enum.with_index()
          |> Enum.reduce({targets, actions, proxies}, fn {t, index}, acc ->
            if Bitwise.band(t.flags, flags) != 0,
              do: apply_travel_effect(type, effect, effect_id, t, index, params, acc),
              else: acc
          end)

        type in [@effect_summon_mount, @effect_unlock_mount] ->
          effect_id = next_effect_id(world)

          targets
          |> Enum.with_index()
          |> Enum.reduce({targets, actions, proxies}, fn {t, index}, acc ->
            if Bitwise.band(t.flags, flags) != 0,
              do: apply_mount_effect(type, effect, effect_id, t, index, spell4, acc),
              else: acc
          end)

        # Lasting effects (auras): crowd control, property modifiers and fluff
        # with a duration land on their targets for that long (see
        # `{:apply_aura, ...}`).
        type in @aura_types and (Map.get(effect, :durationTime) || 0) > 0 and
            Prerequisite.met?(Map.get(effect, :prerequisiteIdCasterApply, 0), caster_unit) ->
          effect_id = next_effect_id(world)

          targets
          |> Enum.with_index()
          |> Enum.reduce({targets, actions, proxies}, fn {t, index}, acc ->
            if Bitwise.band(t.flags, flags) != 0,
              do: apply_aura(type, effect, effect_id, t, index, spell4, caster_unit, acc),
              else: acc
          end)

        # QuestAdvanceObjective (NexusForever has no handler): dataBits00 the
        # QuestObjective, dataBits02 the amount, for each player it hits.
        type == @effect_quest_advance_objective and
            Prerequisite.met?(Map.get(effect, :prerequisiteIdCasterApply, 0), caster_unit) ->
          objective = Map.get(effect, :dataBits00, 0)
          amount = max(Map.get(effect, :dataBits02, 1), 1)

          advances =
            for t <- targets, Bitwise.band(t.flags, flags) != 0 and objective != 0,
                do: {:quest_advance, t.unit.guid, objective, amount}

          {targets, actions ++ advances, proxies}

        # Effects gated on the caster (e.g. the Warrior auto-attack's proxies)
        # only run when it meets their prerequisite.
        type in [@effect_vital_modifier, @effect_damage, @effect_proxy] and
            Prerequisite.met?(Map.get(effect, :prerequisiteIdCasterApply, 0), caster_unit) ->
          effect_id = next_effect_id(world)

          targets
          |> Enum.with_index()
          |> Enum.reduce({targets, actions, proxies}, fn {t, index}, acc ->
            if Bitwise.band(t.flags, flags) != 0,
              do:
                apply_effect(
                  type,
                  effect,
                  effect_id,
                  t,
                  index,
                  spell4,
                  caster_unit,
                  calc_opts,
                  acc
                ),
              else: acc
          end)

        true ->
          {targets, actions, proxies}
      end
    end)
  end

  # Lasting effects. Crowd control lands only on units the caster can attack
  # (Kick's Knockdown hits the creatures in its telegraph, not friends);
  # property modifiers and fluff on whatever the effect targets. The target's
  # SpellGo entry carries the duration (TimeRemaining), which the client shows
  # as a buff or debuff; the zone keeps the aura (`{:apply_aura, target, aura}`)
  # until it expires. The cast id is filled in by execute/5.
  defp apply_aura(type, effect, effect_id, t, index, spell4, caster_unit, acc) do
    {targets, actions, proxies} = acc
    duration = Map.get(effect, :durationTime) || 0

    if type == @effect_cc_state_set and not can_damage?(t.unit, caster_unit) do
      acc
    else
      info = %{entry: effect, effect_unique_id: effect_id, time_remaining: duration}
      targets = List.replace_at(targets, index, %{t | effects: t.effects ++ [info]})

      aura = %{
        effect_unique_id: effect_id,
        effect_id: effect.id,
        spell4_id: spell4.id,
        type: type,
        cc_state: if(type == @effect_cc_state_set, do: Map.get(effect, :dataBits00, 0)),
        modifier:
          if(type == @effect_unit_property_modifier,
            do: BezgelorWorld.Spell.PropertyModifiers.from_effect(effect)
          ),
        caster_guid: caster_unit.guid,
        duration: duration
      }

      {targets, actions ++ [{:apply_aura, t.unit.guid, aura}], proxies}
    end
  end

  # Teleport (dataBits00 = WorldLocation2, facing unchanged) and RapidTransport
  # (the cast's TaxiNode -> its WorldLocation2, facing as the entry) on a player
  # target: NexusForever SpellEffectHandler.HandleEffectTeleport /
  # HandleEffectRapidTransport call Player.TeleportTo; the zone has the
  # target's connection do it (`{:teleport, guid, location}`). NexusForever's
  # RapidTransport builds the facing quaternion from Facing0 twice (always yaw
  # 0 for these entries); the entry's real facing is used here.
  defp apply_travel_effect(type, effect, effect_id, t, index, params, acc) do
    {targets, actions, proxies} = acc

    location =
      case type do
        @effect_teleport ->
          with {:ok, location} <- Teleport.world_location(Map.get(effect, :dataBits00, 0)),
               do: {:ok, %{location | rotation: nil}}

        @effect_rapid_transport ->
          with node_id when is_integer(node_id) <- params[:taxi_node],
               {:ok, node} <- Store.get_taxi_node(node_id),
               do: Teleport.world_location(node.worldLocation2Id)
      end

    case {Map.get(t.unit, :type), location} do
      {:player, {:ok, location}} ->
        info = %{entry: effect, effect_unique_id: effect_id}
        targets = List.replace_at(targets, index, %{t | effects: t.effects ++ [info]})
        {targets, actions ++ [{:teleport, t.unit.guid, location}], proxies}

      _ ->
        acc
    end
  end

  # SummonMount (NexusForever HandleEffectSummonMount: dataBits00 Creature2,
  # dataBits01 UnitVehicle, dataBits04 the pilot's ItemDisplay) and UnlockMount
  # (HandleEffectUnlockMount: dataBits00 the mount's Spell4) on a player: the
  # zone summons the mount (`{:summon_mount, guid, effect}`) or adds the mount
  # spell to the player's spells (`{:unlock_mount, guid, spell4_id}`).
  defp apply_mount_effect(type, effect, effect_id, t, index, spell4, acc) do
    {targets, actions, proxies} = acc

    if Map.get(t.unit, :type) == :player do
      info = %{entry: effect, effect_unique_id: effect_id}
      targets = List.replace_at(targets, index, %{t | effects: t.effects ++ [info]})

      action =
        case type do
          @effect_summon_mount ->
            {:summon_mount, t.unit.guid,
             %{
               spell4_id: spell4.id,
               creature_id: Map.get(effect, :dataBits00, 0),
               vehicle_id: Map.get(effect, :dataBits01, 0),
               item_display_id: Map.get(effect, :dataBits04, 0)
             }}

          @effect_unlock_mount ->
            {:unlock_mount, t.unit.guid, Map.get(effect, :dataBits00, 0)}
        end

      {targets, actions ++ [action], proxies}
    else
      acc
    end
  end

  # A proxy makes the caster cast another spell (NexusForever has the *target*
  # cast it; the tables disagree: spells proxied from telegraph targets put
  # their effects on the primary target or the caster, as Relentless Strikes'
  # hit does with its Kinetic Energy grant, Vital on the caster). On a target
  # other than the caster, that target is the proxied cast's primary target.
  #
  # dataBits04 caps the proxied casts per execution (1, or 0xFFFFFFFF for one
  # per target) and dataBits06 is a caster prerequisite (all 470 non-zero
  # values are Prerequisite ids).
  defp apply_effect(@effect_proxy, effect, effect_id, t, index, _spell4, caster_unit, _opts, acc) do
    {targets, actions, proxies} = acc
    info = %{entry: effect, effect_unique_id: effect_id, proxy: true}
    targets = List.replace_at(targets, index, %{t | effects: t.effects ++ [info]})

    fired = Enum.count(proxies, &(&1.proxy_effect_id == effect_id))

    proxies =
      if fired < proxy_limit(effect) and
           Prerequisite.met?(Map.get(effect, :dataBits06, 0), caster_unit) do
        target = if t.unit.guid == caster_unit.guid, do: %{}, else: %{target_id: t.unit.guid}

        proxies ++
          [effect |> proxied_spell() |> Map.merge(target) |> Map.put(:proxy_effect_id, effect_id)]
      else
        proxies
      end

    {targets, actions, proxies}
  end

  # VitalModifier: change the target's Vital dataBits00 by dataBits01 (signed).
  # The zone applies it (players only) and tells the client the new value.
  defp apply_effect(
         @effect_vital_modifier,
         effect,
         effect_id,
         t,
         index,
         _spell4,
         _caster,
         _opts,
         acc
       ) do
    {targets, actions, proxies} = acc
    info = %{entry: effect, effect_unique_id: effect_id}
    targets = List.replace_at(targets, index, %{t | effects: t.effects ++ [info]})

    action =
      {:modify_vital, t.unit.guid, Map.get(effect, :dataBits00, 0),
       Vital.signed(Map.get(effect, :dataBits01, 0))}

    {targets, actions ++ [action], proxies}
  end

  # Damage over time (a tickTime and a duration): an aura on the target that
  # deals the effect's damage every tick for the duration (`periodic_tick/3`,
  # driven by the zone). The SpellGo entry shows it as a debuff.
  defp apply_effect(@effect_damage, effect, effect_id, t, index, spell4, caster_unit, _opts, acc)
       when is_map_key(effect, :tickTime) and
              :erlang.map_get(:tickTime, effect) > 0 and
              is_map_key(effect, :durationTime) and
              :erlang.map_get(:durationTime, effect) > 0 do
    {targets, actions, proxies} = acc

    if can_damage?(t.unit, caster_unit) do
      info = %{entry: effect, effect_unique_id: effect_id, time_remaining: effect.durationTime}
      targets = List.replace_at(targets, index, %{t | effects: t.effects ++ [info]})

      aura = %{
        effect_unique_id: effect_id,
        effect_id: effect.id,
        spell4_id: spell4.id,
        type: @effect_damage,
        cc_state: nil,
        caster_guid: caster_unit.guid,
        duration: effect.durationTime,
        periodic: %{effect: effect, spell4: spell4, caster: attacker(caster_unit), tick_ms: effect.tickTime}
      }

      {targets, actions ++ [{:apply_aura, t.unit.guid, aura}], proxies}
    else
      acc
    end
  end

  defp apply_effect(@effect_damage, effect, effect_id, t, index, spell4, caster_unit, opts, acc) do
    {targets, actions, proxies} = acc
    victim = current_unit(targets, t.unit)
    info = %{entry: effect, effect_unique_id: effect_id}

    {info, new_actions} =
      if can_damage?(victim, caster_unit) do
        damage_target(victim, caster_unit, effect, spell4, info, opts)
      else
        {info, []}
      end

    targets = List.replace_at(targets, index, %{t | effects: t.effects ++ [info]})
    targets = track_health(targets, victim.guid, Map.get(info, :damage))
    {targets, actions ++ new_actions, proxies}
  end

  # dataBits00 is the Spell4 to cast, or with dataBits08 = 1 a Spell4Base cast at
  # the caster's tier (the Warrior auto-attack proxies Relentless Strikes, base
  # 18309, this way; read as a Spell4 id, 18309 is an unrelated Brawler stun).
  defp proxy_limit(effect) do
    case Map.get(effect, :dataBits04, 0) do
      n when is_integer(n) and n > 0 and n < 0xFFFF_FFFF -> n
      _ -> :infinity
    end
  end

  defp proxied_spell(effect) do
    case Map.get(effect, :dataBits08, 0) do
      1 -> %{spell4_base_id: Map.get(effect, :dataBits00, 0), tier: 1}
      _ -> %{spell4_id: Map.get(effect, :dataBits00, 0)}
    end
  end

  # NexusForever HandleEffectDamage: target.CanAttack(caster). Players can't be
  # attacked by players (no PvP yet, as in NexusForever Player.CanAttack).
  defp can_damage?(victim, caster_unit) do
    Unit.attackable?(victim) and victim.alive? and victim.health > 0 and
      not (Map.get(victim, :type) == :player and Map.get(caster_unit, :type) == :player) and
      Faction.can_attack?(victim.faction, Map.get(caster_unit, :faction, 166))
  end

  defp damage_target(victim, caster_unit, effect, spell4, info, opts) do
    cast_data = fn result ->
      %{
        caster_id: caster_unit.guid,
        target_id: victim.guid,
        spell4_id: spell4.id,
        combat_result: result
      }
    end

    case DamageCalculator.calculate(attacker(caster_unit), victim, effect, opts) do
      :deflect ->
        log =
          encode(%ServerCombatLog{
            entry: {:deflect, %{multi_hit: false, cast_data: cast_data.(@combat_result_avoid)}}
          })

        {Map.put(info, :dropped, true), [{:to_all, :server_combat_log, log}]}

      {:hit, d} ->
        dealt = min(d.adjusted_damage, victim.health)
        killed = d.adjusted_damage >= victim.health

        d =
          Map.merge(d, %{
            overkill_amount: d.adjusted_damage - dealt,
            killed_target: killed
          })

        log =
          encode(%ServerCombatLog{
            entry:
              {:damage,
               %{
                 mitigated_damage: d.adjusted_damage,
                 raw_damage: d.raw_damage,
                 shield: d.shield_absorb_amount,
                 absorption: d.absorbed_amount,
                 overkill: d.overkill_amount,
                 glance: d.glance_amount,
                 killed: killed,
                 damage_type: d.damage_type,
                 effect_type: @effect_damage,
                 cast_data: cast_data.(d.combat_result)
               }}
          })

        {Map.put(info, :damage, d),
         [{:to_all, :server_combat_log, log}, {:damage, victim.guid, dealt}]}
    end
  end

  @doc """
  One tick of a damage-over-time aura on `victim` (a unit map): the combat log
  and `{:damage, guid, amount}` actions, from the caster as it was when the
  aura landed.
  """
  @spec periodic_tick(map(), map(), keyword()) :: [action()]
  def periodic_tick(%{periodic: p} = aura, victim, opts \\ []) do
    if victim.alive? and victim.health > 0 do
      info = %{entry: p.effect, effect_unique_id: aura.effect_unique_id}
      {_info, actions} = damage_target(victim, p.caster, p.effect, p.spell4, info, opts)
      actions
    else
      []
    end
  end

  defp attacker(unit) do
    Map.merge(
      %{level: 1, health: 0, max_health: 0, shield: 0, max_shield: 0, properties: %{}},
      unit
    )
  end

  # The latest health of a unit hit earlier in this execution.
  defp current_unit(targets, unit) do
    Enum.find_value(targets, unit, fn t ->
      if t.unit.guid == unit.guid and Map.has_key?(t.unit, :health_after), do: t.unit
    end)
    |> case do
      %{health_after: h} = u -> %{u | health: h}
      u -> u
    end
  end

  defp track_health(targets, _guid, nil), do: targets

  defp track_health(targets, guid, damage) do
    Enum.map(targets, fn t ->
      if t.unit.guid == guid do
        health = Map.get(t.unit, :health_after, t.unit.health)
        %{t | unit: Map.put(t.unit, :health_after, max(health - damage.adjusted_damage, 0))}
      else
        t
      end
    end)
  end

  # NexusForever SendSpellGo: targets with effects; targets whose every effect
  # was dropped (deflected) are left out; proxy effects aren't listed.
  defp target_infos(targets) do
    targets
    |> Enum.filter(fn t ->
      t.effects != [] and Enum.any?(t.effects, &(not Map.get(&1, :dropped, false)))
    end)
    |> Enum.map(fn t ->
      %{
        unit_id: t.unit.guid,
        target_flags: 1,
        instance_count: 1,
        combat_result: @combat_result_hit,
        effects:
          t.effects
          |> Enum.reject(&(Map.get(&1, :dropped, false) or Map.get(&1, :proxy, false)))
          |> Enum.map(fn e ->
            %{
              spell4_effect_id: e.entry.id,
              effect_unique_id: e.effect_unique_id,
              time_remaining: Map.get(e, :time_remaining, -1),
              damage: Map.get(e, :damage)
            }
          end)
      }
    end)
  end

  # NexusForever GlobalSpellManager.NextEffectId: unique per server.
  defp next_effect_id(%{effect_id: fun}) when is_function(fun, 0), do: fun.()

  defp next_effect_id(_world),
    do: Bitwise.band(System.unique_integer([:positive, :monotonic]), 0xFFFFFFFF)

  defp later(nil, time), do: time
  defp later(current, time), do: max(current, time)

  defp cast_result(client_cast_id, spell4_id, result) do
    {:to_caster, :server_spell_cast_result,
     encode(%ServerSpellCastResult{
       client_spell_cast_unique_id: client_cast_id,
       spell4_id: spell4_id,
       cast_result: result
     })}
  end

  # NexusForever Spell.CancelCast: to the caster only, CasterUnitId left 0.
  defp interrupted(cast_id, result) do
    {:to_caster, :server_spell_interrupted1,
     encode(%ServerSpellInterrupted1{
       server_unique_id: cast_id,
       cast_result: result,
       cancel_cast: true
     })}
  end

  defp initial_position(unit), do: %{unit_id: unit.guid, position: unit.position, yaw: yaw(unit)}

  @doc "The spell's telegraphs placed for `unit` (position and yaw), as `BezgelorCore.Telegraph`s."
  @spec telegraphs(map(), map()) :: [BezgelorCore.Telegraph.t()]
  def telegraphs(spell4, unit) do
    spell4.id
    |> Store.get_spell4_telegraphs()
    |> Enum.map(&BezgelorCore.Telegraph.new(&1, unit.position, yaw(unit)))
  end

  defp telegraph_position(%BezgelorCore.Telegraph{} = t, unit) do
    %{
      telegraph_id: t.telegraph_damage.id,
      attached_unit_id: unit.guid,
      position: t.position,
      yaw: t.yaw
    }
  end

  # Yaw is the first rotation component (as the client sends it in SetRotation).
  defp yaw(%{rotation: {yaw, _, _}}) when is_number(yaw), do: yaw / 1
  defp yaw(_), do: 0.0

  defp encode(%module{} = packet) do
    {:ok, writer} = module.write(packet, PacketWriter.new())
    PacketWriter.to_binary(writer)
  end
end
