defmodule BezgelorWorld.Spell.Caster do
  @moduledoc """
  One unit's casting state and the cast lifecycle, as pure functions.

  Mirrors NexusForever `Spell` (Cast -> CheckCast -> SpellStart -> after CastTime
  Execute -> cooldown + SpellGo) and the cooldown parts of `SpellManager`. The
  zone instance owns a `Caster` per player and performs the returned actions:

    * `{:to_caster, opcode, payload}` - send to the casting player
    * `{:to_all, opcode, payload}` - send to every player in the zone (including the caster)
    * `{:schedule, delay_ms, cast_id}` - call `execute/4` for `cast_id` after the delay

  All times are monotonic milliseconds supplied by the caller.

  Not yet modelled (later milestones): targets, telegraphs and effects (M4),
  threshold/charge-up and channelled casts, ability charges, prerequisites and
  crowd-control conditions.
  """

  alias BezgelorData.Store
  alias BezgelorProtocol.PacketWriter

  alias BezgelorProtocol.Packets.World.{
    ServerSpellCastResult,
    ServerSpellCooldownStart,
    ServerSpellGo,
    ServerSpellStart
  }

  # CastResult (NexusForever Game.Static/Spell/CastResult.cs)
  @cast_result_spell_unknown 0x04
  @cast_result_spell_cancelled 0x06
  @cast_result_spell_global_cooldown 0x0E
  @cast_result_spell_cooldown 0x0F
  @cast_result_caster_movement 0x16

  # Times are monotonic ms, which are usually negative on the BEAM: "no cooldown"
  # is nil / absent, never 0.
  defstruct next_cast_id: 1, global_cooldown_until: nil, cooldowns: %{}, pending: %{}

  @type t :: %__MODULE__{
          next_cast_id: pos_integer(),
          global_cooldown_until: integer() | nil,
          cooldowns: %{non_neg_integer() => integer()},
          pending: %{pos_integer() => map()}
        }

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

  @doc "New, idle caster."
  @spec new() :: t()
  def new, do: %__MODULE__{}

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

    with {:ok, spell4} <- Store.get_spell4_for_tier(request.spell4_base_id, tier),
         :ok <- check_cast(caster, spell4, now) do
      start(caster, spell4, request, unit, now)
    else
      :error ->
        {caster, [cast_result(client_cast_id, 0, @cast_result_spell_unknown)]}

      {:error, result, spell4_id} ->
        {caster, [cast_result(client_cast_id, spell4_id, result)]}
    end
  end

  @doc "Execute a pending cast whose cast time has elapsed."
  @spec execute(t(), pos_integer(), map(), integer()) :: {t(), [action()]}
  def execute(%__MODULE__{} = caster, cast_id, unit, now) do
    case Map.pop(caster.pending, cast_id) do
      {nil, _} ->
        # Cancelled or already executed.
        {caster, []}

      {cast, pending} ->
        spell4 = cast.spell4
        caster = %{caster | pending: pending}

        {caster, cooldown_actions} =
          if spell4.cooldown > 0 do
            {%{caster | cooldowns: Map.put(caster.cooldowns, spell4.id, now + spell4.cooldown)},
             [
               {:to_caster, :server_spell_cooldown_start,
                encode(%ServerSpellCooldownStart{
                  spell4_id: spell4.id,
                  time_remaining_ms: spell4.cooldown
                })}
             ]}
          else
            {caster, []}
          end

        # Player telegraphs are placed at execution, at the caster's current
        # position and facing (NexusForever SelectTargets -> InitialiseTelegraphs).
        telegraphs = telegraphs(spell4, unit)

        go =
          encode(%ServerSpellGo{
            server_unique_id: cast_id,
            primary_destination: unit.position,
            initial_positions: [initial_position(unit)],
            telegraph_positions: Enum.map(telegraphs, &telegraph_position(&1, unit))
          })

        {caster, cooldown_actions ++ [{:to_all, :server_spell_go, go}]}
    end
  end

  @doc """
  The caster moved: cancel casts with a cast time (NexusForever cancels every
  cast with CastTime > 0 on movement).
  """
  @spec moved(t()) :: {t(), [action()]}
  def moved(%__MODULE__{} = caster) do
    {cancelled, kept} =
      Enum.split_with(caster.pending, fn {_id, cast} -> cast.spell4.cast_time > 0 end)

    actions =
      Enum.map(cancelled, fn {_id, cast} ->
        cast_result(cast.client_cast_id, cast.spell4.id, @cast_result_caster_movement)
      end)

    {%{caster | pending: Map.new(kept)}, actions}
  end

  @doc "Is anything being cast?"
  @spec casting?(t()) :: boolean()
  def casting?(%__MODULE__{pending: pending}), do: map_size(pending) > 0

  # NexusForever Spell.CheckCast (cooldown and global cooldown parts).
  defp check_cast(caster, spell4, now) do
    cond do
      active?(Map.get(caster.cooldowns, spell4.id), now) ->
        {:error, @cast_result_spell_cooldown, spell4.id}

      # "this isn't entirely correct, research GlobalCooldownEnum" (NexusForever):
      # only spells with enum 0 are blocked by the global cooldown.
      spell4.global_cooldown_enum == 0 and active?(caster.global_cooldown_until, now) ->
        {:error, @cast_result_spell_global_cooldown, spell4.id}

      true ->
        :ok
    end
  end

  defp start(caster, spell4, request, unit, now) do
    cast_id = caster.next_cast_id

    global_cooldown =
      case Store.get_spell_cooldown_time(spell4.global_cooldown_id) do
        ms when is_integer(ms) and ms > 0 -> ms
        _ -> 0
      end

    cast = %{
      spell4: spell4,
      client_cast_id: Map.get(request, :client_cast_id, 0),
      target_id: Map.get(request, :target_id, 0),
      started_at: now
    }

    caster = %{
      caster
      | next_cast_id: cast_id + 1,
        global_cooldown_until: later(caster.global_cooldown_until, now + global_cooldown),
        pending: Map.put(caster.pending, cast_id, cast)
    }

    start_packet =
      encode(%ServerSpellStart{
        server_unique_id: cast_id,
        spell4_id: spell4.id,
        caster_id: unit.guid,
        # NexusForever sends the caster as primary target for player casts.
        primary_target_id: unit.guid,
        field_position: unit.position,
        yaw: yaw(unit),
        initial_positions: [initial_position(unit)],
        user_initiated_spell_cast: true
      })

    {caster,
     [{:to_all, :server_spell_start, start_packet}, {:schedule, spell4.cast_time, cast_id}]}
  end

  defp active?(until, now), do: is_integer(until) and until > now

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
