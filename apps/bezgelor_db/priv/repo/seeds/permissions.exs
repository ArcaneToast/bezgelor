# Seed permissions for RBAC system
#
# Run with: mix run priv/repo/seeds/permissions.exs
# Or via: mix run priv/repo/seeds.exs (which calls this)

alias BezgelorDb.Repo
alias BezgelorDb.Schema.Permission

permissions = [
  # User Management
  %{key: "users.view", category: "user_management", description: "Search and view account details"},
  %{key: "users.reset_password", category: "user_management", description: "Generate password reset or force new password"},
  %{key: "users.reset_2fa", category: "user_management", description: "Turn off an account's two-factor authentication and forget its trusted IPs (lost authenticator)"},
  %{key: "users.ban", category: "user_management", description: "Ban or suspend accounts"},
  %{key: "users.unban", category: "user_management", description: "Lift bans and suspensions"},
  %{key: "users.view_login_history", category: "user_management", description: "View IP addresses and login timestamps"},
  %{key: "users.impersonate", category: "user_management", description: "View-only impersonation"},

  # Character Management
  %{key: "characters.view", category: "character_management", description: "View character details, inventory, currency"},
  %{key: "characters.modify_items", category: "character_management", description: "Add/remove items from inventory"},
  %{key: "characters.modify_currency", category: "character_management", description: "Add/subtract currency"},
  %{key: "characters.modify_level", category: "character_management", description: "Set level, add XP"},
  %{key: "characters.teleport", category: "character_management", description: "Move character to location"},
  %{key: "characters.modify_spells", category: "character_management", description: "Clear an online character's auras"},
  %{key: "characters.modify_abilities", category: "character_management", description: "Reset a character's action sets, ability tiers and AMPs; grant action sets, AMP power and tier points"},
  %{key: "characters.rename", category: "character_management", description: "Force name change"},
  %{key: "characters.delete", category: "character_management", description: "Soft delete characters"},
  %{key: "characters.restore", category: "character_management", description: "Restore deleted characters"},
  %{key: "characters.view_mail", category: "character_management", description: "View sent/received mail"},
  %{key: "characters.view_trades", category: "character_management", description: "View trade history"},
  %{key: "characters.modify_reputation", category: "character_management", description: "Add, set or reset faction reputation"},
  %{key: "characters.manage_bank", category: "character_management", description: "Put items in a character's bank, move them to the bags, set the bank bag slots"},
  %{key: "characters.manage_durability", category: "character_management", description: "Repair a character's equipment for free"},
  %{key: "characters.manage_bindpoint", category: "character_management", description: "Set or clear a character's bind point, end the recall cooldown"},
  %{key: "characters.manage_paths", category: "character_management", description: "Complete or reset a character's path missions"},
  %{key: "characters.modify_lore", category: "character_management", description: "Grant or revoke datacubes and archive entries, reveal or hide zone maps, send or reset tutorials"},
  %{key: "characters.manage_tutorial", category: "character_management", description: "Skip or reset a character's New Player Experience (kicks it if online)"},

  # Mail (system mail from the portal; see docs/research/2026-10-11-mail.md)
  %{key: "mail.send_system", category: "mail", description: "Send system mail to characters (credits need economy.grant_currency, items economy.grant_items)"},
  %{key: "mail.send_broadcast", category: "mail", description: "Send system mail to all characters or everyone online"},
  %{key: "mail.manage_templates", category: "mail", description: "Create and delete mail templates"},
  %{key: "mail.view_log", category: "mail", description: "Search the mail log (who sent what to whom)"},
  %{key: "mail.delete", category: "mail", description: "Delete a character's mail, and restore what expired or was deleted"},

  # Achievements & Collections
  %{key: "collections.grant_achievements", category: "collections", description: "Grant or revoke achievements (character page)"},
  %{key: "collections.grant_titles", category: "collections", description: "Grant or revoke titles, set the active one (character page)"},
  %{key: "collections.grant_mounts", category: "collections", description: "Add mounts to collection"},
  %{key: "collections.grant_costumes", category: "collections", description: "Unlock costume pieces"},

  # Economy
  %{key: "economy.grant_currency", category: "economy", description: "Gift gold or other currencies"},
  %{key: "economy.grant_items", category: "economy", description: "Send items via system mail"},
  %{key: "economy.view_stats", category: "economy", description: "View gold circulation, sinks/faucets"},
  %{key: "economy.view_transactions", category: "economy", description: "View gold transfers, sales"},
  %{key: "economy.rollback_transactions", category: "economy", description: "Reverse specific transactions"},

  # Loot (see docs/research/2026-10-11-loot.md)
  %{key: "loot.view", category: "loot", description: "View loot tables, run the drop simulator, see recent drops"},
  %{key: "loot.manage", category: "loot", description: "Set the realm loot multipliers (credits, gear, junk, materials)"},

  # Events & Content
  %{key: "events.manage", category: "events", description: "Start/stop public events"},
  %{key: "events.spawn_creatures", category: "events", description: "Spawn creatures at location"},
  %{key: "events.broadcast_message", category: "events", description: "Server-wide announcements"},
  %{key: "events.schedule_maintenance", category: "events", description: "Set maintenance windows"},
  %{key: "events.manage_world_bosses", category: "events", description: "Force spawn, reset timers"},

  # Instances
  %{key: "instances.view", category: "instances", description: "View active dungeon/raid instances"},
  %{key: "instances.close", category: "instances", description: "Force close instances"},
  %{key: "instances.reset_lockouts", category: "instances", description: "Clear raid/dungeon lockouts"},

  # PvP
  %{key: "pvp.view_stats", category: "pvp", description: "View arena teams, battleground stats"},
  %{key: "pvp.reset_ratings", category: "pvp", description: "Reset ratings for team or player"},
  %{key: "pvp.ban", category: "pvp", description: "Temporary PvP ban"},

  # Server Operations
  %{key: "server.maintenance_mode", category: "server", description: "Enable/disable maintenance"},
  %{key: "server.restart_zones", category: "server", description: "Reload specific zone instances"},
  %{key: "server.reload_data", category: "server", description: "Hot-reload game data from ETS"},
  %{key: "server.kick_players", category: "server", description: "Force disconnect players"},
  %{key: "server.view_logs", category: "server", description: "View recent errors/warnings"},
  %{key: "server.view_metrics", category: "server", description: "View live metrics, alerts, health and LiveDashboard"},
  %{key: "server.set_log_levels", category: "server", description: "Change log levels per subsystem while the server runs"},

  # Game event stream (F12, docs/research/2026-10-11-event-stream.md)
  %{key: "stream.view", category: "stream", description: "Explore the event stream, player timelines, dashboards and abuse alerts"},
  %{key: "stream.export", category: "stream", description: "Export event stream rows as CSV (audited)"},
  %{key: "stream.debug", category: "stream", description: "Switch debug recording on or off for a character or everyone (audited)"},

  # Player-to-player trade (docs/research/2026-10-11-trade.md)
  %{key: "trades.view", category: "trades", description: "View the trade log (completed, cancelled and refused trades) and the trades in progress"},

  # Player bug reports (docs/design/bug-reports.md)
  %{key: "bugs.view", category: "bugs", description: "View player bug reports with the context the game captured (opening one is audited)"},
  %{key: "bugs.manage", category: "bugs", description: "Run the bug report sync with the issue tracker now (audited)"},

  # What players remember of the original game (`!remember`, docs/design/player-commands.md)
  %{key: "memories.view", category: "memories", description: "View the memories players recorded with !remember and the context the game captured (opening one is audited)"},
  %{key: "memories.review", category: "memories", description: "Mark a player memory reviewed, used or dismissed, with a note (audited)"},

  # The storefront (docs/research/2026-10-12-storefront.md)
  %{key: "store.view", category: "store", description: "View the store catalog, the purchase log and the reward state of an account"},
  %{key: "store.manage", category: "store", description: "Switch store offers on or off and change their prices and flags (audited)"},

  # Chat moderation (docs/research/2026-10-11-social.md)
  %{key: "chat.view_logs", category: "chat", description: "Search the chat log (whispers included); searches are audited"},
  %{key: "chat.mute", category: "chat", description: "Silence and unsilence characters, close custom chat channels"},
  %{key: "chat.whisper", category: "chat", description: "Whisper to a player as a GM"},

  # Housing (docs/research/2026-10-11-housing.md)
  %{key: "housing.view", category: "housing", description: "View residences, their decor, plugs and neighbours"},
  %{key: "housing.manage", category: "housing", description: "Reset residences, set their privacy, add or remove decor"},
  # Marketplace (docs/research/2026-10-12-marketplace.md)
  %{key: "market.view", category: "market", description: "View the commodity exchange and auction house: open orders and listings, volumes, prices, fees"},
  %{key: "market.manage", category: "market", description: "Cancel orders and listings with a refund, switch the commodity exchange and the auction house off and on"},
  # Tradeskills (docs/research/2026-10-11-crafting.md)
  %{key: "tradeskills.view", category: "tradeskills", description: "Browse schematics and gathering node spawns"},
  %{key: "characters.manage_tradeskills", category: "character_management", description: "Set a character's tradeskill XP, teach schematics, set its supply satchel, clear its relearn cooldown"},
  # Guilds (docs/research/2026-10-11-guilds.md)
  %{key: "guilds.view", category: "guilds", description: "View guilds, rosters, banks and logs"},
  %{key: "guilds.manage", category: "guilds", description: "Disband, rename, transfer leadership and kick members of a guild"},
  %{key: "guilds.manage_bank", category: "guilds", description: "Edit a guild's bank, influence and perks"},

  # Administration
  %{key: "admin.manage_roles", category: "administration", description: "Create/edit/delete roles"},
  %{key: "roles.create", category: "administration", description: "Create roles on the Role Management page"},
  %{key: "roles.edit", category: "administration", description: "Change the permissions and description of a role"},
  %{key: "roles.delete", category: "administration", description: "Delete roles that are not protected"},
  %{key: "admin.assign_roles", category: "administration", description: "Assign roles to users"},
  %{key: "admin.view_audit_log", category: "administration", description: "View admin action history"},
  %{key: "admin.export_audit_log", category: "administration", description: "Download audit logs"},

  # Account Features
  %{key: "account.signature", category: "account_features", description: "Signature tier account (premium features, extra slots)"}
]

now = DateTime.utc_now() |> DateTime.truncate(:second)

# Insert permissions idempotently
{inserted, updated} =
  Enum.reduce(permissions, {0, 0}, fn perm, {ins, upd} ->
    attrs = Map.merge(perm, %{inserted_at: now, updated_at: now})

    case Repo.insert(
           %Permission{}
           |> Ecto.Changeset.change(attrs),
           on_conflict: {:replace, [:description, :category, :updated_at]},
           conflict_target: :key
         ) do
      {:ok, %{__meta__: %{state: :loaded}}} -> {ins, upd + 1}
      {:ok, _} -> {ins + 1, upd}
      {:error, _} -> {ins, upd}
    end
  end)

IO.puts("Permissions: #{inserted} inserted, #{updated} updated")
