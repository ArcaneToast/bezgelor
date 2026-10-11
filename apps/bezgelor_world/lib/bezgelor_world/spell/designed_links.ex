defmodule BezgelorWorld.Spell.DesignedLinks do
  @moduledoc """
  Spells an ability casts that no client table links to, restored from the
  ability's own tooltip. Carbine's server cast these from data the client
  never had; each entry names its evidence.

    * Pulse Blast (Spell4Base 26468, Engineer, level 1): its tooltip says it
      generates `$(eff=95337.data02rawint)` Volatility, an effect of
      "[Hidden] Engineer - Add 15 Volatility" (Spell4 42148: VitalModifier +15
      to Resource1, only in combat), which nothing references. Without it an
      Engineer's level 1 builder builds nothing and Electrocute (8 Volatility a
      pulse) can't be cast. Cast on the caster when Pulse Blast's last phase
      (the blast, at 1250 ms) executes.

  Found by checking every level 1-6 ability's tooltip references against the
  spells its effects and thresholds reach (2026-10-10): the only other gap is
  Volatile Injection's Volatility over time (78061), a periodic aura.
  """

  @links %{
    26468 => [42148]
  }

  @doc "Spell4 ids to cast on the caster when a Spell4Base's cast finishes executing."
  @spec on_finish(map()) :: [non_neg_integer()]
  def on_finish(%{base_spell_id: base}), do: Map.get(@links, base, [])
  def on_finish(_spell4), do: []
end
