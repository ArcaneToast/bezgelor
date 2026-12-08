defmodule BezgelorWorld.Spell.EsperProcs do
  @moduledoc """
  When the Esper procs whose proc trigger the server fires for no other row happen. No client or
  NexusForever source names the triggers (`BezgelorWorld.Spell.Procs`), so each is read from the
  spell's own tooltip, for that spell alone, and is designed.

    * Psi Charge (51963, put on by the tier 8 Telekinetic Strike and Psychic Frenzy; report 862):
      trigger 27, read as "a spell of the holder landed". Its condition (22150) is three stacks of
      Psi Charge (51964), so it is fired when a stack lands: "at 3 stacks gain an additional Psi
      Point" (text 507478). Switch: `config :bezgelor_world, :psi_charge_point, false`.
  """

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
