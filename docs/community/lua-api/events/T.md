# Events: T

[← Events overview](../events.md) · [Index](../index.md) · [Server feature guide](../server-feature-guide.md)

[A](A.md) · [B](B.md) · [C](C.md) · [D](D.md) · [E](E.md) · [F](F.md) · [G](G.md) · [H](H.md) · [I](I.md) · [K](K.md) · [L](L.md) · [M](M.md) · [N](N.md) · [O](O.md) · [P](P.md) · [Q](Q.md) · [R](R.md) · [S](S.md) · **T** · [U](U.md) · [V](V.md) · [W](W.md) · [Z](Z.md)

<a id="ev-talentrespecpointschanged"></a>
### TalentRespecPointsChanged

*flags: Deprecated, NotStandard*

*Developer note (from the docs):* Does not appear to be called anywhere in code.

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-talentschanged"></a>
### TalentsChanged

*flags: Deprecated, NotStandard*

*Developer note (from the docs):* Not called in code.

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-targetedbyunit"></a>
### TargetedByUnit

*flags: NotStandard*

Fires whenever the player's threat is increased with a hostile NPC to the point that it targets the player. This only fires for the person being targeted.

| Parameter | Type | Description |
|---|---|---|
| `unitTargeting` | unit | The unit that is targeting the player. |

*Developer note (from the docs):* The logic on when this is fired seems kinda really odd...

*Argument types passed by the client binary:* `U` → (Unit)

**Trigger:** traced (direct)
- server message `ServerEntityThreatUpdate` (0x90A) — handler fires it directly
- server message `ServerEntityTargetUnit` (0x908) — handler fires it through 2 helper calls

**Registered by:** no shipped addon

<a id="ev-targetthreatlistupdated"></a>
### TargetThreatListUpdated

*flags: NotStandard*

Fires whenever the threat list for the targeted unit updates. This is fired to any character that is targeting the unit whose threat table was updated.

| Parameter | Type | Description |
|---|---|---|
| `unitTarget1` | Unit | The player at the top of the threat list. |
| `nTarget1Threat` | Integer | unitTarget1's threat vs. the target unit. |
| `unitTarget2` | Unit | The unit with the second highest threat against the target unit. |
| `nTarget2Threat` | Integer | unitTarget2's threat vs. the target unit. |
| `unitTarget3` | Unit | The unit with the third highest threat against the target unit. |
| `nTarget3Threat` | Integer | unitTarget3's threat vs. the target unit. |
| `unitTarget4` | Unit | The player with the fourth highest threat against the target unit. |
| `nTarget4Threat` | Integer | unitTarget4's threat vs. the target unit. |
| `unitTarget5` | Unit | The unit with the fifth highest threat against the target unit. |
| `nTarget5Threat` | Integer | unitTarget5's threat vs. the target unit. |

*Developer note (from the docs):* Why does this not pass out an array?

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-targetunitchanged"></a>
### TargetUnitChanged

*documented under [Unit](../libraries/Unit.md#ev-targetunitchanged); flags: Incomplete*

An event that is fired whenever the player changes their target

| Parameter | Type | Description |
|---|---|---|
| `unitTarget` | Unit | The unit's new target |

*Argument types passed by the client binary:* `U` → (Unit)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [ContextMenuPlayer](../addons/ContextMenuPlayer.md), [HUDAlerts](../addons/HUDAlerts.md), [Nameplates](../addons/Nameplates.md), [TargetFrame](../addons/TargetFrame.md)

<a id="ev-taxiwindowclose"></a>
### TaxiWindowClose

Fires whenever the player interacts with another NPC, calls the Event_CancelTaxiVendor() function, or moves too far from a taxi NPC while interacting with it. This is only sent to the person that triggered the event.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client (NPC interaction)
- fired by the client when an NPC interaction of type `FlightPathSettler` (0x2E) closes (e.g. `ServerInteractionChange` for the current unit) ([table](../server-feature-guide.md#npc-interactions))
- fired by the client when an NPC interaction of type `FlightPathNew` (0x2F) closes (e.g. `ServerInteractionChange` for the current unit) ([table](../server-feature-guide.md#npc-interactions))
- fired by the client when an NPC interaction of type `FlightPath` (0x30) closes (e.g. `ServerInteractionChange` for the current unit) ([table](../server-feature-guide.md#npc-interactions))

**Registered by:** [TaxiMap](../addons/TaxiMap.md)

<a id="ev-test-mousereturnsignal"></a>
### Test_MouseReturnSignal

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Dialog](../addons/Dialog.md)

**Registered by:** no shipped addon

<a id="ev-textmessage"></a>
### TextMessage

*documented under [Apollo](../libraries/Apollo.md#ev-textmessage); flags: Deprecated*

| Parameter | Type | Description |
|---|---|---|
| `iType` | Integer |  |
| `strMessage` | String |  |

*Developer note (from the docs):* The only place we were calling this has been commented out. It is no longer in use.

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-tickclaimcount"></a>
### TickClaimCount

*flags: Incomplete*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [ProtectedAddons/Gacha](../addons/ProtectedAddons-Gacha.md)

<a id="ev-tickettobugdialog"></a>
### TicketToBugDialog

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: `PlayerTicket/PlayerTicket.lua`

**Registered by:** [ErrorDialog](../addons/ErrorDialog.md)

<a id="ev-toggleabilitieswindow"></a>
### ToggleAbilitiesWindow

Fires whenever the player presses the key bound to toggle the Limited Action Set Builder. This is only fired for the player who pressed the keybind.

| Parameter | Type | Description |
|---|---|---|
| `bShow` | Boolean | Whether the Limited Action Set Builder should be shown or not. |

*Argument types passed by the client binary:* `b` → (Boolean)

**Trigger:** client (NPC interaction)
- fired by the client when an NPC interaction of type `Trainer` (0x2A) opens (the client also sends `ClientEntityInteract`) ([table](../server-feature-guide.md#npc-interactions))
- also fired synchronously by Lua API call: `ZoneMapWindow.ToggleAbilitiesWindow`

**Registered by:** [Abilities](../addons/Abilities.md), [AbilityVendor](../addons/AbilityVendor.md)

<a id="ev-toggleaccountinventorywindow"></a>
### ToggleAccountInventoryWindow

*flags: Incomplete*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [AccountInventory](../addons/AccountInventory.md)

<a id="ev-toggleachievementwindow"></a>
### ToggleAchievementWindow

Fires whenever the player presses the keybinding tied to the achievements window or the Event_ToggleAchievementWindow() function is called from the UI.. This is only fired for the player who clicked the keybinding.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 2 places that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).
- also fired synchronously by Lua API call: `Global.Event_ToggleAchievementWindow`

**Registered by:** [ProgressLog](../addons/ProgressLog.md)

<a id="ev-toggleauctionlist"></a>
### ToggleAuctionList

Fires whenever the player presses the keybinding tied to the Marketplace Listings. This event is only fired for the player who presses the keybind.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** no shipped addon

<a id="ev-toggleauctionwindow"></a>
### ToggleAuctionWindow

Fires when the player interacts with an auctioneer NPC. This is only fired for the player who pressed the keybinding.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client (NPC interaction)
- fired by the client when an NPC interaction of type `ItemAuctionhouse` (0x4C) opens (the client also sends `ClientEntityInteract`) ([table](../server-feature-guide.md#npc-interactions))

**Registered by:** [MarketplaceAuction](../addons/MarketplaceAuction.md)

<a id="ev-togglebank"></a>
### ToggleBank

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [BankViewer](../addons/BankViewer.md)

<a id="ev-toggleblockbarsvisibility"></a>
### ToggleBlockBarsVisibility

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Abilities](../addons/Abilities.md)

**Registered by:** no shipped addon

<a id="ev-togglechallengeoptions"></a>
### ToggleChallengeOptions

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [Challenges](../addons/Challenges.md)

<a id="ev-togglechallengeswindow"></a>
### ToggleChallengesWindow

*flags: Deprecated*

*Developer note (from the docs):* This does not seem to be called.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).
- fired from Lua by shipped addons via `Event_FireGenericEvent`: [Challenges](../addons/Challenges.md), [HUDAlerts](../addons/HUDAlerts.md)

**Registered by:** [ProgressLog](../addons/ProgressLog.md)

<a id="ev-togglecharacterwindow"></a>
### ToggleCharacterWindow

Fires whenever the player presses the keybinding tied to the character window. This is only received by the player who pressed the button

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).
- fired from Lua by shipped addons via `Event_FireGenericEvent`: [HUDAlerts](../addons/HUDAlerts.md), [XPBar](../addons/XPBar.md)

**Registered by:** [Character](../addons/Character.md), [RuneSets](../addons/RuneSets.md)

<a id="ev-togglecodex"></a>
### ToggleCodex

Fires whenever the player presses the keybind tied to the Codex menu or called Event_ToggleCodex() from the UI. This event is only fired for the player who pressed the keybinding.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 2 places that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).
- also fired synchronously by Lua API call: `Global.Event_ToggleCodex`
- fired from Lua by shipped addons via `Event_FireGenericEvent`: [PlayerPath](../addons/PlayerPath.md), [QuestLog](../addons/QuestLog.md)

**Registered by:** [ProgressLog](../addons/ProgressLog.md)

<a id="ev-togglecollectibleswindow"></a>
### ToggleCollectiblesWindow

*flags: Incomplete*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [Collectables](../addons/Collectables.md)

<a id="ev-togglecontractswindow"></a>
### ToggleContractsWindow

*flags: Incomplete*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [Contracts](../addons/Contracts.md)

<a id="ev-togglecreddexchangewindow"></a>
### ToggleCREDDExchangeWindow

Fires when the player interacts with a CREDD Exchange NPC.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client (NPC interaction)
- fired by the client when an NPC interaction of type `CREDDExchange` (0x52) opens (the client also sends `ClientEntityInteract`) ([table](../server-feature-guide.md#npc-interactions))

**Registered by:** [MarketplaceCREDD](../addons/MarketplaceCREDD.md)

<a id="ev-toggleerrordialog"></a>
### ToggleErrorDialog

Fires whenever a Lua error occurs. This is only received by the client that the error occurred on.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).
- also fired synchronously by Lua API call: `ZoneMapWindow.ReportError`

**Registered by:** [ErrorDialog](../addons/ErrorDialog.md)

<a id="ev-toggleframerate"></a>
### ToggleFramerate

Fires whenever the player toggles the framerate display (Ctrl + F by default). This is only fired for the client where the key combination was pressed.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [FloatText](../addons/FloatText.md)

<a id="ev-togglegalacticarchivewindow"></a>
### ToggleGalacticArchiveWindow

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [LoreWindow](../addons/LoreWindow.md)

**Registered by:** [GalacticArchive](../addons/GalacticArchive.md)

<a id="ev-toggleghostmodemap"></a>
### ToggleGhostModeMap

*flags: Deprecated, NotTested*

Fired whenever the player presses the button to toggle the ghost mode. This is only fired for the player.

*Developer note (from the docs):* Could not get this to fire.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [MiniMap](../addons/MiniMap.md), [ZoneMap](../addons/ZoneMap.md)

<a id="ev-togglegroupfinder"></a>
### ToggleGroupFinder

Fires whenever the player presses the key bound to the GroupFinder UI. This event is only received by the player who pressed the keybinding.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [MatchMaker](../addons/MatchMaker.md)

<a id="ev-togglegroupsharedbag"></a>
### ToggleGroupSharedBag

*flags: Deprecated*

*Developer note (from the docs):* Group Shared Bag is depricated.

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-togglegroupswindow"></a>
### ToggleGroupsWindow

*flags: Deprecated*

*Developer note (from the docs):* This doesn't appear to be called from anywhere in code.

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-toggleguild"></a>
### ToggleGuild

Fired whenever the player presses the keybinding tied to the Guild UI. This event is only handled by the player who pressed the keybinding.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [SocialPanel](../addons/SocialPanel.md)

<a id="ev-toggleholowardrobewindow"></a>
### ToggleHoloWardrobeWindow

*flags: Incomplete*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [Costumes](../addons/Costumes.md)

<a id="ev-toggleinventory"></a>
### ToggleInventory

Fires whenever the player presses the key bound to the Inventory. This is only received by the player who pressed the key.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 2 places that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).
- also fired synchronously by Lua API call: `ZoneMapWindow.ToggleInventory`

**Registered by:** [Inventory](../addons/Inventory.md)

<a id="ev-toggleitemcontextmenu"></a>
### ToggleItemContextMenu

*flags: Incomplete*

*Argument types passed by the client binary:* `O` → (Item)

**Trigger:** client-internal
- fired from client code in 2 places that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [ContextMenuItem](../addons/ContextMenuItem.md)

<a id="ev-toggleleaderboardswindow"></a>
### ToggleLeaderboardsWindow

*Not in the client's bundled docs.*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [Leaderboards](../addons/Leaderboards.md)

<a id="ev-togglelevelupunlocks"></a>
### ToggleLevelUpUnlocks

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [LevelUpUnlocks](../addons/LevelUpUnlocks.md)

<a id="ev-togglelevelupunlockwindow"></a>
### ToggleLevelUpUnlockWindow

*flags: Incomplete*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [LevelUpUnlocks](../addons/LevelUpUnlocks.md)

<a id="ev-togglelistingsfromauctionhouse"></a>
### ToggleListingsFromAuctionHouse

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [MarketplaceAuction](../addons/MarketplaceAuction.md)

**Registered by:** [MarketplaceListings](../addons/MarketplaceListings.md)

<a id="ev-togglelistingsfromcommodities"></a>
### ToggleListingsFromCommodities

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [MarketplaceListings](../addons/MarketplaceListings.md)

<a id="ev-togglelistingsfromcredd"></a>
### ToggleListingsFromCREDD

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [MarketplaceCREDD](../addons/MarketplaceCREDD.md)

**Registered by:** [MarketplaceListings](../addons/MarketplaceListings.md)

<a id="ev-togglemacroswindow"></a>
### ToggleMacrosWindow

*flags: Incomplete*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [Macros](../addons/Macros.md)

<a id="ev-togglemailwindow"></a>
### ToggleMailWindow

Fires whenever the player presses the key bound to Mail. This event is only handled by the player who pressed the key.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 2 places that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).
- also fired synchronously by Lua API call: `Global.Event_ToggleMailWindow`

**Registered by:** [Mail](../addons/Mail.md)

<a id="ev-togglemarketplacewindow"></a>
### ToggleMarketplaceWindow

Fires whenever the player interacts with a Commodities Marketplace NPC. This is only handled by the player who triggered the event.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client (NPC interaction)
- fired by the client when an NPC interaction of type `CommodityMarketplace` (0x4B) opens (the client also sends `ClientEntityInteract`) ([table](../server-feature-guide.md#npc-interactions))

**Registered by:** [MarketplaceCommodity](../addons/MarketplaceCommodity.md)

<a id="ev-togglenoncombatabilitieswindow"></a>
### ToggleNonCombatAbilitiesWindow

*flags: Incomplete*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [NonCombatSpellbook](../addons/NonCombatSpellbook.md)

<a id="ev-togglenoncombatspellbook"></a>
### ToggleNonCombatSpellbook

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [NonCombatSpellbook](../addons/NonCombatSpellbook.md)

<a id="ev-toggleplayerticketwindow"></a>
### TogglePlayerTicketWindow

Fires whenever the player types the slash command to open the Player Ticket Window. It is only handled by the player who used the command.

**Trigger:** unknown

**Registered by:** `PlayerTicket/PlayerTicket.lua`

<a id="ev-toggleprimalmatrix"></a>
### TogglePrimalMatrix

*Not in the client's bundled docs.*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [PrimalMatrix](../addons/PrimalMatrix.md)

<a id="ev-toggleprogresslog"></a>
### ToggleProgressLog

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [ProgressLog](../addons/ProgressLog.md)

<a id="ev-togglequestlog"></a>
### ToggleQuestLog

Fires whenever the UI calls the Event_ToggleQuestLog() function or the player presses the key bound to the quest log. This is only sent to the player that fired it.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 2 places that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).
- also fired synchronously by Lua API call: `Global.Event_ToggleQuestLog`
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [ContextMenuPlayer](../addons/ContextMenuPlayer.md)

**Registered by:** [ProgressLog](../addons/ProgressLog.md)

<a id="ev-togglequestoptions"></a>
### ToggleQuestOptions

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [QuestTracker](../addons/QuestTracker.md)

<a id="ev-togglerealmbank"></a>
### ToggleRealmBank

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [RealmBankViewer](../addons/RealmBankViewer.md)

<a id="ev-togglereputationinterface"></a>
### ToggleReputationInterface

Fires whenever the UI calls Event_ToggleReputationWindow(). This is only fired to the player with the addon that called the function.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [Character](../addons/Character.md)

<a id="ev-toggleshowchallenges"></a>
### ToggleShowChallenges

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [Challenges](../addons/Challenges.md)

<a id="ev-toggleshowcontracts"></a>
### ToggleShowContracts

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [ContractTracker](../addons/ContractTracker.md)

<a id="ev-toggleshowpathmissions"></a>
### ToggleShowPathMissions

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [PathTracker](../addons/PathTracker.md)

<a id="ev-toggleshowpathoptions"></a>
### ToggleShowPathOptions

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [PathTracker](../addons/PathTracker.md)

<a id="ev-toggleshowpublicevents"></a>
### ToggleShowPublicEvents

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [PubliceventTracker](../addons/PubliceventTracker.md)

<a id="ev-toggleshowquests"></a>
### ToggleShowQuests

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [QuestTracker](../addons/QuestTracker.md)

<a id="ev-togglesocialwindow"></a>
### ToggleSocialWindow

Fires whenever the player presses the key bound to the Social window. It is only sent to the player that pressed the button.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [SocialPanel](../addons/SocialPanel.md)

<a id="ev-togglestuckwindow"></a>
### ToggleStuckWindow

Fires whenever the player types /stuck while in game or the UI calls ShowStuckUI(). This event will only fire for the player who used the command or whose UI called the function.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [Stuck](../addons/Stuck.md)

<a id="ev-toggletradeskillinventoryfrombag"></a>
### ToggleTradeskillInventoryFromBag

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Inventory](../addons/Inventory.md)

**Registered by:** [SupplySatchel](../addons/SupplySatchel.md)

<a id="ev-toggletradeskills"></a>
### ToggleTradeskills

Fires whenever the player presses the key bound to Tradeskills. This only fires for the player that pressed the key.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [Tradeskills](../addons/Tradeskills.md)

<a id="ev-toggletradeskillsinventory"></a>
### ToggleTradeSkillsInventory

Fires whenever the ToggleTradeSkillsInventory() function is called from the UI. This is only sent to the player whose UI called the function.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).
- also fired synchronously by Lua API call: `ZoneMapWindow.ToggleTradeSkillsInventory`

**Registered by:** [SupplySatchel](../addons/SupplySatchel.md)

<a id="ev-togglewelcomewindow"></a>
### ToggleWelcomeWindow

*Not in the client's bundled docs.*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [WelcomeWindow](../addons/WelcomeWindow.md)

<a id="ev-togglewhowindow"></a>
### ToggleWhoWindow

*flags: Incomplete*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [Who](../addons/Who.md)

<a id="ev-togglezonemap"></a>
### ToggleZoneMap

Fires whenever the player presses the key bound to the Map. This event only fires for the player that pressed the key.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).
- fired from Lua by shipped addons via `Event_FireGenericEvent`: [MiniMap](../addons/MiniMap.md), [WelcomeWindow](../addons/WelcomeWindow.md), [ZoneMap](../addons/ZoneMap.md)

**Registered by:** [ZoneMap](../addons/ZoneMap.md)

<a id="ev-toplevelwindowmove"></a>
### TopLevelWindowMove

*documented under [Window](../libraries/Window.md#ev-toplevelwindowmove); flags: Incomplete*

**Trigger:** unknown

**Registered by:** [FriendsList](../addons/FriendsList.md), [OptionsInterface](../addons/OptionsInterface.md)

<a id="ev-tradeskillachievementcomplete"></a>
### TradeskillAchievementComplete

Fires whenever the player finishes an entry on a tradeskill's tech tree.

| Parameter | Type | Description |
|---|---|---|
| `idAchievement` | Integer | The id number for the achievement that the player earned. |

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** traced (direct)
- server message `ServerAchievementInit` (0x0AE) — handler fires it directly
- server message `ServerAchievementUpdate` (0x0AF) — handler fires it through 2 helper calls

**Registered by:** no shipped addon

<a id="ev-tradeskillachievementupdate"></a>
### TradeskillAchievementUpdate

Fires whenever progress is made on an entry in the player's tech tree.

| Parameter | Type | Description |
|---|---|---|
| `achUpdated` | Achievement | The tech tree entry that was updated. |
| `nCurrentProgress` | Integer | The progress the player has made towards completing the achievement. |
| `nProgressNeeded` | Integer | The total amount of progress needed to complete the achievement. |

*Argument types passed by the client binary:* `aii` → (Achievement, Integer, Integer)

**Trigger:** traced (direct)
- server message `ServerAchievementInit` (0x0AE) — handler fires it directly
- server message `ServerAchievementUpdate` (0x0AF) — handler fires it through 2 helper calls

**Registered by:** [CraftingSummaryScreen](../addons/CraftingSummaryScreen.md)

<a id="ev-tradeskillengravingstationclose"></a>
### TradeskillEngravingStationClose

Fires whenever the player interacts with another NPC or moves away from the Engraving Station while they are interacting with it.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client (NPC interaction)
- fired by the client when an NPC interaction of type `EngravingStation` (0x4F) closes (e.g. `ServerInteractionChange` for the current unit) ([table](../server-feature-guide.md#npc-interactions))

**Registered by:** [Runecrafting](../addons/Runecrafting.md)

<a id="ev-tradeskillengravingstationopen"></a>
### TradeskillEngravingStationOpen

Fires whenever the player interacts with an Engraving Station NPC.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client (NPC interaction)
- fired by the client when an NPC interaction of type `EngravingStation` (0x4F) opens (the client also sends `ClientEntityInteract`) ([table](../server-feature-guide.md#npc-interactions))

**Registered by:** [CraftingResume](../addons/CraftingResume.md)

<a id="ev-tradeskillfloater"></a>
### TradeSkillFloater

*Not in the client's bundled docs.*

*Argument types passed by the client binary:* `US` → (Unit, String)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [CraftingSummaryScreen](../addons/CraftingSummaryScreen.md), [FloatText](../addons/FloatText.md)

<a id="ev-tradeskilllearnedfromthor"></a>
### TradeskillLearnedFromTHOR

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [TradeskillTrainer](../addons/TradeskillTrainer.md)

**Registered by:** [Tradeskills](../addons/Tradeskills.md) (2)

<a id="ev-tradeskills-crafting"></a>
### TradeSkills_Crafting

*flags: Deprecated*

| Parameter | Type | Description |
|---|---|---|
| `text` | String |  |
| `percentComplete` | Integer |  |

*Developer note (from the docs):* Does not seem to be called anywhere in code

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-tradeskills-learned"></a>
### TradeSkills_Learned

Fires whenever the player learns a new crafting tradeskill. This does not get fired for learning Runecrafting or harvesting (Mining, Survivalist, Relic Hunter) tradeskills.

| Parameter | Type | Description |
|---|---|---|
| `eTradeskill` | CraftingLib.CodeEnumTradeskill | The tradeskill that was learned. |

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [Tradeskills](../addons/Tradeskills.md) (2)

<a id="ev-tradeskills-show"></a>
### TradeSkills_Show

*flags: Deprecated*

| Parameter | Type | Description |
|---|---|---|
| `schematicId` | Integer |  |

*Developer note (from the docs):* Does not seem to be called in code.

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-tradeskills-updatequantities"></a>
### TradeSkills_UpdateQuantities

*flags: Deprecated*

*Developer note (from the docs):* Does not seem to be called in code.

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-tradeskillsbreakdown-show"></a>
### TradeSkillsBreakdown_Show

| Parameter | Type | Description |
|---|---|---|
| `bShow` | Boolean |  |

*Developer note (from the docs):* Does not appear to be called in code.

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-tradeskillsigilresult"></a>
### TradeSkillSigilResult

Fires whenever the player attempts to add a rune to a rune slot on a piece of equipment.

| Parameter | Type | Description |
|---|---|---|
| `eResult` | CraftingLib.CodeEnumTradeskillResult | The result of the player's attempt to add a rune to a piece of equipment. |

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** traced (direct)
- server message `ServerTradeskillSigilResult` (0x85D) — handler fires it directly

**Registered by:** [ChatLog](../addons/ChatLog.md)

<a id="ev-tradeskillsitembreakdown-breakcompleted"></a>
### TradeSkillsItemBreakdown_BreakCompleted

*flags: Deprecated*

| Parameter | Type | Description |
|---|---|---|
| `success` | Boolean |  |

*Developer note (from the docs):* This does not appear to be called in code.

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-transferdestinationrealmlist"></a>
### TransferDestinationRealmList

*documented under [CharacterScreenLib](../libraries/CharacterScreenLib.md#ev-transferdestinationrealmlist); flags: DevOnly, Incomplete*

*Argument types passed by the client binary:* `T` → (Table)

**Trigger:** inferred from naming
- probably `ServerRealmList` (0x761), `ServerTransferDestinationRealmList` (0x862) (name match only; no handler path found)

**Registered by:** [PreGame/AccountServices](../addons/PreGame-AccountServices.md)

<a id="ev-treedoubleclick"></a>
### TreeDoubleClick

*documented under [TreeControl](../libraries/TreeControl.md#ev-treedoubleclick); flags: Incomplete*

| Parameter | Type | Description |
|---|---|---|
| `hNode` | Handle |  |

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-treenodecollapse"></a>
### TreeNodeCollapse

*documented under [TreeControl](../libraries/TreeControl.md#ev-treenodecollapse); flags: Incomplete*

| Parameter | Type | Description |
|---|---|---|
| `hNode` | Handle |  |

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-treenodeexpand"></a>
### TreeNodeExpand

*documented under [TreeControl](../libraries/TreeControl.md#ev-treenodeexpand); flags: Incomplete*

| Parameter | Type | Description |
|---|---|---|
| `hNode` | Handle |  |

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-treeselectionchanged"></a>
### TreeSelectionChanged

*documented under [TreeControl](../libraries/TreeControl.md#ev-treeselectionchanged); flags: Incomplete*

| Parameter | Type | Description |
|---|---|---|
| `hSelected` | Handle |  |
| `hPrevSelected` | Handle |  |

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-treeselectionchanging"></a>
### TreeSelectionChanging

*documented under [TreeControl](../libraries/TreeControl.md#ev-treeselectionchanging); flags: Incomplete*

| Parameter | Type | Description |
|---|---|---|
| `hNode` | Handle |  |
| `hSelected` | Handle |  |
| `bAllowed` | Boolean |  |

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-triggerdemooptions"></a>
### TriggerDemoOptions

*documented under [OptionsScreen](../libraries/OptionsScreen.md#ev-triggerdemooptions); flags: Incomplete*

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).
- also fired synchronously by Lua API calls: `PreGameLib.OnLoginOptions`, `PreGameLib.InvokeOptions`, `ZoneMapWindow.InvokeOptionsScreen`

**Registered by:** [ProtectedAddons/Options](../addons/ProtectedAddons-Options.md)

<a id="ev-trustediplistready"></a>
### TrustedIPListReady

*Not in the client's bundled docs.*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 2 places that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [PreGame/AccountServices](../addons/PreGame-AccountServices.md)

<a id="ev-tutorial-calloutclosed"></a>
### Tutorial_CalloutClosed

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Tutorial](../addons/Tutorial.md)

**Registered by:** [PrimalMatrix](../addons/PrimalMatrix.md)

<a id="ev-tutorial-hidecallout"></a>
### Tutorial_HideCallout

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addons via `Event_FireGenericEvent`: [Crafting](../addons/Crafting.md), [PrimalMatrix](../addons/PrimalMatrix.md)

**Registered by:** [Tutorial](../addons/Tutorial.md)

<a id="ev-tutorial-requestuianchor"></a>
### Tutorial_RequestUIAnchor

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Tutorial](../addons/Tutorial.md)

**Registered by:** [HUDAlerts](../addons/HUDAlerts.md) (2), [Abilities](../addons/Abilities.md), [ActionBarFrame](../addons/ActionBarFrame.md), [ActionBarShortcut](../addons/ActionBarShortcut.md), [CSI](../addons/CSI.md), [Challenges](../addons/Challenges.md), [Character](../addons/Character.md), [ClassResources](../addons/ClassResources.md), [Crafting](../addons/Crafting.md), [CraftingResume](../addons/CraftingResume.md), [Datachron](../addons/Datachron.md), [Dialog](../addons/Dialog.md), [InterfaceMenuList](../addons/InterfaceMenuList.md), [Inventory](../addons/Inventory.md), [LoreWindow](../addons/LoreWindow.md), [Mail](../addons/Mail.md), [MatchMaker](../addons/MatchMaker.md), [MiniMap](../addons/MiniMap.md), [ObjectiveTracker](../addons/ObjectiveTracker.md), [PathFrame](../addons/PathFrame.md), [PathTracker](../addons/PathTracker.md), [PrimalMatrix](../addons/PrimalMatrix.md), [ProgressLog](../addons/ProgressLog.md), [PubliceventTracker](../addons/PubliceventTracker.md), [QuestTracker](../addons/QuestTracker.md), [RecallFrame](../addons/RecallFrame.md), [SocialPanel](../addons/SocialPanel.md), [SprintMeter](../addons/SprintMeter.md), [TargetFrame](../addons/TargetFrame.md), [XPBar](../addons/XPBar.md)

<a id="ev-tutorial-showcallout"></a>
### Tutorial_ShowCallout

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addons via `Event_FireGenericEvent`: [Abilities](../addons/Abilities.md), [ActionBarFrame](../addons/ActionBarFrame.md), [ActionBarShortcut](../addons/ActionBarShortcut.md), [CSI](../addons/CSI.md), [Challenges](../addons/Challenges.md), [Character](../addons/Character.md), [ClassResources](../addons/ClassResources.md), [Crafting](../addons/Crafting.md), [CraftingResume](../addons/CraftingResume.md), [Datachron](../addons/Datachron.md), [Dialog](../addons/Dialog.md), [HUDAlerts](../addons/HUDAlerts.md), [InterfaceMenuList](../addons/InterfaceMenuList.md), [Inventory](../addons/Inventory.md), [LoreWindow](../addons/LoreWindow.md), [Mail](../addons/Mail.md), [MatchMaker](../addons/MatchMaker.md), [MiniMap](../addons/MiniMap.md), [ObjectiveTracker](../addons/ObjectiveTracker.md), [PathFrame](../addons/PathFrame.md), [PathTracker](../addons/PathTracker.md), [PrimalMatrix](../addons/PrimalMatrix.md), [ProgressLog](../addons/ProgressLog.md), [PubliceventTracker](../addons/PubliceventTracker.md), [QuestTracker](../addons/QuestTracker.md), [RecallFrame](../addons/RecallFrame.md), [SocialPanel](../addons/SocialPanel.md), [SprintMeter](../addons/SprintMeter.md), [TargetFrame](../addons/TargetFrame.md), [XPBar](../addons/XPBar.md)

**Registered by:** [Tutorial](../addons/Tutorial.md)

<a id="ev-tutorialplaybackended"></a>
### TutorialPlaybackEnded

Fires whenever the VO for a tutorial ends.

**Trigger:** inferred from naming
- probably `ServerTutorial` (0x179) (name match only; no handler path found)

**Registered by:** [Tutorial](../addons/Tutorial.md)
