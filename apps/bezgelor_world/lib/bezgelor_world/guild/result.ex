defmodule BezgelorWorld.Guild.Result do
  @moduledoc """
  GuildResult (NexusForever `GuildResult`, which is the client's enum): the code
  `ServerGuildResult` carries, and the client prints its own sentence for
  (`GuildAlerts`). Atoms are the snake case of NexusForever's names; the Lua
  names that differ are noted.

    * `can_only_modify_lower_ranks` is the Lua `CanOnlyModifyRanksBelowYours`
    * `cannot_promote` is `CannotPromoteMemberAboveYourRank`
    * `cannot_demote` is `CanOnlyDemoteLowerRankedMembers`
    * `cannot_demote_lowest_rank` is `MemberIsAlreadyLowestRank`
  """

  @codes %{
success: 0,
    at_max_guild_count: 1,
    invalid_emblem_selected: 2,
    invalid_guild_name: 3,
    not_in_a_guild: 4,
    rank_lacks_sufficient_permissions: 5,
    unknown_character: 6,
    character_cannot_join_more_guilds: 7,
    character_already_has_a_guild_invite: 8,
    character_invited: 9,
    guildmaster_cannot_leave_guild: 10,
    character_not_in_your_guild: 11,
    cannot_kick_higher_or_equal_ranked_member: 12,
    kicked_member: 13,
    no_pending_invites: 14,
    pending_invite_expired: 15,
    cannot_promote: 16,
    promoted_to_guild_master: 17,
    promoted_member: 18,
    cannot_demote: 19,
    cannot_demote_lowest_rank: 20,
    demoted_member: 21,
    invalid_rank: 22,
    invalid_rank_name: 23,
    can_only_delete_empty_ranks: 24,
    vote_already_in_progress: 25,
    already_cast_a_vote: 26,
    invalid_election: 27,
    vote_failed_to_pass: 28,
    no_vote_in_progress: 29,
    member_already_guild_master: 30,
    vote_started: 31,
    invite_accepted: 32,
    invite_declined: 33,
    guild_name_unavailable: 34,
    guild_disbanded: 35,
    rank_modified: 36,
    rank_created: 37,
    rank_deleted: 38,
    unable_to_process: 39,
    member_quit: 40,
    voted: 41,
    vote_passed: 42,
    guild_loading: 43,
    kicked_you: 44,
    can_only_modify_lower_ranks: 45,
    you_quit: 46,
    you_joined: 47,
    rank_renamed: 48,
    member_online: 49,
    member_offline: 50,
    cannot_invite_guild_full: 51,
    vote_too_recent_to_have_another: 52,
    not_in_that_guild: 53,
    invalid_flags: 54,
    at_max_circle_count: 55,
    emblem_changed: 56,
    emblem_color_changed: 57,
    standard_changed: 58,
    not_a_guild: 59,
    invalid_standard: 60,
    you_created: 61,
    max_war_party_count: 62,
    vendor_out_of_range: 63,
    not_a_bank_tab: 64,
    banker_out_of_range: 65,
    no_bank: 66,
    bank_tab_already_loaded: 67,
    no_bank_item_selected: 68,
    bank_item_moved: 69,
    rank_lacks_rank_rename_permission: 70,
    invalid_bank_tab_name: 71,
    cannot_withdraw_bank_item: 72,
    bank_tab_not_loaded: 73,
    cannot_deposit_bank_item: 74,
    max_arena_team_count: 75,
    already_a_member: 76,
    bank_tab_withdraws_exceeded: 77,
    bank_tab_not_visible: 78,
    bank_tab_does_not_accept_deposits: 79,
    bank_tab_requires_authenticator: 80,
    bank_tab_cannot_withdraw: 81,
    insufficient_influence: 82,
    requires_prereq: 83,
    bank_tab_bought: 84,
    exceeded_money_withdraw_limit_today: 85,
    insufficient_money_in_guild: 86,
    insufficient_money_on_character: 87,
    not_enough_renown: 88,
    invalid_emblem_color_selected: 89,
    cannot_disband_team_with_active_game: 90,
    cannot_leave_team_with_active_game: 91,
    cannot_remove_from_team_with_active_game: 92,
    insufficient_war_coins: 93,
    perk_does_not_exist: 94,
    perk_is_already_unlocked: 95,
    requires_perk_purchase: 96,
    perk_not_activateable: 97,
    cannot_modify_residence_with_active_game: 98,
    not_high_enough_level: 99,
    generic_active_game_failure: 100,
    cannot_change_ranks_with_active_game: 101,
    cannot_change_permissions_with_active_game: 102,
    cannot_edit_bank_with_active_game: 103,
    invalid_message_of_the_day: 104,
    invalid_member_note: 105,
    insufficent_members: 106,
    not_a_war_party: 107,
    requires_achievement: 108,
    not_a_valid_war_party_item: 109,
    invalid_guild_recruit_description: 110,
    unusable_guild_recruit_description: 111,
    invalid_guild_info: 112,
    not_enough_credits: 113,
    cannot_delete_default_ranks: 115,
    duplicate_rank_name: 116,
    invite_sent: 117,
    bank_tab_invalid_permissions: 118,
    busy: 119,
    perk_is_already_active: 120,
    cannot_create_while_in_queue: 121,
    privilege_restricted: 122,
    at_max_community_count: 123,
    must_be_homeowner: 124,
    character_not_a_homeowner: 125,
    rename_not_available: 126,
    invite_restricted_no_entitlement: 127,
    exceeds_money_trade_limit: 128
  }

  @by_code Map.new(@codes, fn {atom, code} -> {code, atom} end)

  @doc "The wire code of a result atom (an integer passes through)."
  @spec code(atom() | non_neg_integer()) :: non_neg_integer()
  def code(code) when is_integer(code), do: code
  def code(atom), do: Map.fetch!(@codes, atom)

  @doc "The atom of a wire code, or `:unknown`."
  @spec atom(non_neg_integer()) :: atom()
  def atom(code), do: Map.get(@by_code, code, :unknown)

  @doc "All result atoms."
  def atoms, do: Map.keys(@codes)
end
