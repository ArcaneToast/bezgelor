defmodule BezgelorWorld.Ability.Result do
  @moduledoc """
  The result codes the Limited Action Set messages use, by name.

    * `limited_action_set/1` - `LimitedActionSetResult` (ServerActionSet's
      result, the AMP window's error texts); 1 is Ok (the client fires
      `ActionSetError` for any other value). Values from NexusForever's enum,
      which the client's Lua (`ActionSetLib.CodeEnumLimitedActionSetResult`)
      uses.
    * `spec_error/1` - `SpecError` (ServerSpecChanged).
  """

  @limited_action_set %{
    ok: 0x01,
    slot_unlock_prereq_false: 0x02,
    unknown_spell_id: 0x03,
    unknown_class: 0x04,
    duplicate_spell: 0x0D,
    spell_action_set_prereq_false: 0x0E,
    bad_spell_in_action_set: 0x12,
    invalid_action_set_size: 0x16,
    invalid_slot: 0x18,
    invalid_action_set_table: 0x19,
    player_is_dead: 0x1B,
    restricted_in_pvp: 0x1C,
    in_combat: 0x1E,
    not_enough_power: 0x1F,
    locked_inlaid: 0x20,
    locked_category_tier: 0x21,
    invalid_series: 0x22,
    invalid_id: 0x23,
    invalid_category: 0x24,
    invalid_category_tier: 0x25,
    update_in_progress: 0x26,
    in_void: 0x27
  }

  @spec_errors %{
    ok: 0,
    invalid_index: 1,
    no_change: 2,
    in_combat: 3,
    invalid_player: 4,
    index_locked: 5,
    pvp_restricted: 6,
    in_void: 7
  }

  @doc "The LimitedActionSetResult value of a reason (an unknown reason is InvalidActionSetSize's neighbour, BadSpellInActionSet)."
  @spec limited_action_set(atom()) :: non_neg_integer()
  def limited_action_set(reason), do: Map.get(@limited_action_set, reason, @limited_action_set.bad_spell_in_action_set)

  @doc "The SpecError value of a reason."
  @spec spec_error(atom()) :: non_neg_integer()
  def spec_error(reason), do: Map.fetch!(@spec_errors, reason)
end
