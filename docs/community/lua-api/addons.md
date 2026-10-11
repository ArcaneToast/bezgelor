# Shipped addons

[← Index](index.md)

The retail client ships its whole UI as Lua addons. Each page lists what an addon calls, the events it waits for, and (for the main gameplay windows) the server-driven state it needs and its notable logic.

| Addon | Purpose | Lua lines | API calls | Events |
|---|---|---|---|---|
| [Abilities](addons/Abilities.md) | Ability builder (LAS): pick 8 abilities plus gadget and path slot, set ability tiers, switch specs, and host the AMP page. | 1078 | 435 | 39 |
| [AbilityAMPs](addons/AbilityAMPs.md) | AMP (Eldan Augmentation) page inside the ability builder: pick AMPs by category, see power budget, and reset single AMPs or categories for credits. | 799 | 289 | 9 |
| [AbilityVendor](addons/AbilityVendor.md) | Class trainer window that lists unlearned Assault/Support/Utility abilities (tier 1) with level requirement and training cost, plus an AMP respec entry. | 254 | 103 | 5 |
| [AccountInventory](addons/AccountInventory.md) | Lightweight, always-loaded companion to the protected account inventory. It owns the Interface Menu entry and alert badge and forwards toggle requests to GameL… | 215 | 38 | 10 |
| [Achievements](addons/Achievements.md) | Read-only achievement browser embedded in the Progress Log (player and guild tabs, category tree, summary and recent list, tiered and checklist achievements). | 1014 | 591 | 5 |
| [ActionBarFrame](addons/ActionBarFrame.md) | Main HUD action bars: the 8-slot LAS bar, utility bars, mount/potion/recall flyouts, the innate ability button and the vehicle/shortcut bar dock. | 705 | 296 | 16 |
| [ActionBarShortcut](addons/ActionBarShortcut.md) | Floating, undockable versions of the temporary shortcut bars (vehicle, quest-item and other ActionSetLib shortcut sets). | 508 | 119 | 2 |
| [AdventureClueTracker](addons/AdventureClueTracker.md) | Small clue list panel for adventures that use a clue mechanic. | 123 | 31 | 4 |
| [AdventureLevianBay](addons/AdventureLevianBay.md) | Race/progress HUD for the Levian Bay adventure: team positions along legs, set-piece progress and team death. | 215 | 102 | 5 |
| [AdventureMalgrave](addons/AdventureMalgrave.md) | Resource HUD for the Malgrave Trail adventure (fatigue, food, water, fodder, caravan members). | 203 | 82 | 6 |
| [AdventureNorthernWilds](addons/AdventureNorthernWilds.md) | HUD for the Northern Wilds adventure: level, progress, Skeech/Moodie base counts, three shrine states and the kill/death ratio. | 327 | 148 | 13 |
| [AdventureWhitevale](addons/AdventureWhitevale.md) | Resource HUD for the Whitevale adventure (reputation and counts of Sons, Rollers and Grinders). | 232 | 57 | 4 |
| [ArenaTeam](addons/ArenaTeam.md) | Arena team roster and info (2v2, 3v3 and 5v5) and arena team registration. | 819 | 339 | 11 |
| [BankViewer](addons/BankViewer.md) | Personal bank window: bank bag grid, bank bag slots (with store unlock), sorting. | 375 | 136 | 9 |
| [BuildMap](addons/BuildMap.md) | Settler build map (choose and upgrade infrastructure nodes at a depot) and the Soldier holdout build panel. | 563 | 223 | 10 |
| [CSI](addons/CSI.md) | Client-side interaction (CSI) minigames: yes/no prompts, memory, keypad, press-and-hold, rapid tapping, precision tapping and metronome. | 913 | 461 | 8 |
| [CastBar](addons/CastBar.md) | Player cast bar, including tiered charge-up/press-and-hold/rapid-tap threshold spells. | 326 | 139 | 3 |
| [Challenges](addons/Challenges.md) | Three windows. ChallengeLog is the per-zone challenge list with start/abandon/locate and the zone's Challenge reward track. ChallengeTracker shows challenges i… | 3431 | 1170 | 35 |
| [Character](addons/Character.md) | Character sheet: equipment and costume preview, attributes, titles, guild tag and holomark, entitlements list, and the reputation tab host. | 1580 | 1165 | 42 |
| [CharacterCustomization](addons/CharacterCustomization.md) | In-game appearance and bone (face/body slider) change window, opened by the 'ShowDye' event despite the name. | 1125 | 336 | 6 |
| [ChatLog](addons/ChatLog.md) | The chat window system: tabs, channel subscriptions, slash-command dispatch, whispers, item/quest/article links, and loot/crafting/progress channel text. | 2942 | 1164 | 36 |
| [Cinematics](addons/Cinematics.md) | Prompt asking whether to play a cinematic. | 84 | 13 | 2 |
| [Circles](addons/Circles.md) | Circle (guild type Circle) management pane embedded in the social panel: roster, ranks, invites and create/leave. | 936 | 477 | 10 |
| [ClassResources](addons/ClassResources.md) | Class resource HUD (Esper psi points, Spellslinger spell power, Medic actuators, Stalker suit power, Warrior kinetic energy, Engineer volatility) plus Engineer… | 1000 | 472 | 8 |
| [Collectables](addons/Collectables.md) | Tabbed container window ('Collectibles') that hosts the VanityPets and MountCustomization pages. | 195 | 44 | 9 |
| [CombatLog](addons/CombatLog.md) | Formats combat events into text on the Combat chat channel. | 2082 | 513 | 41 |
| [CommDisplay](addons/CommDisplay.md) | Communicator call window: an NPC portrait with dialogue text and rewards for quest and path communicator messages. | 516 | 242 | 7 |
| [Communities](addons/Communities.md) | Roster and rank management for the player's housing Community (GuildType_Community), shown in the Social panel's housing tab, plus the community invite popup. | 909 | 448 | 10 |
| [ContextMenuItem](addons/ContextMenuItem.md) | Right-click item context menu: link to chat, preview or dressing room, split stack, edit runes, unlock costume, decor preview. | 151 | 50 | 6 |
| [ContextMenuPlayer](addons/ContextMenuPlayer.md) | Right-click player menu: whisper, group, trade, duel, inspect, friend/rival/ignore, neighbor invite/evict/visit, guild promote/demote, report, PvP flag. | 1033 | 344 | 10 |
| [ContractTracker](addons/ContractTracker.md) | Objective-tracker section listing active contracts and their objectives, with quest links and hint arrows. | 870 | 278 | 7 |
| [Contracts](addons/Contracts.md) | Contract board window with PvE and PvP sections: periodic available contracts, active contract slots, contract details with accept/abandon/turn-in, and each se… | 1330 | 805 | 11 |
| [Costumes](addons/Costumes.md) | The Holo-Wardrobe. Players edit and save costumes (item per slot, visibility, dye channels), equip a costume, unlock gear into the wardrobe, and forget unlocke… | 2072 | 820 | 24 |
| [Crafting](addons/Crafting.md) | Circuit-board crafting window (equipment crafts): power core selection, per-socket property/charge choice, AP/SP slider, overcharge/fail-chance bars, and the f… | 1096 | 490 | 15 |
| [CraftingGrid](addons/CraftingGrid.md) | Coordinate (hot/cold discovery) crafting window used by tradeskills with bIsCoordinateCrafting (e.g. Cooking, Architect, Augmentor): catalysts, additive shop,… | 1203 | 528 | 15 |
| [CraftingResume](addons/CraftingResume.md) | Router for opening crafts: decides whether a crafting/engraving station interaction resumes an in-progress craft, opens the schematic list, or starts the circu… | 193 | 79 | 5 |
| [CraftingSummaryScreen](addons/CraftingSummaryScreen.md) | Post-craft cast bar and result panel (success/fail, tradeskill XP gained, returned materials, discovery hints, achievement progress, newly learned schematics)… | 318 | 142 | 9 |
| [CrowdControlGameplay](addons/CrowdControlGameplay.md) | Stun breakout minigame prompt telling the player which direction key to mash. | 152 | 75 | 4 |
| [CustomerSurvey](addons/CustomerSurvey.md) | Pop-up player satisfaction surveys (for example after a dungeon or event). | 210 | 78 | 2 |
| [Datachron](addons/Datachron.md) | Datachron HUD panel: incoming and missed communicator calls, NPC dialog state and quest call-backs. | 661 | 173 | 15 |
| [Death](addons/Death.md) | Resurrection dialog with Wake Here (credits or service token), Holocrypt, Exit Instance, accept-caster-rez and auto-release countdown. It also accounts for PvP… | 483 | 218 | 12 |
| [Dialog](addons/Dialog.md) | NPC conversation UI: an NPC speech bubble with quest text and rewards, and player response buttons (quest accept or complete with reward choice, more info, ven… | 932 | 420 | 6 |
| [DungeonMedals](addons/DungeonMedals.md) | HUD showing elapsed time and medal points against bronze, silver and gold thresholds in dungeons. | 197 | 76 | 4 |
| [ErrorDialog](addons/ErrorDialog.md) | Bug report and Lua error dialog: shows addon errors (with suspend/disable options) and submits in-game bug reports. | 443 | 176 | 8 |
| [FloatText](addons/FloatText.md) | World-space combat and notification floaters (damage, heals, misses, XP, path XP, cast errors, zone names, realm broadcasts) plus FloatTextPanel center-screen… | 2077 | 436 | 46 |
| [FriendsList](addons/FriendsList.md) | Contacts tab: character friends, rivals, ignored players, suggested players, account friends, incoming invites, own presence and public note, and the account b… | 2509 | 998 | 25 |
| [GalacticArchive](addons/GalacticArchive.md) | Galactic Archive (lore encyclopedia) browser and article reader. | 797 | 337 | 6 |
| [GroupFrame](addons/GroupFrame.md) | Party HUD (GroupDisplay.lua) and leader options menu (GroupDisplayOptions.lua). Covers invite and join-request dialogs, result toasts, member portraits, kick/p… | 2023 | 855 | 28 |
| [Guild](addons/Guild.md) | Guild tab host inside the Social panel. Switches between the Info, Roster and Perks sub-addons and shows the guild invite popup. | 258 | 92 | 6 |
| [GuildAlerts](addons/GuildAlerts.md) | Central translator from GuildResult codes to chat text, with an intercept mechanism so registration and designer windows can show results inline. Also posts th… | 326 | 149 | 3 |
| [GuildBank](addons/GuildBank.md) | Guild bank window (vault tabs, cash deposit/withdraw, tab management and perks, per-rank tab permissions, logs). Opened from the guild bank NPC. | 1366 | 674 | 15 |
| [GuildContentInfo](addons/GuildContentInfo.md) | Guild Info sub-tab: guild master, creation date, member count, MOTD, info text, holomark, tax toggle and news (event log). | 481 | 216 | 10 |
| [GuildContentPerks](addons/GuildContentPerks.md) | Guild Perks sub-tab: perk tiers and bank-tab perks, unlock and activate perks with influence, influence and daily bonus display. | 998 | 543 | 6 |
| [GuildContentRoster](addons/GuildContentRoster.md) | Guild Roster sub-tab: member grid, invite/kick/promote/demote/leave/disband, rank editor, and the player's own member note. | 886 | 352 | 7 |
| [GuildDesigner](addons/GuildDesigner.md) | Holomark (guild standard) editor, opened at the Guild Registrar when the player already has a guild and the emblem permission. | 524 | 146 | 6 |
| [GuildRegistration](addons/GuildRegistration.md) | Creation forms for guilds (Guild Registrar NPC), circles (Social panel) and communities (Community Registrar NPC), plus the forced-rename prompt. | 1287 | 555 | 11 |
| [HUDAlerts](addons/HUDAlerts.md) | HUD alert icons (incoming datachron call, vacuum loot, durability warning, datacube playback, challenge unlocks) and the HUDInteract 'press F to interact' prom… | 722 | 328 | 28 |
| [Hazards](addons/Hazards.md) | Environmental hazard meters (radiation, heat, toxicity and similar) and the breath meter. | 231 | 58 | 6 |
| [Housing](addons/Housing.md) | The housing edit suite: HousingDecorate (crate and vendor decor placement), HousingLandscape (plot plugs), HousingRemodel (exterior/interior/community remodel,… | 9206 | 3861 | 59 |
| [HousingAlerts](addons/HousingAlerts.md) | Turns HousingResult codes into chat or system messages. Windows that want the result inline can claim it through an intercept mechanism. | 170 | 68 | 2 |
| [HoustonSprEd](addons/HoustonSprEd.md) | Sprite editor used by Carbine's Houston addon IDE (toc ExternalTool=1); it is not part of the in-game UI. | 245 | 40 | 1 |
| [InstanceSettings](addons/InstanceSettings.md) | Instance difficulty and entry dialog shown at dungeon or adventure portals (normal, veteran or prime level, rally/scaling, reset), plus the pending-removal cou… | 445 | 210 | 7 |
| [Integrations](addons/Integrations.md) | Alienware AlienFX lighting integration: tints keyboard LEDs by faction, with brightness scaled to player health. | 41 | 12 | 0 |
| [InterfaceMenuList](addons/InterfaceMenuList.md) | Bottom-left main menu bar listing addon windows, with alert badges, store and marketplace buttons and keybind hints. | 541 | 208 | 6 |
| [Inventory](addons/Inventory.md) | Player bag window (InventoryBag) plus salvage-all (ImprovedSalvage) and item preview; drag to trash/salvage, stack split, bag slots, supply satchel shortcut. | 1316 | 484 | 32 |
| [Keybinding](addons/Keybinding.md) | Keybinding editor (/keybind) for input actions across account, character and default key sets. | 1317 | 277 | 5 |
| [Leaderboards](addons/Leaderboards.md) | Leaderboard window for PvP (rated 3v3 arena, per-class battleground) and PvE (prime dungeon and expedition times and medals). | 698 | 344 | 4 |
| [LevelUpUnlocks](addons/LevelUpUnlocks.md) | Level-up / path-level-up reminder pop-ups and a permanent 'what unlocks at level N' browser with replay. | 474 | 185 | 7 |
| [LootConfirm](addons/LootConfirm.md) | Bind-on-pickup confirmation list shown while grouped. The player confirms each BoP item before looting it. | 256 | 79 | 3 |
| [LootNotificationWindow](addons/LootNotificationWindow.md) | Two HUD floaters. LootStack shows the player's own looted items and credits. LootNotifications shows items looted by other units. | 519 | 113 | 2 |
| [LoreWindow](addons/LoreWindow.md) | Lore window with per-zone datacubes, tales and journals and their completion counts; also hosts the Galactic Archive. | 696 | 414 | 9 |
| [Macros](addons/Macros.md) | Macro editor and list (/macros); also registers /reloadui. | 457 | 134 | 4 |
| [Mail](addons/Mail.md) | Inbox list, read-message windows and the compose window. Handles taking attachments and money, paying or refusing COD, returning, deleting and replying. | 1847 | 596 | 20 |
| [MarketplaceAuction](addons/MarketplaceAuction.md) | Item auction house: category/search browsing with paging, sort and property filters; bid/buyout; posting new auctions. | 1688 | 1023 | 16 |
| [MarketplaceCREDD](addons/MarketplaceCREDD.md) | CREDD exchange: buy/sell CREDD now or via orders for in-game credits, with market stats and a transaction log. | 543 | 249 | 9 |
| [MarketplaceCommodity](addons/MarketplaceCommodity.md) | Commodities exchange: Buy Now / Buy Order / Sell Now / Sell Order tabs for stackable commodity items with live top-of-book prices. | 1297 | 701 | 10 |
| [MarketplaceListings](addons/MarketplaceListings.md) | My Listings window aggregating the player's item auctions/bids, commodity buy/sell orders and CREDD orders, with cancel buttons. | 766 | 355 | 21 |
| [MasterCraftsman](addons/MasterCraftsman.md) | Master Craftsman NPC window listing owned universal schematic items (e.g. crafting vouchers) and starting a universal circuit craft. | 233 | 79 | 3 |
| [MasterLoot](addons/MasterLoot.md) | Master-loot assignment window for the master looter, plus a read-only list for other looters showing the items awaiting assignment. | 479 | 166 | 5 |
| [MatchMaker](addons/MatchMaker.md) | Three scripts in one addon. MatchMaker.lua is the Content Finder (group finder) window: queue selection, the queue-status window, the 'match found' popup, in-m… | 4648 | 1835 | 43 |
| [MatchTracker](addons/MatchTracker.md) | HUD tracker for PvP matches. It shows the match timer, the Walatiki (CTF) mask state, Hold the Line round and progress, the deathmatch lives pool, and the vict… | 898 | 245 | 21 |
| [MessageManager](addons/MessageManager.md) | Central queue and scheduler for text floaters, so overlapping messages of the same type and location do not collide. | 483 | 21 | 3 |
| [MiniMap](addons/MiniMap.md) | Minimap: units, quest/path/event objectives, group members, nav point, harvest nodes, ghost mode, clock and zone name. | 1929 | 361 | 55 |
| [MountCustomization](addons/MountCustomization.md) | Collectibles tab listing mounts and hoverboards, with a preview and flair customization per slot. | 490 | 224 | 7 |
| [NCCB](addons/NCCB.md) | Legacy non-combat cast bar timing minigame (positive, negative or bouncing progress with sweet-spot boxes). | 450 | 142 | 2 |
| [Nameplates](addons/Nameplates.md) | Overhead nameplates: name/title/guild, health, shield and absorb bars, cast bar, CC state and reward icons. | 1505 | 358 | 16 |
| [NeedVsGreed](addons/NeedVsGreed.md) | Need/Greed/Pass roll popup for group loot, plus loot-channel messages for roll results. | 275 | 102 | 7 |
| [NeighborList](addons/NeighborList.md) | The Neighbors tab of the Social panel: lists neighbors and roommates; handles adding by name, permission changes, visiting, and accepting or declining neighbor… | 633 | 236 | 10 |
| [NonCombatSpellbook](addons/NonCombatSpellbook.md) | Spellbook for non-combat abilities: Misc-tag spells (recalls, mounts and similar) and game commands (sprint, dash, interact, path action, scanbot) that can be… | 316 | 93 | 6 |
| [ObjectiveTracker](addons/ObjectiveTracker.md) | Container for the right-side tracker; other trackers (quests, paths, events, contracts) register into it. | 597 | 231 | 12 |
| [OptionsInterface](addons/OptionsInterface.md) | The 'Interface' options panel (HUD preferences, callouts, duel and challenge-sharing prefs) and the window-management system that saves HUD window positions. | 816 | 372 | 11 |
| [PathExplorerContent](addons/PathExplorerContent.md) | Explorer path mission UIs: power maps (claim/race), scavenger hunts and hint display. | 575 | 289 | 13 |
| [PathFrame](addons/PathFrame.md) | HUD button for the active path ability, with a picker to swap which path ability sits in the path slot. | 309 | 64 | 8 |
| [PathScientistContent](addons/PathScientistContent.md) | Scientist scanbot customization (name, profile, flair) and the experimentation minigame. | 758 | 473 | 10 |
| [PathSettlerContent](addons/PathSettlerContent.md) | Settler mission UIs: infrastructure status and depot/hub resource displays. | 434 | 207 | 6 |
| [PathSoldierContent](addons/PathSoldierContent.md) | Soldier holdout HUD (waves, timers, deaths) and whack-a-mole burrow events. | 451 | 270 | 9 |
| [PathTracker](addons/PathTracker.md) | Path missions section of the objective tracker: active and unlocked missions per episode, with mission-specific widgets (power map, scan data, holdout). | 2008 | 718 | 29 |
| [PlayerPath](addons/PlayerPath.md) | Path window: path level and XP, episodes and missions, path rewards, and switching or unlocking paths. | 1177 | 527 | 12 |
| [PopupText](addons/PopupText.md) | Center-screen banner for episode and path alerts. | 176 | 80 | 3 |
| [PreGame/AccountServices](addons/PreGame-AccountServices.md) | Character-select account services: paid rename, realm transfer (free and paid), PTR character copy, CREDD redemption, trusted-IP management and claiming escrow… | 957 | 469 | 14 |
| [PreGame/Character](addons/PreGame-Character.md) | The core front-end controller: realm queue screen, character list reception, the character creation wizard (race, class, path, faction, gender, customization,… | 4552 | 1921 | 15 |
| [PreGame/CharacterSelection](addons/PreGame-CharacterSelection.md) | Character select screen: list with portraits, enter world, delete (type the name to confirm), forced rename, realm button, store and entitlement-based slot cou… | 1164 | 721 | 13 |
| [PreGame/Credits](addons/PreGame-Credits.md) | Scrolling game credits on the front end. | 243 | 60 | 3 |
| [PreGame/Login](addons/PreGame-Login.md) | Login screen backdrop: 3D scene (map 1559), music, client version string, last realm messages and network status overlay. | 132 | 41 | 2 |
| [PreGame/Microstore](addons/PreGame-Microstore.md) | Front-end store used from character select (NCoin and Omnibit offers, top-up, needs-funds dialogs). | 849 | 347 | 12 |
| [PreGame/RealmSelect](addons/PreGame-RealmSelect.md) | Realm list with All/PvE/PvP/'my characters' filters, sorting, population and status, and message of the day. | 508 | 188 | 4 |
| [PrimalMatrix](addons/PrimalMatrix.md) | Primal Matrix (elder-game hex node grid) allocation window with an essence exchange (transducer). | 1170 | 574 | 9 |
| [ProgressLog](addons/ProgressLog.md) | The Codex container window that tabs between Quest Log, Achievements, Challenges and Path. | 224 | 70 | 12 |
| [ProtectedAddons/AccountInventory](addons/ProtectedAddons-AccountInventory.md) | Account inventory dialog hosted inside the store frame (ShowDialog "AccountInventory"). It lists account currencies, account-bound items and pending (escrow) i… | 1277 | 480 | 9 |
| [ProtectedAddons/Gacha](addons/ProtectedAddons-Gacha.md) | Overlay controls for the Fortunes card-flip lockbox scene: coin count, reward list, buy button and 'view rewards'. The card scene itself is driven by C++. | 357 | 120 | 14 |
| [ProtectedAddons/Options](addons/ProtectedAddons-Options.md) | Protected system options screen (toc OptionsScreen=1): video, sound, controls and targeting console variables, the addon manager, camp and exit. | 2836 | 1221 | 4 |
| [ProtectedAddons/Storefront](addons/ProtectedAddons-Storefront.md) | The in-game cash shop (Storefront.lua) plus its modal sub-dialogs: AddFunds (buying NCoins and converting to Protobucks), History (purchase history), Loyalty (… | 4890 | 2010 | 38 |
| [Protogames](addons/Protogames.md) | Protogames Academy dungeon scoring HUD: total and room points, multiplier, boss medal states and point tally pop-ups. | 232 | 54 | 5 |
| [PublicEventStats](addons/PublicEventStats.md) | Scoreboard and summary windows: live and final PvP or non-combat event scoreboards, the adventure/dungeon end summary, the dungeon medal breakdown, and warplot… | 1127 | 394 | 12 |
| [PublicEventVote](addons/PublicEventVote.md) | Popup for group votes during public events, with a countdown, the options, the tally and the winning choice. | 242 | 122 | 4 |
| [PubliceventTracker](addons/PubliceventTracker.md) | Objective-tracker section that lists active public events (except LiveEvent) with timers and objective progress. Completed events stay listed with a stats call… | 1089 | 374 | 10 |
| [PvPKillBoard](addons/PvPKillBoard.md) | Kill feed shown during PvP matches (also opened with /killboard). | 188 | 57 | 3 |
| [QuestLog](addons/QuestLog.md) | Quest log (codex). Server-facing parts: abandon, share and accept-share, hide/ignore, track, and quest state refreshes. | 1588 | 801 | 10 |
| [QuestTracker](addons/QuestTracker.md) | Quest section of the objective tracker: tracked episodes and quests with objectives, timers, call-backs and distance sorting. | 1825 | 663 | 22 |
| [RaidFrameBase](addons/RaidFrameBase.md) | Raid frames: member health and shields, roles, marks, ready check, master-loot indicator, leave group and go to instance. | 1173 | 440 | 17 |
| [RaidFrameLeaderOptions](addons/RaidFrameLeaderOptions.md) | Raid leader management grid: promote, kick, assistant, main tank and main assist, and role locking. | 264 | 140 | 2 |
| [RaidFrameMasterLoot](addons/RaidFrameMasterLoot.md) | Raid loot-rules editor: normal and threshold distribution rules, quality threshold and harvest rule. | 199 | 48 | 2 |
| [RaidFrameReady](addons/RaidFrameReady.md) | Ready-check popup ('Are you ready?') and the live results bar for groups and raids. | 207 | 90 | 3 |
| [RealmBankViewer](addons/RealmBankViewer.md) | Account-shared realm bank window gated by entitlements. | 355 | 109 | 8 |
| [RecallFrame](addons/RecallFrame.md) | Recall button with a menu of recall destinations (bind point, house, warplot, Illium, Thayd) and service-token skip-cooldown costs. | 401 | 114 | 10 |
| [ReportPlayer](addons/ReportPlayer.md) | Report-player dialog for units, chat lines, mail, invites (friend, guild, circle, neighbor, group, warparty, arena), trades and PvP participants. | 323 | 209 | 12 |
| [Reputation](addons/Reputation.md) | Reputation tab inside the Character window: a faction tree with level bars. | 344 | 142 | 3 |
| [ResourceConversion](addons/ResourceConversion.md) | Resource conversion NPC window: convert items/account currency into other items or reputation in multiples of a source count. | 312 | 175 | 5 |
| [RewardIcons](addons/RewardIcons.md) | Shared helper that draws the unit reward icons (quest, challenge, path, public event, rival/friend) used by Nameplates and TargetFrame. | 506 | 145 | 2 |
| [RuneSets](addons/RuneSets.md) | Character-window panel listing active rune set bonuses from equipped items. | 123 | 38 | 4 |
| [Runecrafting](addons/Runecrafting.md) | Engraving station / runecrafting window: create runes from rune schematics (element and set tabs) and manage rune slots on equipment (install, add slot, reroll… | 1337 | 633 | 12 |
| [Sabotage](addons/Sabotage.md) | Daggerstone Pass (Sabotage battleground) HUD: team health, control points and bomb carrier timers. | 333 | 121 | 5 |
| [ServiceTokenConfirmation](addons/ServiceTokenConfirmation.md) | Shared confirmation pop-up for paying with Service Tokens (or other currency). Other addons call it through GenericEvent_ServiceTokenPrompt. It also prompts au… | 222 | 71 | 5 |
| [SocialPanel](addons/SocialPanel.md) | The Social window frame: splash page and tabs for Contacts (FriendsList), Neighbors, Community, Guild and up to 5 Circles. It lazily initializes the sub-addons. | 453 | 185 | 25 |
| [SprintMeter](addons/SprintMeter.md) | Sprint stamina and dash charge meter near the player. | 261 | 108 | 9 |
| [StoryPanel](addons/StoryPanel.md) | Scripted story text panels in several styles (bubble, low, center, fullscreen, whiteout, urgent, blackout, informational). | 205 | 49 | 3 |
| [Stuck](addons/Stuck.md) | The /stuck window: recall to bind point, recall to house, or die and respawn, each with a cooldown. | 135 | 58 | 1 |
| [SuggestedMenu](addons/SuggestedMenu.md) | Name autocomplete dropdown for text boxes (friends, account friends, group members, neighbors, recent contacts). | 780 | 86 | 14 |
| [SupplySatchel](addons/SupplySatchel.md) | Tradeskill materials satchel: category grid of crafting materials with counts vs max stack, drag in from bags, click to take out. | 454 | 152 | 8 |
| [TargetFrame](addons/TargetFrame.md) | Unit frames for the player, target, target-of-target and focus: health, shield, absorb, cast bar, buffs, PvP flag, scanbot. | 1840 | 593 | 8 |
| [TaxiMap](addons/TaxiMap.md) | Taxi vendor flight map and Rapid Transport (teleport anywhere) map, plus the shuttle confirmation prompt. | 948 | 322 | 14 |
| [ToolTips](addons/ToolTips.md) | Builds all item, spell, buff, housing-buff and signature tooltips, plus world unit tooltips. | 2861 | 1175 | 4 |
| [TradeskillTrainer](addons/TradeskillTrainer.md) | Tradeskill trainer NPC window: learn a tradeskill, or swap one of the two active tradeskills (with cost and relearn cooldown). | 230 | 166 | 3 |
| [Tradeskills](addons/Tradeskills.md) | Tradeskill container window with three tabs: Schematics list (TradeskillSchematics), tech-tree achievements (TradeskillTree) and Talents (TradeskillTalents). | 1826 | 972 | 19 |
| [Trading](addons/Trading.md) | Player-to-player secure trade: invite dialog, 8 item slots per side, money offer, commit/accept, decline/error notices. | 616 | 212 | 12 |
| [Tutorial](addons/Tutorial.md) | Tutorial pop-ups and anchored callouts (TutorialPrompts) and the /tutorials browser (TutorialMenu). | 1333 | 554 | 11 |
| [Util](addons/Util.md) | Shared Lua utilities loaded for other addons: string and time helpers, TableUtil:Copy, a Queue class, a Promise implementation and the ItemWindowSubclass windo… | 613 | 36 | 0 |
| [VanityPets](addons/VanityPets.md) | Collectibles tab listing vanity pets (known and unknown) with a model preview and summon/dismiss. | 336 | 119 | 6 |
| [Vendor](addons/Vendor.md) | NPC vendor window with Buy, Sell, Buyback and Repair tabs, stock limits, alt currencies, restocking-fee warning, guild repair and auto-sell-junk option. | 1627 | 598 | 14 |
| [Warparty](addons/Warparty.md) | Warparty roster and info window (rating, mercenary flag, ranks), warparty registration, and the warplot battle crate (WarpartyBattle) that lists boss tokens. | 1524 | 650 | 20 |
| [WarpartyBank](addons/WarpartyBank.md) | Warparty bank: tabs, item moves, permissions and war-coin display. It reuses the guild bank form. | 684 | 315 | 11 |
| [Warplots](addons/Warplots.md) | HUD for Warplot matches: team energy bars, nanopack currency, generator health and control-point ownership. | 203 | 76 | 3 |
| [WelcomeWindow](addons/WelcomeWindow.md) | Tabbed login splash with sub-addons: Overview, DailyRewards (login rewards and premium lockbox key), LiveEvents, StoreContent (store banners), SuggestedContent… | 2363 | 806 | 29 |
| [Who](addons/Who.md) | Who window with two tabs: /who search results and nearby players (from the units the client knows about). | 519 | 120 | 16 |
| [XPBar](addons/XPBar.md) | Experience bar and HUD stats: XP and rested XP, elder points and gems after the level cap, path XP, currencies, bag slots, PvP flag and premium tier. | 724 | 311 | 20 |
| [ZoneCompletion](addons/ZoneCompletion.md) | Zone-map side panel showing zone and world completion percentages broken down by completion type and path. | 303 | 147 | 6 |
| [ZoneMap](addons/ZoneMap.md) | World, continent and zone map: quest and public-event regions, path missions, challenges, group members, nav point, city directions, hex-group overlays and lev… | 4045 | 1132 | 95 |
| `ApolloModule.lua` |  | 38 | 0 | 0 |
| `CombatFloaterConfig.lua` |  | 1927 | 455 | 1 |
| `Houston/LuaTemplate.lua` |  | 218 | 33 | 1 |
| `PlayerTicket/PlayerTicket.lua` |  | 287 | 113 | 5 |
