defmodule BezgelorWorld.Matching.Result do
  @moduledoc """
  `MatchingQueueResult` codes (NexusForever `Static.Matching.MatchingQueueResult`;
  the client turns each into a message with
  `MatchMakingLib.GetMatchQueueResultString`): the reason a queue request was
  refused, or why a request left its queue.
  """

  @codes %{
    in_queue: 0,
    in_game: 1,
    level: 2,
    group_size: 3,
    type_mismatch: 4,
    offline_group_member: 5,
    role: 6,
    not_in_group: 7,
    group_member_matching: 8,
    invalid_game: 9,
    invalid_team_member: 10,
    left: 11,
    declined: 12,
    cannot_queue_solo_and_group: 13,
    unable_to_queue: 14,
    removed_by_server: 15,
    kicked: 16,
    requeueing: 17,
    cannot_kick_yourself: 18,
    kick_already_active: 19,
    personal_kick_cooldown: 20,
    not_queued: 21,
    not_confirming_role: 22,
    not_waiting_to_accept: 23,
    global_kick_cooldown: 24,
    cannot_kick_in_combat: 25,
    only_one_server_group_allowed: 26,
    surrender_already_active: 29,
    personal_surrender_cooldown: 30,
    global_surrender_cooldown: 31,
    cannot_surrender_in_combat: 32,
    surrender_permission_denied: 33,
    not_eligible_for_random: 34,
    surrendered: 35,
    dungeon_prerequisite: 38,
    vote_kick_must_be_on_world: 40,
    vote_kick_group_loot_available: 41,
    surrender_must_be_on_world: 42,
    surrender_group_loot_available: 43,
    privilege_restricted: 44,
    group_member_privilege_restricted: 45,
    vote_kick_disabled: 46,
    invalid_requeue_type: 47,
    prime_level_not_achieved: 48,
    random_queue_required: 49,
    cannot_queue_cross_faction: 50,
    requires_full_group: 51
  }

  @doc "The code of a result name."
  @spec code(atom()) :: non_neg_integer()
  def code(name), do: Map.fetch!(@codes, name)

  @doc "The name of a code (`:unknown` when not listed)."
  @spec name(non_neg_integer()) :: atom()
  def name(code), do: Enum.find_value(@codes, :unknown, fn {n, c} -> if c == code, do: n end)
end
