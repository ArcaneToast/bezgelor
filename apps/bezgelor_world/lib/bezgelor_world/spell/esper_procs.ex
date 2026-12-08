defmodule BezgelorWorld.Spell.EsperProcs do
  @moduledoc """
  When the Esper procs whose proc trigger the server fires for no other row happen. No client or
  NexusForever source names the triggers (`BezgelorWorld.Spell.Procs`), so each is read from the
  spell's own tooltip, for that spell alone, and is designed.

    * Psi Charge (51963, put on by the tier 8 Telekinetic Strike and Psychic Frenzy; report 862):
      trigger 27, read as "a spell of the holder landed". Its condition (22150) is three stacks of
      Psi Charge (51964), so it is fired when a stack lands: "at 3 stacks gain an additional Psi
      Point" (text 507478). Switch: `config :bezgelor_world, :psi_charge_point, false`.
    * Mental Overflow (the AMP's 41594; report 386): trigger 10, read as "the holder's cast
      executed". The row names the finishers (spell group 236): "casting a Finisher will consume
      Mental Overflow" (text 364214). Fired after the finisher has paid its Psi Points, so the
      points it gives back are not spent by that cast. Switch:
      `config :bezgelor_world, :mental_overflow_use, false`.
  """

  @doc "Is the proc on the Esper's casts (Mental Overflow's) switched on?"
  @spec cast_procs?() :: boolean()
  def cast_procs?, do: Application.get_env(:bezgelor_world, :mental_overflow_use, true)

  @psi_charge_stack 51_964

  @doc """
  Did a Psi Charge stack just land on the Esper that gave it (`aura` on `target`, from `caster`),
  so that its proc is due?
  """
  @spec psi_charge_landed?(non_neg_integer(), non_neg_integer(), map()) :: boolean()
  def psi_charge_landed?(caster, target, %{spell4_id: @psi_charge_stack}) when caster == target,
    do: Application.get_env(:bezgelor_world, :psi_charge_point, true)

  def psi_charge_landed?(_caster, _target, _aura), do: false
end
