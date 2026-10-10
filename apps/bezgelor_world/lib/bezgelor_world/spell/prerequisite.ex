defmodule BezgelorWorld.Spell.Prerequisite do
  @moduledoc """
  Prerequisite.tbl evaluation for the spell pipeline, ported from NexusForever
  `PrerequisiteManager.Meets`: each entry has up to three conditions (type,
  comparison, objectId, value), combined with AND (flags 0) or OR (flags 1).
  Conditions of type 0 are skipped; unhandled types and comparisons fail, as in
  NexusForever.

  Conditions are checked against a `BezgelorWorld.Spell.Unit` map. Handled types:

    * 214 SpellBaseId - the unit knows the Spell4Base `objectId` (`:abilities`).
    * 221 - the Spell4Base `objectId` is on the unit's Limited Action Set
      (`:action_set`). NexusForever doesn't handle it ("Spell221 ... could be
      SpellBase"). The LAS reading comes from the Warrior auto-attack (Spell4 55543):
      its proxies cast Relentless Strikes if 221 holds for it, else Menacing Strike,
      else a plain strike. Every Warrior knows Relentless Strikes from level 1, so
      a "known" check (that's type 214) would make the other two unreachable.
  """

  alias BezgelorData.Store

  require Logger

  @type_spell_base_id 214
  @type_action_set_spell_base 221

  @equal 1
  @not_equal 2

  @eval_and 0
  @eval_or 1

  @doc "Does `unit` meet prerequisite `id`? 0 (no prerequisite) always does."
  @spec met?(non_neg_integer() | nil, map()) :: boolean()
  def met?(id, _unit) when id in [0, nil], do: true

  def met?(id, unit) do
    case Store.get_prerequisite(id) do
      {:ok, entry} ->
        conditions =
          for i <- 0..2,
              type = Map.get(entry, :"prerequisiteTypeId#{i}", 0),
              type != 0,
              do:
                {type, Map.get(entry, :"prerequisiteComparisonId#{i}", 0),
                 Map.get(entry, :"objectId#{i}", 0), Map.get(entry, :"value#{i}", 0)}

        case Map.get(entry, :flags, 0) do
          @eval_and -> Enum.all?(conditions, &condition_met?(&1, unit))
          @eval_or -> Enum.any?(conditions, &condition_met?(&1, unit))
          _ -> false
        end

      :error ->
        false
    end
  end

  defp condition_met?({@type_spell_base_id, comparison, object_id, _value}, unit),
    do: compare_membership(comparison, object_id, Map.get(unit, :abilities, []))

  defp condition_met?({@type_action_set_spell_base, comparison, object_id, _value}, unit),
    do: compare_membership(comparison, object_id, Map.get(unit, :action_set, []))

  defp condition_met?({type, _comparison, _object_id, _value}, _unit) do
    Logger.debug("Unhandled prerequisite type #{type}")
    false
  end

  defp compare_membership(@equal, object_id, set), do: object_id in set
  defp compare_membership(@not_equal, object_id, set), do: object_id not in set
  defp compare_membership(_comparison, _object_id, _set), do: false
end
