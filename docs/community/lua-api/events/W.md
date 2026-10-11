# Events: W

[← Events overview](../events.md) · [Index](../index.md) · [Server feature guide](../server-feature-guide.md)

[A](A.md) · [B](B.md) · [C](C.md) · [D](D.md) · [E](E.md) · [F](F.md) · [G](G.md) · [H](H.md) · [I](I.md) · [K](K.md) · [L](L.md) · [M](M.md) · [N](N.md) · [O](O.md) · [P](P.md) · [Q](Q.md) · [R](R.md) · [S](S.md) · [T](T.md) · [U](U.md) · [V](V.md) · **W** · [Z](Z.md)

<a id="ev-wakehereservicetokencompleted"></a>
### WakeHereServiceTokenCompleted

*documented under [ActionConfirmButton](../libraries/ActionConfirmButton.md#ev-wakehereservicetokencompleted); flags: Incomplete*

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-walletupdate"></a>
### WalletUpdate

*flags: NotTested, NotStandard*

Fires whenever the wallet tied to a player's account updates. The wallet is used to purchase microtransaction items.

| Parameter | Type | Description |
|---|---|---|
| `nAmount` | Integer | The amount of currency that was added to the player's wallet. |

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** traced (direct)
- server message `ServerWalletUpdate` (0x980) — handler fires it directly

**Registered by:** no shipped addon

<a id="ev-warpartybankerclose"></a>
### WarPartyBankerClose

Fires whenever the player interacts with another NPC or moves too far away while interacting with the warparty bank, or whenever the UI calls Event_CancelWarpartyBank()..

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client (NPC interaction)
- fired by the client when an NPC interaction of type `WarPartyBank` (0x49) closes (e.g. `ServerInteractionChange` for the current unit) ([table](../server-feature-guide.md#npc-interactions))

**Registered by:** no shipped addon

<a id="ev-warpartybankeropen"></a>
### WarPartyBankerOpen

Fires whenever the player interacts with the Warparty Bank.

*Argument types passed by the client binary:* `U` → (Unit)

**Trigger:** client (NPC interaction)
- fired by the client when an NPC interaction of type `WarPartyBank` (0x49) opens (the client also sends `ClientEntityInteract`) ([table](../server-feature-guide.md#npc-interactions))

**Registered by:** [WarpartyBank](../addons/WarpartyBank.md)

<a id="ev-warpartybattleclose"></a>
### WarPartyBattleClose

Fires whenever the player's UI reloads and they are not on a warplot or in a warplot match.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (indirect)
- server message `ServerHousingOwnership` (0x533) — handler fires it through 2 helper calls
- server message `ServerHousingNeighbourUpdate` (0x519) — handler fires it through 3 helper calls
- also fired synchronously by Lua API call: `HousingLib.RefreshUI`

**Registered by:** [Housing](../addons/Housing.md), [Warparty](../addons/Warparty.md)

<a id="ev-warpartybattleopen"></a>
### WarPartyBattleOpen

Fires whenever the player presses the Warparty Crate button in the Warplot UI.

| Parameter | Type | Description |
|---|---|---|
| `guildWarparty` | Guild | The warparty that the plot belongs to. |

**Trigger:** unknown

**Registered by:** [Housing](../addons/Housing.md), [Warparty](../addons/Warparty.md)

<a id="ev-warpartybosstokensupdated"></a>
### WarPartyBossTokensUpdated

Fires whenever a player uses a boss token during a Warplot match or the player adds a boss token to the Warparty Bank.

| Parameter | Type | Description |
|---|---|---|
| `guildWarparty` | Guild | The warparty whose boss tokens were updated. |

*Argument types passed by the client binary:* `Z` → (Guild)

**Trigger:** traced (direct)
- server message `ServerWarPartyBossTokens` (0x951) — handler fires it directly
- also fired synchronously by Lua API call: `GuildTypeLib.ListBossTokens`

**Registered by:** [Warparty](../addons/Warparty.md)

<a id="ev-warpartymatchresults"></a>
### WarPartyMatchResults

Fires when a Warplot match ends. This event is sent to every player involved in the match.

| Parameter | Type | Description |
|---|---|---|
| `arTeamResults` | Table[] |  Fields: `nRating` Integer; `nRepairCost` Integer; `nDestroyedPlugs` Integer; `nWarCoinsEarned` Integer |

*Argument types passed by the client binary:* `T` → (Table)

**Trigger:** traced (direct)
- server message `ServerWarPartyMatchResults` (0x954) — handler fires it directly

**Registered by:** [PublicEventStats](../addons/PublicEventStats.md)

<a id="ev-warpartyregistrarclose"></a>
### WarPartyRegistrarClose

*flags: Deprecated*

*Developer note (from the docs):* Depricated since this only happened when Warparty Registrars were NPCs

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client (NPC interaction)
- fired by the client when an NPC interaction of type `WarPartyRegistrar` (0x47) closes (e.g. `ServerInteractionChange` for the current unit) ([table](../server-feature-guide.md#npc-interactions))

**Registered by:** no shipped addon

<a id="ev-warpartyregistraropen"></a>
### WarPartyRegistrarOpen

*flags: Deprecated, NotStandard*

*Developer note (from the docs):* Depricated since this only happened when Warparty Registrars were NPCs

*Argument types passed by the client binary:* `U` → (Unit)

**Trigger:** client (NPC interaction)
- fired by the client when an NPC interaction of type `WarPartyRegistrar` (0x47) opens (the client also sends `ClientEntityInteract`) ([table](../server-feature-guide.md#npc-interactions))

**Registered by:** no shipped addon

<a id="ev-warplotbattlestatechanged"></a>
### WarplotBattleStateChanged

Fires when the player enters the warplot or when one of the warparty's plugs is destroyed.

**Trigger:** unknown

**Registered by:** [Warparty](../addons/Warparty.md)

<a id="ev-welcomewindow-closed"></a>
### WelcomeWindow_Closed

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [WelcomeWindow](../addons/WelcomeWindow.md)

**Registered by:** [WelcomeWindow](../addons/WelcomeWindow.md) (5)

<a id="ev-welcomewindow-enabletab"></a>
### WelcomeWindow_EnableTab

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [WelcomeWindow](../addons/WelcomeWindow.md)

**Registered by:** [WelcomeWindow](../addons/WelcomeWindow.md)

<a id="ev-welcomewindow-loaded"></a>
### WelcomeWindow_Loaded

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [WelcomeWindow](../addons/WelcomeWindow.md)

**Registered by:** [WelcomeWindow](../addons/WelcomeWindow.md) (4)

<a id="ev-welcomewindow-open"></a>
### WelcomeWindow_Open

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [WelcomeWindow](../addons/WelcomeWindow.md)

<a id="ev-welcomewindow-requestparent"></a>
### WelcomeWindow_RequestParent

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [WelcomeWindow](../addons/WelcomeWindow.md)

**Registered by:** [WelcomeWindow](../addons/WelcomeWindow.md)

<a id="ev-welcomewindow-requesttabchange"></a>
### WelcomeWindow_RequestTabChange

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [WelcomeWindow](../addons/WelcomeWindow.md)

**Registered by:** [WelcomeWindow](../addons/WelcomeWindow.md)

<a id="ev-welcomewindow-tabcontent"></a>
### WelcomeWindow_TabContent

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [WelcomeWindow](../addons/WelcomeWindow.md)

**Registered by:** [WelcomeWindow](../addons/WelcomeWindow.md)

<a id="ev-welcomewindow-tabselected"></a>
### WelcomeWindow_TabSelected

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [WelcomeWindow](../addons/WelcomeWindow.md)

**Registered by:** [WelcomeWindow](../addons/WelcomeWindow.md) (5)

<a id="ev-welcomewindow-toggle"></a>
### WelcomeWindow_Toggle

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [WelcomeWindow](../addons/WelcomeWindow.md)

<a id="ev-whitevaleadvresource"></a>
### WhitevaleAdvResource

*Not in the client's bundled docs.*

**Trigger:** server (ServerQuestLuaEvent by id)
- fired when the server sends `ServerQuestLuaEvent` (0x359) with LuaEvent id **42** (row of `LuaEvent.tbl`, argument types `iiii`). Scripted content (quests, adventures, battlegrounds) uses this to drive custom HUD events.

**Registered by:** [AdventureWhitevale](../addons/AdventureWhitevale.md)

<a id="ev-whitevaleadvshow"></a>
### WhitevaleAdvShow

*Not in the client's bundled docs.*

**Trigger:** server (ServerQuestLuaEvent by id)
- fired when the server sends `ServerQuestLuaEvent` (0x359) with LuaEvent id **46** (row of `LuaEvent.tbl`, argument types `b`). Scripted content (quests, adventures, battlegrounds) uses this to drive custom HUD events.

**Registered by:** [AdventureWhitevale](../addons/AdventureWhitevale.md)

<a id="ev-whoresponse"></a>
### WhoResponse

*flags: NotStandard*

The response the player gets when they use the /who slash command.

| Parameter | Type | Description |
|---|---|---|
| `tResults` | Table[] |  Fields: `strName` String; `nLevel` Integer; `eRaceId` GameLib.CodeEnumRace; `eClassId` GameLib.CodeEnumClass; `ePlayerPathType` Integer; `idWorldZone` Integer; `strRace` String; `strClass` String; `strZone` String; `strPath` String |

*Developer note (from the docs):* Need an enum for Paths

*Argument types passed by the client binary:* `TiS` → (Table, Integer, String) — **differs from the documented parameters: docs list 1 parameter, client passes 3.**

**Trigger:** inferred from naming
- probably `ServerWhoResponse` (0x95A) (name match only; no handler path found)

**Registered by:** [Who](../addons/Who.md)

<a id="ev-windowclosed"></a>
### WindowClosed

*documented under [Window](../libraries/Window.md#ev-windowclosed); flags: Incomplete*

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-windowgainedfocus"></a>
### WindowGainedFocus

*flags: Incomplete*

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-windowhide"></a>
### WindowHide

*documented under [Window](../libraries/Window.md#ev-windowhide); flags: Incomplete*

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-windowkeydown"></a>
### WindowKeyDown

*documented under [Window](../libraries/Window.md#ev-windowkeydown); flags: Incomplete*

| Parameter | Type | Description |
|---|---|---|
| `strKeyName` | String |  |
| `nScanCode` | Integer |  |
| `nMetakeys` | Integer |  |

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-windowkeyescape"></a>
### WindowKeyEscape

*documented under [Window](../libraries/Window.md#ev-windowkeyescape); flags: Incomplete*

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-windowkeyreturn"></a>
### WindowKeyReturn

*documented under [Window](../libraries/Window.md#ev-windowkeyreturn); flags: Incomplete*

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-windowkeytab"></a>
### WindowKeyTab

*documented under [Window](../libraries/Window.md#ev-windowkeytab); flags: Incomplete*

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-windowload"></a>
### WindowLoad

*documented under [Window](../libraries/Window.md#ev-windowload); flags: Incomplete*

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-windowlostfocus"></a>
### WindowLostFocus

*flags: Incomplete*

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-windowmanagementadd"></a>
### WindowManagementAdd

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addons via `Event_FireGenericEvent`: [Abilities](../addons/Abilities.md), [AdventureClueTracker](../addons/AdventureClueTracker.md), [AdventureMalgrave](../addons/AdventureMalgrave.md), [AdventureNorthernWilds](../addons/AdventureNorthernWilds.md), [AdventureWhitevale](../addons/AdventureWhitevale.md), [ArenaTeam](../addons/ArenaTeam.md), [BankViewer](../addons/BankViewer.md), [Character](../addons/Character.md), [ChatLog](../addons/ChatLog.md), [Collectables](../addons/Collectables.md), [CommDisplay](../addons/CommDisplay.md), [Costumes](../addons/Costumes.md), [Crafting](../addons/Crafting.md), [Death](../addons/Death.md), [ErrorDialog](../addons/ErrorDialog.md), [GroupFrame](../addons/GroupFrame.md), [GuildBank](../addons/GuildBank.md), [GuildDesigner](../addons/GuildDesigner.md), [GuildRegistration](../addons/GuildRegistration.md), [Housing](../addons/Housing.md), [Inventory](../addons/Inventory.md), [Keybinding](../addons/Keybinding.md), [Leaderboards](../addons/Leaderboards.md), [LevelUpUnlocks](../addons/LevelUpUnlocks.md), [LootNotificationWindow](../addons/LootNotificationWindow.md), [LoreWindow](../addons/LoreWindow.md), [Macros](../addons/Macros.md), [Mail](../addons/Mail.md), [MarketplaceAuction](../addons/MarketplaceAuction.md), [MarketplaceCREDD](../addons/MarketplaceCREDD.md), [MarketplaceCommodity](../addons/MarketplaceCommodity.md), [MarketplaceListings](../addons/MarketplaceListings.md), [MasterLoot](../addons/MasterLoot.md), [MatchMaker](../addons/MatchMaker.md), [MiniMap](../addons/MiniMap.md), [Nameplates](../addons/Nameplates.md), [NonCombatSpellbook](../addons/NonCombatSpellbook.md), [ObjectiveTracker](../addons/ObjectiveTracker.md), [ProgressLog](../addons/ProgressLog.md), [PublicEventStats](../addons/PublicEventStats.md), [PublicEventVote](../addons/PublicEventVote.md), [RaidFrameBase](../addons/RaidFrameBase.md), [RaidFrameMasterLoot](../addons/RaidFrameMasterLoot.md), [RealmBankViewer](../addons/RealmBankViewer.md), [ResourceConversion](../addons/ResourceConversion.md), [Runecrafting](../addons/Runecrafting.md), [SocialPanel](../addons/SocialPanel.md), [SprintMeter](../addons/SprintMeter.md), [SupplySatchel](../addons/SupplySatchel.md), [TargetFrame](../addons/TargetFrame.md), [TaxiMap](../addons/TaxiMap.md), [TradeskillTrainer](../addons/TradeskillTrainer.md), [Tradeskills](../addons/Tradeskills.md), [Trading](../addons/Trading.md), [Tutorial](../addons/Tutorial.md), [Vendor](../addons/Vendor.md), [Warparty](../addons/Warparty.md), [WarpartyBank](../addons/WarpartyBank.md), [WelcomeWindow](../addons/WelcomeWindow.md), [Who](../addons/Who.md), [ZoneMap](../addons/ZoneMap.md), `PlayerTicket/PlayerTicket.lua`

**Registered by:** [OptionsInterface](../addons/OptionsInterface.md)

<a id="ev-windowmanagementready"></a>
### WindowManagementReady

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [OptionsInterface](../addons/OptionsInterface.md)

**Registered by:** [Housing](../addons/Housing.md) (4), [ArenaTeam](../addons/ArenaTeam.md) (2), [Inventory](../addons/Inventory.md) (2), [LootNotificationWindow](../addons/LootNotificationWindow.md) (2), [Abilities](../addons/Abilities.md), [AdventureClueTracker](../addons/AdventureClueTracker.md), [AdventureMalgrave](../addons/AdventureMalgrave.md), [AdventureNorthernWilds](../addons/AdventureNorthernWilds.md), [AdventureWhitevale](../addons/AdventureWhitevale.md), [BankViewer](../addons/BankViewer.md), [Character](../addons/Character.md), [ChatLog](../addons/ChatLog.md), [Collectables](../addons/Collectables.md), [CommDisplay](../addons/CommDisplay.md), [Costumes](../addons/Costumes.md), [Crafting](../addons/Crafting.md), [Death](../addons/Death.md), [ErrorDialog](../addons/ErrorDialog.md), [GroupFrame](../addons/GroupFrame.md), [GuildBank](../addons/GuildBank.md), [GuildDesigner](../addons/GuildDesigner.md), [GuildRegistration](../addons/GuildRegistration.md), [Keybinding](../addons/Keybinding.md), [Leaderboards](../addons/Leaderboards.md), [LevelUpUnlocks](../addons/LevelUpUnlocks.md), [LootConfirm](../addons/LootConfirm.md), [LoreWindow](../addons/LoreWindow.md), [Macros](../addons/Macros.md), [Mail](../addons/Mail.md), [MarketplaceAuction](../addons/MarketplaceAuction.md), [MarketplaceCREDD](../addons/MarketplaceCREDD.md), [MarketplaceCommodity](../addons/MarketplaceCommodity.md), [MarketplaceListings](../addons/MarketplaceListings.md), [MasterLoot](../addons/MasterLoot.md), [MatchMaker](../addons/MatchMaker.md), [MiniMap](../addons/MiniMap.md), [Nameplates](../addons/Nameplates.md), [NonCombatSpellbook](../addons/NonCombatSpellbook.md), [ObjectiveTracker](../addons/ObjectiveTracker.md), [ProgressLog](../addons/ProgressLog.md), [PublicEventStats](../addons/PublicEventStats.md), [PublicEventVote](../addons/PublicEventVote.md), [RaidFrameBase](../addons/RaidFrameBase.md), [RaidFrameMasterLoot](../addons/RaidFrameMasterLoot.md), [RealmBankViewer](../addons/RealmBankViewer.md), [ResourceConversion](../addons/ResourceConversion.md), [SocialPanel](../addons/SocialPanel.md), [SprintMeter](../addons/SprintMeter.md), [SupplySatchel](../addons/SupplySatchel.md), [TargetFrame](../addons/TargetFrame.md), [TaxiMap](../addons/TaxiMap.md), [TradeskillTrainer](../addons/TradeskillTrainer.md), [Tradeskills](../addons/Tradeskills.md), [Trading](../addons/Trading.md), [Tutorial](../addons/Tutorial.md), [Vendor](../addons/Vendor.md), [Warparty](../addons/Warparty.md), [WarpartyBank](../addons/WarpartyBank.md), [WelcomeWindow](../addons/WelcomeWindow.md), [Who](../addons/Who.md), [ZoneMap](../addons/ZoneMap.md), `PlayerTicket/PlayerTicket.lua`

<a id="ev-windowmanagementregister"></a>
### WindowManagementRegister

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addons via `Event_FireGenericEvent`: [Abilities](../addons/Abilities.md), [AdventureClueTracker](../addons/AdventureClueTracker.md), [AdventureMalgrave](../addons/AdventureMalgrave.md), [AdventureNorthernWilds](../addons/AdventureNorthernWilds.md), [AdventureWhitevale](../addons/AdventureWhitevale.md), [ArenaTeam](../addons/ArenaTeam.md), [BankViewer](../addons/BankViewer.md), [Character](../addons/Character.md), [ChatLog](../addons/ChatLog.md), [Collectables](../addons/Collectables.md), [CommDisplay](../addons/CommDisplay.md), [Costumes](../addons/Costumes.md), [Crafting](../addons/Crafting.md), [Death](../addons/Death.md), [ErrorDialog](../addons/ErrorDialog.md), [GroupFrame](../addons/GroupFrame.md), [GuildBank](../addons/GuildBank.md), [GuildDesigner](../addons/GuildDesigner.md), [GuildRegistration](../addons/GuildRegistration.md), [Housing](../addons/Housing.md), [Inventory](../addons/Inventory.md), [Keybinding](../addons/Keybinding.md), [Leaderboards](../addons/Leaderboards.md), [LevelUpUnlocks](../addons/LevelUpUnlocks.md), [LootNotificationWindow](../addons/LootNotificationWindow.md), [LoreWindow](../addons/LoreWindow.md), [Macros](../addons/Macros.md), [Mail](../addons/Mail.md), [MarketplaceAuction](../addons/MarketplaceAuction.md), [MarketplaceCREDD](../addons/MarketplaceCREDD.md), [MarketplaceCommodity](../addons/MarketplaceCommodity.md), [MarketplaceListings](../addons/MarketplaceListings.md), [MasterLoot](../addons/MasterLoot.md), [MatchMaker](../addons/MatchMaker.md), [MiniMap](../addons/MiniMap.md), [Nameplates](../addons/Nameplates.md), [NonCombatSpellbook](../addons/NonCombatSpellbook.md), [ObjectiveTracker](../addons/ObjectiveTracker.md), [ProgressLog](../addons/ProgressLog.md), [PublicEventStats](../addons/PublicEventStats.md), [PublicEventVote](../addons/PublicEventVote.md), [RaidFrameBase](../addons/RaidFrameBase.md), [RaidFrameMasterLoot](../addons/RaidFrameMasterLoot.md), [RealmBankViewer](../addons/RealmBankViewer.md), [ResourceConversion](../addons/ResourceConversion.md), [SocialPanel](../addons/SocialPanel.md), [SprintMeter](../addons/SprintMeter.md), [SupplySatchel](../addons/SupplySatchel.md), [TargetFrame](../addons/TargetFrame.md), [TaxiMap](../addons/TaxiMap.md), [TradeskillTrainer](../addons/TradeskillTrainer.md), [Tradeskills](../addons/Tradeskills.md), [Trading](../addons/Trading.md), [Tutorial](../addons/Tutorial.md), [Vendor](../addons/Vendor.md), [Warparty](../addons/Warparty.md), [WarpartyBank](../addons/WarpartyBank.md), [WelcomeWindow](../addons/WelcomeWindow.md), [Who](../addons/Who.md), [ZoneMap](../addons/ZoneMap.md), `PlayerTicket/PlayerTicket.lua`

**Registered by:** [OptionsInterface](../addons/OptionsInterface.md)

<a id="ev-windowmanagementregisterd"></a>
### WindowManagementRegisterd

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [ChatLog](../addons/ChatLog.md)

**Registered by:** no shipped addon

<a id="ev-windowmanagementremove"></a>
### WindowManagementRemove

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addons via `Event_FireGenericEvent`: [AdventureWhitevale](../addons/AdventureWhitevale.md), [GuildDesigner](../addons/GuildDesigner.md), [GuildRegistration](../addons/GuildRegistration.md), [Keybinding](../addons/Keybinding.md), [Leaderboards](../addons/Leaderboards.md), [MatchMaker](../addons/MatchMaker.md), [Nameplates](../addons/Nameplates.md), [NonCombatSpellbook](../addons/NonCombatSpellbook.md), [TaxiMap](../addons/TaxiMap.md), [Tutorial](../addons/Tutorial.md), [Vendor](../addons/Vendor.md), [Warparty](../addons/Warparty.md)

**Registered by:** [OptionsInterface](../addons/OptionsInterface.md)

<a id="ev-windowmanagementupdate"></a>
### WindowManagementUpdate

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [OptionsInterface](../addons/OptionsInterface.md)

**Registered by:** [ChatLog](../addons/ChatLog.md), [ObjectiveTracker](../addons/ObjectiveTracker.md), [SprintMeter](../addons/SprintMeter.md)

<a id="ev-windowmove"></a>
### WindowMove

*documented under [Window](../libraries/Window.md#ev-windowmove); flags: Incomplete*

When a window is moved

| Parameter | Type | Description |
|---|---|---|
| `nOldLeft` | Integer | The left x position before the move |
| `nOldTop` | Integer | The top y position before the move |
| `nOldRight` | Integer | The right x position before the move |
| `nOldBottom` | Integer | The bottome y position before the move |

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-windowshow"></a>
### WindowShow

*documented under [Window](../libraries/Window.md#ev-windowshow); flags: Incomplete*

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-windowsizechanged"></a>
### WindowSizeChanged

*documented under [Window](../libraries/Window.md#ev-windowsizechanged); flags: Incomplete*

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-windowtofront"></a>
### WindowToFront

*documented under [Window](../libraries/Window.md#ev-windowtofront); flags: Incomplete*

| Parameter | Type | Description |
|---|---|---|
| `bOkToBringToFront` | Boolean |  |

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-windowtransitioncomplete"></a>
### WindowTransitionComplete

*documented under [Window](../libraries/Window.md#ev-windowtransitioncomplete); flags: Incomplete*

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-workorderlocate"></a>
### WorkOrderLocate

Fires whenever the player clicks a work order quest in the Quest Tracker.

| Parameter | Type | Description |
|---|---|---|
| `idSchematic` | Integer | The id number of the schematic required for the work order. |

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** traced (indirect)
- server message `ServerQuestStateChange` (0x35C) — handler fires it through 2 helper calls
- server message `ServerQuestObjectiveUpdate` (0x361) — handler fires it through 2 helper calls
- also fired synchronously by Lua API call: `Quest.ShowHintArrow`

**Registered by:** [Tradeskills](../addons/Tradeskills.md)

<a id="ev-worldlocationonscreen"></a>
### WorldLocationOnScreen

*documented under [WorldFixedWindow](../libraries/WorldFixedWindow.md#ev-worldlocationonscreen); flags: Incomplete*

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-wranglecreature"></a>
### WrangleCreature

*flags: Deprecated*

| Parameter | Type | Description |
|---|---|---|
| `uTarget` | Unit | A UnitId of the targetted creature |
| `fMeter` | Float | The current progress of the action, the player wants this to remain within the success and failure thresholds |
| `fSuccessThreshold` | Float | The maximum cieling for the capture meter |
| `fFailureThreshold` | Float | The minimum floor for the capture meter |
| `nRangeBand` | Integer | Converted to text for the distance indicator |
| `fRate` | Float | Currently unused |

*Developer note (from the docs):* Wrangling is no longer in the game.

**Trigger:** unknown

**Registered by:** no shipped addon
