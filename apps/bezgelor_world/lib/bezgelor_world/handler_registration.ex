defmodule BezgelorWorld.HandlerRegistration do
  @moduledoc """
  Registers world handlers with the packet registry at application startup.

  This module breaks the compile-time dependency between bezgelor_protocol
  and bezgelor_world by registering handlers at runtime instead of hardcoding
  them in PacketRegistry's default_handlers.

  ## Why This Exists

  The protocol layer shouldn't have compile-time knowledge of world handlers.
  This allows proper layering:
  - bezgelor_protocol depends on bezgelor_db (for auth)
  - bezgelor_world depends on bezgelor_protocol (for packets)
  - No reverse dependency from protocol to world

  ## Usage

  Called automatically from `BezgelorWorld.Application.start/2` before
  the supervision tree starts.
  """

  alias BezgelorProtocol.{Opcode, PacketRegistry}

  alias BezgelorWorld.Handler.{
    AchievementHandler,
    BattlegroundHandler,
    ClientChatHandler,
    CombatHandler,
    CraftingHandler,
    DuelHandler,
    EventHandler,
    GatheringHandler,
    GroupFinderHandler,
    GroupHandler,
    GuildHandler,
    ItemDeleteHandler,
    ItemMoveHandler,
    ItemSplitHandler,
    MailHandler,
    MountHandler,
    NpcHandler,
    PetHandler,
    QuestHandler,
    RapidTransportHandler,
    TaxiHandler,
    ReputationHandler,
    SocialHandler,
    StorefrontHandler,
    TitleHandler,
    TradeskillHandler,
    VendorBuybackHandler,
    VendorPurchaseHandler,
    VendorSellHandler
  }

  require Logger

  # Opcodes whose names now resolve to real NexusForever opcodes, but whose packet
  # modules were written against an invented layout. Registering them would make the
  # handlers misparse real client traffic, so they stay off until ported from NF.
  @pending_port [
    :client_mail_send,
    :client_mail_delete,
    :client_mail_take_attachment,
    :client_mail_return,
    :client_tradeskill_learn
  ]

  @registrations [
    # Chat (NexusForever ClientChatHandler: ! commands, local and zone channels;
    # emotes are BezgelorProtocol.Handler.EmoteHandler)
    {:client_chat, ClientChatHandler},
    # Combat
    {:client_set_target, CombatHandler},
    {:client_respawn, CombatHandler},
    # Social
    {:client_friend_add, SocialHandler},
    {:client_friend_remove, SocialHandler},
    {:client_ignore_add, SocialHandler},
    {:client_ignore_remove, SocialHandler},
    # Inventory (NexusForever Handler/Item)
    {:client_item_move, ItemMoveHandler},
    {:client_item_split, ItemSplitHandler},
    {:client_item_delete, ItemDeleteHandler},
    # Vendors (NexusForever Handler/Vendor)
    {:client_vendor_purchase, VendorPurchaseHandler},
    {:client_sell_item_to_vendor, VendorSellHandler},
    {:client_buyback_item_from_vendor, VendorBuybackHandler},
    # Travel (NexusForever ClientRapidTransportHandler)
    {:client_rapid_transport, RapidTransportHandler},
    # Flight-path taxis (from the client; not in NexusForever)
    {:client_purchase_flight_path, TaxiHandler},
    # Unit interaction (NexusForever ClientEntityInteractionHandler)
    {:client_entity_interact, NpcHandler},
    # Quests (NexusForever Handler/Quest)
    {:client_quest_accept, QuestHandler.Accept},
    {:client_quest_abandon, QuestHandler.Abandon},
    {:client_quest_complete, QuestHandler.Complete},
    {:client_quest_set_tracked, QuestHandler.SetTracked},
    {:client_quest_share, QuestHandler.Share},
    {:client_quest_share_result, QuestHandler.ShareResult},
    {:client_communicator_action, QuestHandler.CommunicatorAction},
    # Achievements
    {:client_achievement_track, AchievementHandler},
    {:client_achievement_claim, AchievementHandler},
    # Paths: ClientPathChangeRequest / ClientPathUnlockRequest are protocol
    # handlers (PacketRegistry) that call the zone instance.
    # Guilds
    {:client_guild_create, GuildHandler},
    {:client_guild_invite, GuildHandler},
    {:client_guild_leave, GuildHandler},
    {:client_guild_kick, GuildHandler},
    {:client_guild_promote, GuildHandler},
    {:client_guild_demote, GuildHandler},
    {:client_guild_message, GuildHandler},
    {:client_guild_info_request, GuildHandler},
    # Mail
    {:client_mail_send, MailHandler},
    {:client_mail_read, MailHandler},
    {:client_mail_delete, MailHandler},
    {:client_mail_take_attachment, MailHandler},
    {:client_mail_return, MailHandler},
    # Reputation
    {:client_reputation_info, ReputationHandler},
    # Mounts
    {:client_mount_summon, MountHandler},
    {:client_mount_dismiss, MountHandler},
    {:client_mount_set_favorite, MountHandler},
    # Pets
    {:client_pet_summon, PetHandler},
    {:client_pet_dismiss, PetHandler},
    {:client_pet_rename, PetHandler},
    # Titles
    {:client_set_active_title, TitleHandler},
    # Tradeskills
    {:client_tradeskill_learn, TradeskillHandler},
    {:client_tradeskill_unlearn, TradeskillHandler},
    {:client_tradeskill_talent, TradeskillHandler},
    # Crafting
    {:client_craft_start, CraftingHandler},
    {:client_craft_cancel, CraftingHandler},
    {:client_craft_additive, CraftingHandler},
    # Gathering
    {:client_gather_start, GatheringHandler},
    {:client_gather_complete, GatheringHandler},
    # Public events
    {:client_event_join, EventHandler},
    {:client_event_leave, EventHandler},
    # Groups (NexusForever Handler/Group -> GroupServer; BezgelorWorld.Group.Manager)
    {:client_group_invite, GroupHandler.Invite},
    {:client_group_invite_response, GroupHandler.InviteResponse},
    {:client_group_request_join, GroupHandler.RequestJoin},
    {:client_group_request_join_response, GroupHandler.RequestJoinResponse},
    {:client_group_leave, GroupHandler.Leave},
    {:client_group_kick, GroupHandler.Kick},
    {:client_group_promote, GroupHandler.Promote},
    {:client_group_set_role, GroupHandler.SetRole},
    {:client_group_flags_changed, GroupHandler.FlagsChanged},
    {:client_group_loot_rules_change, GroupHandler.LootRulesChange},
    {:client_group_send_ready_check, GroupHandler.SendReadyCheck},
    {:client_group_mark_unit, GroupHandler.MarkUnit},
    # Group finder
    {:client_group_finder_join, GroupFinderHandler},
    {:client_group_finder_leave, GroupFinderHandler},
    {:client_group_finder_ready, GroupFinderHandler},
    # Duels
    {:client_duel_request, DuelHandler},
    {:client_duel_response, DuelHandler},
    {:client_duel_cancel, DuelHandler},
    # Battlegrounds
    {:client_battleground_join, BattlegroundHandler},
    {:client_battleground_leave, BattlegroundHandler},
    {:client_battleground_ready, BattlegroundHandler},
    # Storefront
    {:client_store_browse, StorefrontHandler},
    {:client_store_purchase, StorefrontHandler},
    {:client_store_get_daily_deals, StorefrontHandler}
  ]

  @doc """
  Register all world handlers with the packet registry.

  Only registrations whose opcode exists in the NexusForever opcode table (and is
  not pending a port) are installed. Everything else is logged once at startup so
  unwired handlers are visible instead of silently dead.

  This must be called before any packets are dispatched.
  """
  @spec register_all() :: :ok
  def register_all do
    {live, dead} =
      Enum.split_with(@registrations, fn {opcode, _} ->
        Opcode.known?(opcode) and opcode not in @pending_port
      end)

    :ok = PacketRegistry.register_many(live)

    if dead != [] do
      Logger.warning(
        "#{length(dead)} world handler registrations not wired (unknown opcode or pending NF port): " <>
          Enum.map_join(dead, ", ", fn {opcode, handler} -> "#{opcode}->#{inspect(handler)}" end)
      )
    end

    :ok
  end

  @doc "All declared `{opcode, handler}` registrations, wired or not."
  def registrations, do: @registrations

  @doc "Opcodes awaiting a NexusForever-accurate packet port."
  def pending_port, do: @pending_port
end
