defmodule BezgelorWorld.Scripts.WarOfTheWilds.Boss do
  @moduledoc """
  The three neutral shrine bosses of War of the Wilds (Lord Hoarfrost, the Frozen Corrupter, Glaciax): the data-driven encounter (`Script.Encounter`: a rotation of
  three abilities, one of which must always be interrupted, [AW]) plus what the table says about the casts that finish:

    * the Frozen Corrupter's **Call of Darkness** (Spell4 45390 / 66240: a 7 s cast and a 7 s channel with ten summon effects of Wilds Shadowling, Creature2 46709;
      "the more time you let him cast, the more adds you get", [AW]): two Shadowlings appear when it starts (`on_spell_hit`, the first execution), six more when it is
      cast to the end (`on_cast_completed`); an interrupt leaves it at two (#287: a cast that finished is told by `on_cast_completed`, not by the first `on_spell_hit`);
    * Hoarfrost's **Devastation** (Spell4 66135 / 69189), cast to the end: the 5 s snaring telegraph that follows him is not built (#316), the knockback is the spell's own.
  """
  use BezgelorWorld.Script.Encounter

  require Logger

  @call_of_darkness [45_390, 66_240]
  @shadowling 46_709
  @shadowling_faction 978

  @impl true
  def on_spell_hit(spell, _hits, ctx) when spell in @call_of_darkness, do: adds(2, ctx)
  def on_spell_hit(_spell, _hits, _ctx), do: :ok

  @impl true
  def on_cast_completed(spell, _hits, ctx) when spell in @call_of_darkness do
    Logger.info("[Dungeon] War of the Wilds: Call of Darkness was cast to the end: six more adds", zone_id: 1393)
    Bezgelor.Events.emit(:encounter_mechanic, %{character_id: nil, name: "War of the Wilds", mechanic: "call of darkness", outcome: "completed"})
    adds(6, ctx)
  end

  def on_cast_completed(_spell, _hits, _ctx), do: :ok

  @impl true
  def on_interrupted(spells, _ctx) do
    if Enum.any?(spells, &(&1 in @call_of_darkness)),
      do: Bezgelor.Events.emit(:encounter_mechanic, %{character_id: nil, name: "War of the Wilds", mechanic: "call of darkness", outcome: "interrupted"})

    :ok
  end

  defp adds(n, ctx) do
    level = if BezgelorWorld.Script.Encounter.difficulty(ctx) == "veteran", do: 50, else: 25
    [{:spawn, @shadowling, {:around, :self, 8.0}, %{count: n, tag: :adds, faction: @shadowling_faction, level: level, aggro: true}}]
  end
end
