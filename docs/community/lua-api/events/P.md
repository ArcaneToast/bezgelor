# Events: P

[← Events overview](../events.md) · [Index](../index.md) · [Server feature guide](../server-feature-guide.md)

[A](A.md) · [B](B.md) · [C](C.md) · [D](D.md) · [E](E.md) · [F](F.md) · [G](G.md) · [H](H.md) · [I](I.md) · [K](K.md) · [L](L.md) · [M](M.md) · [N](N.md) · [O](O.md) · **P** · [Q](Q.md) · [R](R.md) · [S](S.md) · [T](T.md) · [U](U.md) · [V](V.md) · [W](W.md) · [Z](Z.md)

<a id="ev-p2pcanceltrade"></a>
### P2PCancelTrade

*documented under [P2PTrading](../libraries/P2PTrading.md#ev-p2pcanceltrade); flags: Incomplete*

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** traced (direct)
- server message `ServerChangeWorld` (0x0AD) — handler fires it directly
- server message `ServerP2PTradeResult` (0x196) — handler fires it directly

**Registered by:** [Trading](../addons/Trading.md)

<a id="ev-p2ptradechange"></a>
### P2PTradeChange

*documented under [P2PTrading](../libraries/P2PTrading.md#ev-p2ptradechange); flags: Incomplete*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerP2PTradeUpdateItem` (0x18E) — handler fires it directly
- server message `ServerP2PTradeUpdateMoney` (0x198) — handler fires it directly
- server message `ServerP2PTradeItemRemoved` (0x195) — handler fires it directly

**Registered by:** [Trading](../addons/Trading.md)

<a id="ev-p2ptradecommit"></a>
### P2PTradeCommit

Fired whenever the player commits to a trade using a TradeCommitButton or an ActionConfirmButton whose data is set to GameLib.CodeEnumConfirmButtonType.CommitTrade.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [Trading](../addons/Trading.md)

<a id="ev-p2ptradeinvite"></a>
### P2PTradeInvite

*documented under [P2PTrading](../libraries/P2PTrading.md#ev-p2ptradeinvite); flags: Incomplete*

| Parameter | Type | Description |
|---|---|---|
| `idInvitor` | Unit |  |

*Argument types passed by the client binary:* `U` → (Unit)

**Trigger:** traced (direct)
- server message `ServerP2PTradeInvite` (0x193) — handler fires it directly

**Registered by:** [Crafting](../addons/Crafting.md), [CraftingGrid](../addons/CraftingGrid.md), [Trading](../addons/Trading.md)

<a id="ev-p2ptraderesult"></a>
### P2PTradeResult

*documented under [P2PTrading](../libraries/P2PTrading.md#ev-p2ptraderesult); flags: Incomplete*

nTradeResult: Integer

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** traced (direct)
- server message `ServerP2PTradeResult` (0x196) — handler fires it directly

**Registered by:** [Trading](../addons/Trading.md)

<a id="ev-p2ptradewithtarget"></a>
### P2PTradeWithTarget

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [ContextMenuPlayer](../addons/ContextMenuPlayer.md)

**Registered by:** [Crafting](../addons/Crafting.md), [CraftingGrid](../addons/CraftingGrid.md), [Trading](../addons/Trading.md)

<a id="ev-partybagitemadded"></a>
### PartyBagItemAdded

*flags: Deprecated*

| Parameter | Type | Description |
|---|---|---|
| `guid` | Integer |  |

*Developer note (from the docs):* Still listed in LuaGameEvents, but party bag no longer exists.

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-partybagitemawarded"></a>
### PartyBagItemAwarded

*flags: Deprecated*

| Parameter | Type | Description |
|---|---|---|
| `guid` | Integer |  |

*Developer note (from the docs):* Still listed in LuaGameDEvents, but event no longer exists.

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-partybagitemremoved"></a>
### PartyBagItemRemoved

*flags: Deprecated*

| Parameter | Type | Description |
|---|---|---|
| `guid` | Integer |  |

*Developer note (from the docs):* Listed in LuaGameEvents, but never fired.

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-partybagitemtimerstarted"></a>
### PartyBagItemTimerStarted

*flags: Deprecated*

| Parameter | Type | Description |
|---|---|---|
| `guid` | Integer |  |

*Developer note (from the docs):* Listed in LuaGameEvents, but never called.

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-partybagitemtimerstopped"></a>
### PartyBagItemTimerStopped

*flags: Deprecated*

| Parameter | Type | Description |
|---|---|---|
| `guid` | Integer |  |

*Developer note (from the docs):* Listed in LuaGameEvents, but never called.

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-partybagitemtimertick"></a>
### PartyBagItemTimerTick

*flags: Deprecated*

| Parameter | Type | Description |
|---|---|---|
| `msTimeRemaining` | Integer |  |

*Developer note (from the docs):* Listed in LuaGameEvents, but never fired.

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-partybagitemupdated"></a>
### PartyBagItemUpdated

*flags: Deprecated*

| Parameter | Type | Description |
|---|---|---|
| `guid` | Integer |  |

*Developer note (from the docs):* Listed in LuaGameEvents, but never fired.

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-partybagshareditemschanged"></a>
### PartyBagSharedItemsChanged

*flags: Deprecated*

*Developer note (from the docs):* Listed in LuaGameEvents, but never fired.

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-pathabilityupdated"></a>
### PathAbilityUpdated

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [PathFrame](../addons/PathFrame.md)

**Registered by:** [Abilities](../addons/Abilities.md)

<a id="ev-pathchangeresult"></a>
### PathChangeResult

*Not in the client's bundled docs.*

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** traced (direct)
- server message `ServerPathChangeResult` (0x6B3) — handler fires it directly

**Registered by:** [PlayerPath](../addons/PlayerPath.md)

<a id="ev-pathlevelup"></a>
### PathLevelUp

Fires whenever the player gains a path level.

| Parameter | Type | Description |
|---|---|---|
| `nLevel` | Integer | The player's new path level. |
| `strMessage` | String | The message that is shown in chat when the event is fired. |

*Argument types passed by the client binary:* `iS` → (Integer, String)

**Trigger:** traced (direct)
- server message `ServerPathUpdateXP` (0x1AA) — handler fires it directly

**Registered by:** [LevelUpUnlocks](../addons/LevelUpUnlocks.md), [PlayerPath](../addons/PlayerPath.md)

<a id="ev-pathunlockresult"></a>
### PathUnlockResult

*Not in the client's bundled docs.*

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** inferred from naming
- probably `ServerPathUnlockResult` (0x6BE) (name match only; no handler path found)

**Registered by:** [PlayerPath](../addons/PlayerPath.md)

<a id="ev-pendinglootinteract"></a>
### PendingLootInteract

*flags: Incomplete, NotTested*

*Developer note (from the docs):* Unsure how to get this to fire.

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** client-internal
- fired from client code in 2 places that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** no shipped addon

<a id="ev-pendingworldremovalcancel"></a>
### PendingWorldRemovalCancel

*flags: Incomplete, NotTested*

*Developer note (from the docs):* Unsure how to get this to fire.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerChangeWorld` (0x0AD) — handler fires it directly
- server message `Msg_0x687` (0x687) — handler fires it directly
- server message `ServerPendingWorldRemovalCancel` (0x688) — handler fires it directly

**Registered by:** [InstanceSettings](../addons/InstanceSettings.md)

<a id="ev-pendingworldremovalwarning"></a>
### PendingWorldRemovalWarning

*flags: Incomplete, NotTested*

*Developer note (from the docs):* Unsure how to get this to fire.

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** traced (direct)
- server message `ServerPendingWorldRemoval` (0x689) — handler fires it directly

**Registered by:** [InstanceSettings](../addons/InstanceSettings.md)

<a id="ev-personaupdatecharacterstats"></a>
### PersonaUpdateCharacterStats

Fires whenever the player moves an item from one inventory slot to another, the player gains a new item, or the player's stats change (via a buff, debuff, or new equipment).

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [XPBar](../addons/XPBar.md) (2), [BankViewer](../addons/BankViewer.md), [Character](../addons/Character.md), [PrimalMatrix](../addons/PrimalMatrix.md), [RecallFrame](../addons/RecallFrame.md)

<a id="ev-petcustomizationfailed"></a>
### PetCustomizationFailed

Fires whenever the player attempts to customize their pet or scanbot and the attempt is not successful.

| Parameter | Type | Description |
|---|---|---|
| `tInfo` | Table |  Fields: `ePetType` PetCustomizationLib.PetType; `idPet` Integer; `nFlairSlotIndex` Integer; `pcFlair` PetFlair |
| `eResult` | PetCustomizationLib.PetCustomizeResult | The reason why the customization attempt failed. |

*Argument types passed by the client binary:* `iT` → (Integer, Table) — **differs from the documented parameters: parameter `tInfo` is documented as Table but the client passes Integer.**

**Trigger:** traced (direct)
- server message `ServerPetCustomisationFailed` (0x68B) — handler fires it directly

**Registered by:** [PathScientistContent](../addons/PathScientistContent.md)

<a id="ev-petcustomizationupdated"></a>
### PetCustomizationUpdated

Fires whenever the player successfully update's a pet or scanbot's customization options.

| Parameter | Type | Description |
|---|---|---|
| `pcCustomization` | PetCustomization | The pet's new customization info. |

*Argument types passed by the client binary:* `&` → (PetCustomization)

**Trigger:** traced (direct)
- server message `ServerPetCustomisation` (0x12F) — handler fires it directly

**Registered by:** [PathScientistContent](../addons/PathScientistContent.md)

<a id="ev-petdespawned"></a>
### PetDespawned

*Not in the client's bundled docs.*

*Argument types passed by the client binary:* `U` → (Unit)

**Trigger:** traced (direct)
- server message `ServerPetDespawned` (0x77F) — handler fires it directly

**Registered by:** [CombatLog](../addons/CombatLog.md)

<a id="ev-petflaircleared"></a>
### PetFlairCleared

*flags: NotTested*

*Developer note (from the docs):* Unsure how this is fired.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerPetClearFlair` (0x23B) — handler fires it directly

**Registered by:** no shipped addon

<a id="ev-petflairunlocked"></a>
### PetFlairUnlocked

Fires whenever the player unlocks a new piece of flair for their pet or scanbot.

| Parameter | Type | Description |
|---|---|---|
| `idFlair` | Integer | The id number of the pet flair that was unlocked. |

*Argument types passed by the client binary:* `^` → (?^) — **differs from the documented parameters: parameter `idFlair` is documented as Integer but the client passes ^.**

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [MountCustomization](../addons/MountCustomization.md), [PathScientistContent](../addons/PathScientistContent.md)

<a id="ev-petspawned"></a>
### PetSpawned

*Not in the client's bundled docs.*

*Argument types passed by the client binary:* `U` → (Unit)

**Trigger:** traced (direct)
- server message `ServerPetSpawned` (0x068) — handler fires it directly

**Registered by:** [ClassResources](../addons/ClassResources.md), [CombatLog](../addons/CombatLog.md)

<a id="ev-petstancechanged"></a>
### PetStanceChanged

*Not in the client's bundled docs.*

*Argument types passed by the client binary:* `U` → (Unit)

**Trigger:** traced (direct)
- server message `ServerPetStanceChanged` (0x68F) — handler fires it directly

**Registered by:** [ClassResources](../addons/ClassResources.md)

<a id="ev-pl-tabchanged"></a>
### PL_TabChanged

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [ProgressLog](../addons/ProgressLog.md)

**Registered by:** [Achievements](../addons/Achievements.md), [Challenges](../addons/Challenges.md)

<a id="ev-pl-toggleachievementwindow"></a>
### PL_ToggleAchievementWindow

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [ProgressLog](../addons/ProgressLog.md)

**Registered by:** [Achievements](../addons/Achievements.md)

<a id="ev-pl-togglechallengeswindow"></a>
### PL_ToggleChallengesWindow

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [ProgressLog](../addons/ProgressLog.md)

**Registered by:** [Challenges](../addons/Challenges.md)

<a id="ev-pl-toggleplayerpath"></a>
### PL_TogglePlayerPath

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [ProgressLog](../addons/ProgressLog.md)

**Registered by:** [PlayerPath](../addons/PlayerPath.md)

<a id="ev-playedtime"></a>
### PlayedTime

Fires whenever the player types /played in chat.

| Parameter | Type | Description |
|---|---|---|
| `strCreationMessage` | String | A string describing when the character was created. |
| `strPlayedTotal` | String | A string describing the amount of time the player has played the game. |
| `strPlayedThisLevel` | String | A string describing how much time the player has spent in game since gaining a level. |
| `strPlayedThisSession` | String | A string describing how long the player has played since logging in this session. |
| `strCreationDate` | String | A string that contains the character's creation date and time. |
| `nTimePlayedTotal` | Integer | The amount of time that the player has played this character, in seconds. |
| `nTimePlayedLevel` | Integer | The amount of time that the player has played since the character last leveled up, in seconds. |
| `nTimePlayedSession` | Integer | The amount of time the player has played since logging in, in seconds. |

*Argument types passed by the client binary:* `SSSSSiii` → (String, String, String, String, String, Integer, Integer, Integer)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [ChatLog](../addons/ChatLog.md)

<a id="ev-playercampcancel"></a>
### PlayerCampCancel

*Not in the client's bundled docs.*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [WelcomeWindow](../addons/WelcomeWindow.md)

<a id="ev-playercampstart"></a>
### PlayerCampStart

*Not in the client's bundled docs.*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [WelcomeWindow](../addons/WelcomeWindow.md)

<a id="ev-playerchanged"></a>
### PlayerChanged

Fires when the player first logs in, indicating that it has loaded.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerPlayerChanged` (0x19B) — handler fires it directly

**Registered by:** [Abilities](../addons/Abilities.md), [ActionBarFrame](../addons/ActionBarFrame.md), [ToolTips](../addons/ToolTips.md)

<a id="ev-playercreated"></a>
### PlayerCreated

*Not in the client's bundled docs.*

**Trigger:** inferred from naming
- probably `ServerPlayerCreate` (0x25E) (name match only; no handler path found)

**Registered by:** [PathFrame](../addons/PathFrame.md), [Who](../addons/Who.md)

<a id="ev-playercurrencychanged"></a>
### PlayerCurrencyChanged

Fires whenever the player earns or spends any form of currency.

**Trigger:** unknown

**Registered by:** [Housing](../addons/Housing.md) (3), [Abilities](../addons/Abilities.md), [AbilityAMPs](../addons/AbilityAMPs.md), [AbilityVendor](../addons/AbilityVendor.md), [CharacterCustomization](../addons/CharacterCustomization.md), [Costumes](../addons/Costumes.md), [Crafting](../addons/Crafting.md), [GuildBank](../addons/GuildBank.md), [Mail](../addons/Mail.md), [MarketplaceAuction](../addons/MarketplaceAuction.md), [MarketplaceCREDD](../addons/MarketplaceCREDD.md), [PrimalMatrix](../addons/PrimalMatrix.md), [Tradeskills](../addons/Tradeskills.md), [Vendor](../addons/Vendor.md), [WarpartyBank](../addons/WarpartyBank.md), [WelcomeWindow](../addons/WelcomeWindow.md), [XPBar](../addons/XPBar.md)

<a id="ev-playerenteredworld"></a>
### PlayerEnteredWorld

*flags: Incomplete*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerPlayerEnteredWorld` (0x061) — handler fires it directly

**Registered by:** [Abilities](../addons/Abilities.md), [SupplySatchel](../addons/SupplySatchel.md), [WelcomeWindow](../addons/WelcomeWindow.md)

<a id="ev-playerequippeditemchanged"></a>
### PlayerEquippedItemChanged

Fires whenever the player equips or removes a piece of equipment.

| Parameter | Type | Description |
|---|---|---|
| `eSlot` | GameLib.CodeEnumEquippedItems | The equipment slot that was updated. |
| `itemNew` | Item | The item that was placed in the slot after the update. If no item was added, then this value will be nil. |
| `itemOld` | Item | The item that was in the slot before the update. If the slot was empty, this value will be nil. |

*Argument types passed by the client binary:* `iOO` → (Integer, Item, Item)

**Trigger:** traced (direct)
- server message `ServerItemSwap` (0x568) — handler fires it directly

**Registered by:** [Inventory](../addons/Inventory.md) (2), [ActionBarFrame](../addons/ActionBarFrame.md), [Character](../addons/Character.md), [CombatLog](../addons/CombatLog.md), [Costumes](../addons/Costumes.md), [RuneSets](../addons/RuneSets.md)

<a id="ev-playerlevelchange"></a>
### PlayerLevelChange

*flags: NotStandard*

Fires whenever the player gains a level. This is not effected by changes in effective level caused by mentoring or rallying.

| Parameter | Type | Description |
|---|---|---|
| `nLevel` | Integer | The player's new level. |
| `nAttributePoints` | Integer | The number of attribute points that the player has available at the new level. This should always be 0. |
| `nAbilityPoints` | Integer | The number of ability points granted to the character at the new level. |

*Developer note (from the docs):* nAttribute points is 0 from lvl 1 - 50. If we aren't using this, we shouldn't pass it out. If we are, the data should be valid.

*Argument types passed by the client binary:* `iii` → (Integer, Integer, Integer)

**Trigger:** traced (direct)
- server message `ServerEntityStatUpdateFloat` (0x935) — handler fires it directly
- server message `ServerEntityStatUpdateInteger` (0x938) — handler fires it directly

**Registered by:** [Abilities](../addons/Abilities.md), [AbilityAMPs](../addons/AbilityAMPs.md), [AbilityVendor](../addons/AbilityVendor.md), [ActionBarFrame](../addons/ActionBarFrame.md), [Character](../addons/Character.md), [ContextMenuPlayer](../addons/ContextMenuPlayer.md), [ContractTracker](../addons/ContractTracker.md), [LevelUpUnlocks](../addons/LevelUpUnlocks.md), [Mail](../addons/Mail.md), [MatchMaker](../addons/MatchMaker.md), [MiniMap](../addons/MiniMap.md), [QuestTracker](../addons/QuestTracker.md), [WelcomeWindow](../addons/WelcomeWindow.md), [XPBar](../addons/XPBar.md), [ZoneMap](../addons/ZoneMap.md)

<a id="ev-playermovementspeedupdate"></a>
### PlayerMovementSpeedUpdate

*flags: Incomplete*

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [SprintMeter](../addons/SprintMeter.md)

<a id="ev-playerpath-episoderewardslootedlog"></a>
### PlayerPath_EpisodeRewardsLootedLog

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [PlayerPath](../addons/PlayerPath.md)

**Registered by:** no shipped addon

<a id="ev-playerpath-notificationsent"></a>
### PlayerPath_NotificationSent

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addons via `Event_FireGenericEvent`: [FloatText](../addons/FloatText.md), [PathExplorerContent](../addons/PathExplorerContent.md), [PathSettlerContent](../addons/PathSettlerContent.md), [PathTracker](../addons/PathTracker.md)

**Registered by:** no shipped addon

<a id="ev-playerpathadd"></a>
### PlayerPathAdd

*flags: NotTested*

*Developer note (from the docs):* Unsure how this is being used. Cannot get it to fire.

*Argument types passed by the client binary:* `TU` → (Table, Unit)

**Trigger:** traced (indirect)
- server message `ServerPathMissionActivate` (0x6BA) — handler fires it through 2 helper calls

**Registered by:** no shipped addon

<a id="ev-playerpathexplorerplacebeacon"></a>
### PlayerPathExplorerPlaceBeacon

*documented under [PlayerPathLib](../libraries/PlayerPathLib.md#ev-playerpathexplorerplacebeacon); flags: Incomplete*

| Parameter | Type | Description |
|---|---|---|
| `state` | Integer |  |
| `complete` | Boolean |  |

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-playerpathexplorerpowermapentered"></a>
### PlayerPathExplorerPowerMapEntered

Fires whenever the player enters an area where a Tracking mission can be started

| Parameter | Type | Description |
|---|---|---|
| `pmMission` | PathMission | The Tracking mission that can be started at this location. |

*Argument types passed by the client binary:* `p` → (PathMission)

**Trigger:** traced (direct)
- server message `ServerPathExplorerPowerMapEntered` (0x0F6) — handler fires it directly

**Registered by:** [PathTracker](../addons/PathTracker.md)

<a id="ev-playerpathexplorerpowermapexited"></a>
### PlayerPathExplorerPowerMapExited

Fires whenever the player leaves a location where a power map mission can be started.

| Parameter | Type | Description |
|---|---|---|
| `pmMission` | PathMission | The mission that could have been started from the location that the player left. |

*Argument types passed by the client binary:* `p` → (PathMission)

**Trigger:** traced (direct)
- server message `ServerPathExplorerPowerMapExited` (0x0F7) — handler fires it directly

**Registered by:** [PathExplorerContent](../addons/PathExplorerContent.md), [PathTracker](../addons/PathTracker.md)

<a id="ev-playerpathexplorerpowermapfailed"></a>
### PlayerPathExplorerPowerMapFailed

Fires whenever the player fails a Tracking mission.

| Parameter | Type | Description |
|---|---|---|
| `pmMission` | PathMission | The mission that the player failed. |

*Argument types passed by the client binary:* `p` → (PathMission)

**Trigger:** traced (direct)
- server message `ServerPathExplorerPowerMapFailed` (0x0F8) — handler fires it directly

**Registered by:** [MiniMap](../addons/MiniMap.md), [PathExplorerContent](../addons/PathExplorerContent.md), [PathTracker](../addons/PathTracker.md), [ZoneMap](../addons/ZoneMap.md)

<a id="ev-playerpathexplorerpowermapstarted"></a>
### PlayerPathExplorerPowerMapStarted

Fires whenever the player successfully starts a Tracking mission.

| Parameter | Type | Description |
|---|---|---|
| `pmMission` | PathMission | The Tracking mission that the player started. |
| `unitTarget` | Unit | The unit that the player is supposed to follow for the mission. |

*Argument types passed by the client binary:* `pU` → (PathMission, Unit)

**Trigger:** traced (direct)
- server message `ServerPathExplorerPowerMapStarted` (0x0F5) — handler fires it directly

**Registered by:** [MiniMap](../addons/MiniMap.md), [PathExplorerContent](../addons/PathExplorerContent.md), [PathTracker](../addons/PathTracker.md), [ZoneMap](../addons/ZoneMap.md)

<a id="ev-playerpathexplorerpowermapwaiting"></a>
### PlayerPathExplorerPowerMapWaiting

Fires when the unit that is being tracked in a Tracking mission reaches its destination before the player.

| Parameter | Type | Description |
|---|---|---|
| `pmMission` | PathMission | The Tracking mission that the player is on. |
| `nVictoryDelay` | Integer | The amount of time the player has to reach the destination before the mission fails. |

*Argument types passed by the client binary:* `pi` → (PathMission, Integer)

**Trigger:** traced (direct)
- server message `ServerPathExplorerPowerMapWaiting` (0x0FA) — handler fires it directly

**Registered by:** [PathExplorerContent](../addons/PathExplorerContent.md), [PathTracker](../addons/PathTracker.md)

<a id="ev-playerpathexplorerscavengerhuntstarted"></a>
### PlayerPathExplorerScavengerHuntStarted

Fires whenever the player interacts with the NPC that starts a Scavenger Hunt mission.

| Parameter | Type | Description |
|---|---|---|
| `pmMission` | PathMission | The Scavenger Hunt mission that was started. |

**Trigger:** unknown

**Registered by:** [PathExplorerContent](../addons/PathExplorerContent.md), [PathTracker](../addons/PathTracker.md)

<a id="ev-playerpathexplorerzonechange"></a>
### PlayerPathExplorerZoneChange

*documented under [PlayerPathLib](../libraries/PlayerPathLib.md#ev-playerpathexplorerzonechange); flags: Deprecated, Incomplete*

| Parameter | Type | Description |
|---|---|---|
| `enter` | Boolean |  |

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-playerpathmissionactivate"></a>
### PlayerPathMissionActivate

*documented under [PlayerPathLib](../libraries/PlayerPathLib.md#ev-playerpathmissionactivate); flags: Incomplete*

| Parameter | Type | Description |
|---|---|---|
| `nTableRef` | Lua Table |  |

*Argument types passed by the client binary:* `p` → (PathMission)

**Trigger:** inferred from naming
- probably `ServerPathMissionActivate` (0x6BA) (name match only; no handler path found)

**Registered by:** [MiniMap](../addons/MiniMap.md), [PathTracker](../addons/PathTracker.md), [ZoneMap](../addons/ZoneMap.md)

<a id="ev-playerpathmissionadvanced"></a>
### PlayerPathMissionAdvanced

Fires whenever progress is made on a multi-step path mission.

| Parameter | Type | Description |
|---|---|---|
| `pmMission` | PathMission | The mission that was advanced. |

*Argument types passed by the client binary:* `p` → (PathMission)

**Trigger:** traced (direct)
- server message `ServerPathMissionAdvanced` (0x0F4) — handler fires it directly

**Registered by:** [PathTracker](../addons/PathTracker.md)

<a id="ev-playerpathmissioncomplete"></a>
### PlayerPathMissionComplete

Fires whenever the player completes a path mission.

| Parameter | Type | Description |
|---|---|---|
| `pmMission` | PathMission | The mission that the player just completed. |

*Argument types passed by the client binary:* `p` → (PathMission)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [PathTracker](../addons/PathTracker.md), [ZoneMap](../addons/ZoneMap.md)

<a id="ev-playerpathmissioncompletesound"></a>
### PlayerPathMissionCompleteSound

*flags: Deprecated, NotStandard*

*Developer note (from the docs):* Does not seem to be referenced in Lua. Unsure how this is actually fired.

*Argument types passed by the client binary:* `p` → (PathMission)

**Trigger:** traced (indirect)
- server message `ServerPathMissionUpdate` (0x6BB) — handler fires it through 2 helper calls

**Registered by:** no shipped addon

<a id="ev-playerpathmissiondeactivate"></a>
### PlayerPathMissionDeactivate

*documented under [PlayerPathLib](../libraries/PlayerPathLib.md#ev-playerpathmissiondeactivate); flags: Incomplete*

| Parameter | Type | Description |
|---|---|---|
| `missionId` | Integer |  |

**Trigger:** unknown

**Registered by:** [MiniMap](../addons/MiniMap.md), [PathTracker](../addons/PathTracker.md), [ZoneMap](../addons/ZoneMap.md)

<a id="ev-playerpathmissionunlocked"></a>
### PlayerPathMissionUnlocked

Fires whenever the player unlocks a new path mission. If multiple missions are unlocked at once, an event will be fired for each of them.

| Parameter | Type | Description |
|---|---|---|
| `pmMission` | PathMission | The mission that was unlocked. |

*Argument types passed by the client binary:* `p` → (PathMission)

**Trigger:** traced (direct)
- server message `ServerPathMissionActivate` (0x6BA) — handler fires it directly

**Registered by:** [FloatText](../addons/FloatText.md), [PathTracker](../addons/PathTracker.md)

<a id="ev-playerpathmissionunlockedsound"></a>
### PlayerPathMissionUnlockedSound

Fires whenever a path mission is unlocked.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerPathMissionActivate` (0x6BA) — handler fires it directly

**Registered by:** no shipped addon

<a id="ev-playerpathmissionupdate"></a>
### PlayerPathMissionUpdate

Fires whenever a path mission is unlocked, advanced, completed, or failed.

| Parameter | Type | Description |
|---|---|---|
| `pmMission` | PathMission | The path mission that was updated. |

*Argument types passed by the client binary:* `p` → (PathMission)

**Trigger:** traced (direct)
- server message `ServerQuestSpellShortcut` (0x176) — handler fires it directly
- server message `ServerPathSoldierHoldoutEnd` (0x67C) — handler fires it through 2 helper calls
- server message `ServerPathMissionActivate` (0x6BA) — handler fires it through 2 helper calls
- server message `ServerPathMissionUpdate` (0x6BB) — handler fires it through 2 helper calls
- server message `ServerPathSoldierHoldOutNextWave` (0x679) — handler fires it through 3 helper calls
- server message `ServerPathSoldierHoldoutStatus` (0x67B) — handler fires it through 3 helper calls

**Registered by:** [FloatText](../addons/FloatText.md), [Inventory](../addons/Inventory.md), [MiniMap](../addons/MiniMap.md), [PathTracker](../addons/PathTracker.md), [PlayerPath](../addons/PlayerPath.md), [ZoneMap](../addons/ZoneMap.md)

<a id="ev-playerpathrefresh"></a>
### PlayerPathRefresh

Fires whenever the player needs to redraw their path information, such as on reloadui or changing zones.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerPathRefresh` (0x6B4) — handler fires it directly
- server message `ServerPathSetCurrentEpisode` (0x6BF) — handler fires it directly
- server message `ServerChangeWorld` (0x0AD) — handler fires it through 2 helper calls
- server message `ServerPlayerCreate` (0x25E) — handler fires it through 2 helper calls
- server message `ServerPathEpisodeProgress` (0x6B5) — handler fires it through 2 helper calls
- server message `ServerPathInitialise` (0x6BC) — handler fires it through 2 helper calls

**Registered by:** [Inventory](../addons/Inventory.md), [PathTracker](../addons/PathTracker.md), [PlayerPath](../addons/PlayerPath.md)

<a id="ev-playerpathrewardavailable"></a>
### PlayerPathRewardAvailable

Fires whenever the player completes all of the path missions in an episode.

| Parameter | Type | Description |
|---|---|---|
| `peCompleted` | PathEpisode | The path episode that the player completed. |

*Argument types passed by the client binary:* `P` → (PathEpisode)

**Trigger:** traced (indirect)
- server message `ServerPathMissionUpdate` (0x6BB) — handler fires it through 2 helper calls

**Registered by:** no shipped addon

<a id="ev-playerpathscientistscanbotcooldown"></a>
### PlayerPathScientistScanBotCooldown

Fires when the player's ability to summon their scanbot is on cooldown, such as after the player despawns their scanbot or their scanbot is destroyed.

| Parameter | Type | Description |
|---|---|---|
| `fCooldown` | Float | The number of seconds before the player can summon their scanbot. |

*Argument types passed by the client binary:* `f` → (Float)

**Trigger:** traced (direct)
- server message `ServerPathScientistScanbotState` (0x669) — handler fires it directly

**Registered by:** [PathScientistContent](../addons/PathScientistContent.md), [PathTracker](../addons/PathTracker.md)

<a id="ev-playerpathscientistscanbotdeployed"></a>
### PlayerPathScientistScanBotDeployed

Fires whenever the player summons their scanbot.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerPathScientistScanbotState` (0x669) — handler fires it directly

**Registered by:** [PathScientistContent](../addons/PathScientistContent.md), [PathTracker](../addons/PathTracker.md)

<a id="ev-playerpathscientistscanbotdespawned"></a>
### PlayerPathScientistScanBotDespawned

Fires whenever the player manually despawns their scanbot or their scanbot runs out of HP.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerPathScientistScanbotState` (0x669) — handler fires it directly

**Registered by:** [PathScientistContent](../addons/PathScientistContent.md), [PathTracker](../addons/PathTracker.md)

<a id="ev-playerpathscientistscandata"></a>
### PlayerPathScientistScanData

*documented under [PlayerPathLib](../libraries/PlayerPathLib.md#ev-playerpathscientistscandata); flags: Incomplete*

| Parameter | Type | Description |
|---|---|---|
| `nTableRef` | Lua Table |  |

*Argument types passed by the client binary:* `T` → (Table)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [PathTracker](../addons/PathTracker.md)

<a id="ev-playerpathscientistscanend"></a>
### PlayerPathScientistScanEnd

*documented under [PlayerPathLib](../libraries/PlayerPathLib.md#ev-playerpathscientistscanend); flags: Deprecated, Incomplete*

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-playerpathscientistscanstart"></a>
### PlayerPathScientistScanStart

*documented under [PlayerPathLib](../libraries/PlayerPathLib.md#ev-playerpathscientistscanstart); flags: Deprecated, Incomplete*

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-playerpathshow"></a>
### PlayerPathShow

*documented under [PlayerPathLib](../libraries/PlayerPathLib.md#ev-playerpathshow); flags: Incomplete*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [XPBar](../addons/XPBar.md)

**Registered by:** [ProgressLog](../addons/ProgressLog.md)

<a id="ev-playerpathshow-nohide"></a>
### PlayerPathShow_NoHide

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [PlayerPath](../addons/PlayerPath.md)

**Registered by:** [ProgressLog](../addons/ProgressLog.md)

<a id="ev-playerpathsoldiernewwhackamoleburrows"></a>
### PlayerPathSoldierNewWhackAMoleBurrows

*flags: Deprecated*

*Developer note (from the docs):* Have not been able to find any of these missions in game. Also, this is not referenced in lua. Depricated?

*Argument types passed by the client binary:* `fT` → (Float, Table)

**Trigger:** traced (direct)
- server message `ServerPathSoliderWhackAMoleBurrows` (0x67E) — handler fires it directly

**Registered by:** [PathSoldierContent](../addons/PathSoldierContent.md)

<a id="ev-playerpathupdate"></a>
### PlayerPathUpdate

*documented under [PlayerPathLib](../libraries/PlayerPathLib.md#ev-playerpathupdate); flags: Deprecated, Incomplete*

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-playerportraitmessage"></a>
### PlayerPortraitMessage

*flags: Deprecated*

| Parameter | Type | Description |
|---|---|---|
| `text` | String |  |
| `crText` | Color |  |

*Developer note (from the docs):* Does not appear to be called anywhere in code.

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-playerrealmname"></a>
### PlayerRealmName

*flags: Incomplete*

*Argument types passed by the client binary:* `US` → (Unit, String)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [ToolTips](../addons/ToolTips.md)

<a id="ev-playerresurrected"></a>
### PlayerResurrected

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Death](../addons/Death.md)

**Registered by:** [AbilityAMPs](../addons/AbilityAMPs.md), [Datachron](../addons/Datachron.md), [PathExplorerContent](../addons/PathExplorerContent.md), [PathSettlerContent](../addons/PathSettlerContent.md), [QuestTracker](../addons/QuestTracker.md)

<a id="ev-playerticketsetselection"></a>
### PlayerTicketSetSelection

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** `PlayerTicket/PlayerTicket.lua`

<a id="ev-playertitlechange"></a>
### PlayerTitleChange

Fires whenever the player changes their title. This only fires to the current player. Other players should handle the UnitTitleChange event.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerTitleSet` (0x189) — handler fires it directly
- server message `Msg_0x939` (0x939) — handler fires it directly

**Registered by:** [Character](../addons/Character.md), [Nameplates](../addons/Nameplates.md)

<a id="ev-playertitleupdate"></a>
### PlayerTitleUpdate

Fires whenever the player gains a new title.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerTitles` (0x18B) — handler fires it directly

**Registered by:** [Character](../addons/Character.md)

<a id="ev-plugpreviewclose"></a>
### PlugPreviewClose

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [Housing](../addons/Housing.md)

<a id="ev-plugpreviewopen"></a>
### PlugPreviewOpen

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [Housing](../addons/Housing.md)

<a id="ev-populateclueui"></a>
### PopulateClueUI

*Not in the client's bundled docs.*

**Trigger:** server (ServerQuestLuaEvent by id)
- fired when the server sends `ServerQuestLuaEvent` (0x359) with LuaEvent id **32** (row of `LuaEvent.tbl`, argument types `ii`). Scripted content (quests, adventures, battlegrounds) uses this to drive custom HUD events.

**Registered by:** [AdventureClueTracker](../addons/AdventureClueTracker.md)

<a id="ev-popuptext-showepisodealert"></a>
### PopupText_ShowEpisodeAlert

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [FloatText](../addons/FloatText.md)

**Registered by:** [PopupText](../addons/PopupText.md)

<a id="ev-popuptext-showpathalert"></a>
### PopupText_ShowPathAlert

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [FloatText](../addons/FloatText.md)

**Registered by:** [PopupText](../addons/PopupText.md)

<a id="ev-postcommodityorderresult"></a>
### PostCommodityOrderResult

Fires whenever the player attempts to post a buy or sell order on the commodities exchange. Informs the player if the order was successfully placed or an error was thrown.

| Parameter | Type | Description |
|---|---|---|
| `eResult` | GameLib.CodeEnumGenericError | The result of the operation. This will return the error that is received, or OK if the operation was successful. |
| `orderPosted` | CommodityOrder | The commodity order that the player attempted to post on the Commodities Exchange. |
| `monCost` | Money | The cost to post the order. |

*Argument types passed by the client binary:* `idm` → (Integer, CommodityOrder, Money)

**Trigger:** traced (direct)
- server message `ServerCommodityOrderResult` (0x6DB) — handler fires it directly

**Registered by:** [MarketplaceCommodity](../addons/MarketplaceCommodity.md), [MarketplaceListings](../addons/MarketplaceListings.md)

<a id="ev-postitemauctionresult"></a>
### PostItemAuctionResult

Fires when the player attempts to post an auction on the Auction House.

| Parameter | Type | Description |
|---|---|---|
| `eResult` | GameLib.CodeEnumGenericError | If there was a problem posting the auction, this will contain the error explaining why it failed. Otherwise, this value will be Ok. |
| `auctPosted` | ItemAuction | The auction that the player tried to post. |

*Argument types passed by the client binary:* `iD` → (Integer, ItemAuction)

**Trigger:** traced (direct)
- server message `ServerAuctionPostResult` (0x6DD) — handler fires it directly

**Registered by:** [MarketplaceAuction](../addons/MarketplaceAuction.md), [MarketplaceListings](../addons/MarketplaceListings.md)

<a id="ev-pregame-characterselected"></a>
### Pregame_CharacterSelected

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [PreGame/CharacterSelection](../addons/PreGame-CharacterSelection.md)

**Registered by:** [PreGame/AccountServices](../addons/PreGame-AccountServices.md)

<a id="ev-pregame-creationtoselection"></a>
### Pregame_CreationToSelection

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [PreGame/Character](../addons/PreGame-Character.md)

**Registered by:** [PreGame/AccountServices](../addons/PreGame-AccountServices.md)

<a id="ev-premiumsystemupdate"></a>
### PremiumSystemUpdate

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [MarketplaceAuction](../addons/MarketplaceAuction.md), [MarketplaceCommodity](../addons/MarketplaceCommodity.md), [MarketplaceListings](../addons/MarketplaceListings.md)

<a id="ev-premiumtierchanged"></a>
### PremiumTierChanged

*Not in the client's bundled docs.*

*Argument types passed by the client binary:* `ii` → (Integer, Integer)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [Challenges](../addons/Challenges.md), [Character](../addons/Character.md), [ContextMenuPlayer](../addons/ContextMenuPlayer.md), [CraftingGrid](../addons/CraftingGrid.md), [GuildRegistration](../addons/GuildRegistration.md), [Inventory](../addons/Inventory.md), [Mail](../addons/Mail.md), [MatchMaker](../addons/MatchMaker.md), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md), [SocialPanel](../addons/SocialPanel.md), [SupplySatchel](../addons/SupplySatchel.md), [Trading](../addons/Trading.md), [WelcomeWindow](../addons/WelcomeWindow.md), [XPBar](../addons/XPBar.md)

<a id="ev-prereqfailuremessage"></a>
### PrereqFailureMessage

*flags: Deprecated, Incomplete*

*Developer note (from the docs):* Unable to get this to fire.

*Argument types passed by the client binary:* `S` → (String)

**Trigger:** client-internal
- fired from client code in 2 places that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [FloatText](../addons/FloatText.md)

<a id="ev-previousactionbar"></a>
### PreviousActionBar

*flags: Deprecated*

*Developer note (from the docs):* Unable to find any references to this event in code.

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-primalmatrixupdated"></a>
### PrimalMatrixUpdated

*Not in the client's bundled docs.*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `Msg_0x6DF` (0x6DF) — handler fires it directly

**Registered by:** [PrimalMatrix](../addons/PrimalMatrix.md)

<a id="ev-professionachievementupdated"></a>
### ProfessionAchievementUpdated

Fires whenever the player crafts an item that advances a node in the Tradeskill tech tree.

| Parameter | Type | Description |
|---|---|---|
| `achUpdated` | Achievement | The achievement that go updated. |

*Argument types passed by the client binary:* `a` → (Achievement)

**Trigger:** traced (direct)
- server message `ServerAchievementUpdate` (0x0AF) — handler fires it directly

**Registered by:** [FloatText](../addons/FloatText.md), [Tradeskills](../addons/Tradeskills.md)

<a id="ev-professionsloaded"></a>
### ProfessionsLoaded

Fires when the player's tradeskills are done loading.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerProfessionsLoad` (0x856) — handler fires it directly

**Registered by:** no shipped addon

<a id="ev-professionupdated"></a>
### ProfessionUpdated

Fires whenever a profession gains XP, gains a talent point, chooses a talent, unlocks a schematic, or gets traded for another tradeskill.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerTradeskillRelearnCooldown` (0x861) — handler fires it directly
- server message `ServerProfessionsLoad` (0x856) — handler fires it directly
- server message `ServerProfessionUpdate` (0x860) — handler fires it directly
- server message `ServerSchematicRemoveLearned` (0x85E) — handler fires it through 2 helper calls

**Registered by:** no shipped addon

<a id="ev-progressclickhighlighttime"></a>
### ProgressClickHighlightTime

*flags: NotStandard*

Fires twice per frame while the Precision and Metronome CSIs are active. This informs the UI of whether or not the target areas have been successfully hit by the player.

| Parameter | Type | Description |
|---|---|---|
| `nTargetIdx` | Integer | The target area being referenced. 0 is the first target, and 1 is the second. If there is only one target, then events will still be fired for both, but only events with nTargetIdx of 0 will matter for that CSI. |
| `nPercentageHighlight` | Integer | Informs the UI of how much the color for the target area should be changed. 0 is the default color. |

*Developer note (from the docs):* Does this really need to be fired so often?

*Argument types passed by the client binary:* `ii` → (Integer, Integer)

**Trigger:** client-internal
- fired from client code in 2 places that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [CSI](../addons/CSI.md)

<a id="ev-progressclickwindowcompletionlevel"></a>
### ProgressClickWindowCompletionLevel

Fires once per frame while the Click and Hold, Rapid Tap, Precision Tap, and Metronome CSIs are active. For Click and Hold and Rapid Tap CSIs, this tells the UI the CSI's progress.

| Parameter | Type | Description |
|---|---|---|
| `nProgress` | Integer | The CSI's progress on the meter, with 0 being the beginning and 100 being the end. |
| `bIsReversed` | Boolean | Whether or not the CSI's progress is reversed. This is primarily used in Metronome CSIs. |

*Argument types passed by the client binary:* `ib` → (Integer, Boolean)

**Trigger:** client-internal
- fired from client code in 5 places that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [CSI](../addons/CSI.md)

<a id="ev-progressclickwindowdisplay"></a>
### ProgressClickWindowDisplay

Fires whenever a CSI should be drawn or hidden.

| Parameter | Type | Description |
|---|---|---|
| `bIsActive` | Boolean | Whether or not the CSI should be shown. |

*Argument types passed by the client binary:* `b` → (Boolean)

**Trigger:** client-internal
- fired from client code in 8 places that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [CSI](../addons/CSI.md)

<a id="ev-progresslogloaded"></a>
### ProgressLogLoaded

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [ProgressLog](../addons/ProgressLog.md)

**Registered by:** no shipped addon

<a id="ev-protogames-eventtally"></a>
### Protogames_EventTally

*Not in the client's bundled docs.*

**Trigger:** server (ServerQuestLuaEvent by id)
- fired when the server sends `ServerQuestLuaEvent` (0x359) with LuaEvent id **94** (row of `LuaEvent.tbl`, argument types `ii`). Scripted content (quests, adventures, battlegrounds) uses this to drive custom HUD events.

**Registered by:** [Protogames](../addons/Protogames.md)

<a id="ev-protogames-personalpoint"></a>
### Protogames_PersonalPoint

*Not in the client's bundled docs.*

**Trigger:** server (ServerQuestLuaEvent by id)
- fired when the server sends `ServerQuestLuaEvent` (0x359) with LuaEvent id **93** (row of `LuaEvent.tbl`, argument types `i`). Scripted content (quests, adventures, battlegrounds) uses this to drive custom HUD events.

**Registered by:** [Protogames](../addons/Protogames.md)

<a id="ev-ptrcharactercopyqueued"></a>
### PTRCharacterCopyQueued

*documented under [CharacterScreenLib](../libraries/CharacterScreenLib.md#ev-ptrcharactercopyqueued); flags: Incomplete*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** inferred from naming
- probably `ServerPtrCharacterCopyQueued` (0x6EA) (name match only; no handler path found)

**Registered by:** [PreGame/AccountServices](../addons/PreGame-AccountServices.md)

<a id="ev-publiceventbombdropped"></a>
### PublicEventBombDropped

*flags: Incomplete*

*Argument types passed by the client binary:* `ib` → (Integer, Boolean)

**Trigger:** traced (direct)
- server message `ServerPublicEventBombDropped` (0x6F5) — handler fires it directly

**Registered by:** [Sabotage](../addons/Sabotage.md)

<a id="ev-publiceventbombstatus"></a>
### PublicEventBombStatus

*flags: Incomplete*

*Argument types passed by the client binary:* `iUi` → (Integer, Unit, Integer)

**Trigger:** traced (direct)
- server message `ServerPublicEventBombStatus` (0x6F6) — handler fires it directly

**Registered by:** [Sabotage](../addons/Sabotage.md)

<a id="ev-publiceventcleared"></a>
### PublicEventCleared

*flags: Deprecated, NotStandard*

Fires whenever a PublicEvent is removed from the player's list of active events.

| Parameter | Type | Description |
|---|---|---|
| `peEnding` | PublicEvent | The PublicEvent that was cleared from the active list. |

*Developer note (from the docs):* This doesn't seem to be called like I thought. Might not ever be called. This might be depricated and replaced with PublicEventLeave.

*Argument types passed by the client binary:* `N` → (PublicEvent)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [ZoneMap](../addons/ZoneMap.md)

<a id="ev-publiceventend"></a>
### PublicEventEnd

*flags: NotStandard*

Fires when a public event ends.

| Parameter | Type | Description |
|---|---|---|
| `peEvent` | PublicEvent | The public event that ended. |
| `eReason` | Integer | The reason the event ended. This lines up with the PublicEvent.PublicEventParticipantRemoveReason set of int constants. |
| `tEventInfo` | Table |  Fields: `nElapsedTime` Integer; `eRewardTier` Integer; `eRewardType` Integer; `arRewardThresholds` Integer; `arTeamStats` Table; `arParticipantStats` Table; `arObjectives` Table |

*Developer note (from the docs):* Lots of int constants that need to be converted to enums. Lots of values that might not need to be passed. Lots of values that don't seem consistent.

*Argument types passed by the client binary:* `NiT` → (PublicEvent, Integer, Table)

**Trigger:** inferred from naming
- probably `ServerPublicEventEnd` (0x0D6) (name match only; no handler path found)

**Registered by:** [FloatText](../addons/FloatText.md), [MatchTracker](../addons/MatchTracker.md), [MiniMap](../addons/MiniMap.md), [PublicEventStats](../addons/PublicEventStats.md), [PubliceventTracker](../addons/PubliceventTracker.md), [ZoneMap](../addons/ZoneMap.md)

<a id="ev-publiceventinitiatevote"></a>
### PublicEventInitiateVote

Fires whenever the public event requires the group to vote on a decision before progressing.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerPublicEventVoteInitate` (0x6F1) — handler fires it directly
- server message `ServerPublicEventDetailedVoteInitiate` (0x6FE) — handler fires it directly

**Registered by:** [PublicEventVote](../addons/PublicEventVote.md)

<a id="ev-publiceventleave"></a>
### PublicEventLeave

Fires whenever the player leaves a public event area or zone.

| Parameter | Type | Description |
|---|---|---|
| `peEvent` | PublicEvent | The public event that the player left. |
| `eReason` | Integer | The reason the event was fired. This lines up with the PublicEvent.PublicEventParticipantRemoveReason set of int constants. |

*Argument types passed by the client binary:* `Ni` → (PublicEvent, Integer)

**Trigger:** inferred from naming
- probably `ServerPublicEventLeave` (0x113) (name match only; no handler path found)

**Registered by:** [MiniMap](../addons/MiniMap.md), [PublicEventStats](../addons/PublicEventStats.md), [PubliceventTracker](../addons/PubliceventTracker.md), [ZoneMap](../addons/ZoneMap.md)

<a id="ev-publiceventlivestatsupdate"></a>
### PublicEventLiveStatsUpdate

Fires once per second during events with live stats, such as PvP matches.

| Parameter | Type | Description |
|---|---|---|
| `peUpdated` | PublicEvent | The public event whose stats were updated. |

*Argument types passed by the client binary:* `N` → (PublicEvent)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [PublicEventStats](../addons/PublicEventStats.md), [PubliceventTracker](../addons/PubliceventTracker.md)

<a id="ev-publiceventlocationadded"></a>
### PublicEventLocationAdded

*flags: Deprecated, NotTested*

Fires whenever a new location is added to a public event.

| Parameter | Type | Description |
|---|---|---|
| `peUpdated` | PublicEvent | The public event that the location was added to. |

*Developer note (from the docs):* Unsure of where to get this event to fire. Needs further testing.

*Argument types passed by the client binary:* `N` → (PublicEvent)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [MiniMap](../addons/MiniMap.md), [ZoneMap](../addons/ZoneMap.md)

<a id="ev-publiceventlocationremoved"></a>
### PublicEventLocationRemoved

*flags: Deprecated, NotTested*

Fires whenever a location is removed from the public event.

| Parameter | Type | Description |
|---|---|---|
| `peUpdated` | PublicEvent | The public event that the location was removed from. |

*Developer note (from the docs):* Unable to get this to fire. Need a test case.

*Argument types passed by the client binary:* `N` → (PublicEvent)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [MiniMap](../addons/MiniMap.md), [ZoneMap](../addons/ZoneMap.md)

<a id="ev-publiceventobjectivejoinedmessage"></a>
### PublicEventObjectiveJoinedMessage

*Not in the client's bundled docs.*

*Argument types passed by the client binary:* `n` → (PublicEventObjective)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [FloatText](../addons/FloatText.md)

<a id="ev-publiceventobjectivelocationadded"></a>
### PublicEventObjectiveLocationAdded

*flags: NotTested*

Fires whenever a location is added to a public event objective.

| Parameter | Type | Description |
|---|---|---|
| `peoUpdated` | PublicEventObjective | The objective that the location was added to. |

*Developer note (from the docs):* Needs a test case.

*Argument types passed by the client binary:* `n` → (PublicEventObjective)

**Trigger:** client-internal
- fired from client code in 2 places that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [MiniMap](../addons/MiniMap.md), [ZoneMap](../addons/ZoneMap.md)

<a id="ev-publiceventobjectivelocationremoved"></a>
### PublicEventObjectiveLocationRemoved

Fires whenever a location is removed from an objective.

| Parameter | Type | Description |
|---|---|---|
| `peoUpdated` | PublicEventObjective | The public event objective that the location was removed from. |

*Argument types passed by the client binary:* `n` → (PublicEventObjective)

**Trigger:** client-internal
- fired from client code in 2 places that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [MiniMap](../addons/MiniMap.md), [ZoneMap](../addons/ZoneMap.md)

<a id="ev-publiceventobjectivestartmessage"></a>
### PublicEventObjectiveStartMessage

*Not in the client's bundled docs.*

*Argument types passed by the client binary:* `n` → (PublicEventObjective)

**Trigger:** traced (direct)
- server message `ServerPublicEventObjectiveStart` (0x6F9) — handler fires it directly

**Registered by:** [FloatText](../addons/FloatText.md)

<a id="ev-publiceventobjectiveupdate"></a>
### PublicEventObjectiveUpdate

Fires whenever a player progresses a public event objective.

| Parameter | Type | Description |
|---|---|---|
| `peoUpdated` | PublicEventObjective | The public event objective that was updated. |

*Argument types passed by the client binary:* `n` → (PublicEventObjective)

**Trigger:** inferred from naming
- probably `ServerPublicEventObjectiveUpdate` (0x132) (name match only; no handler path found)

**Registered by:** [MiniMap](../addons/MiniMap.md), [PubliceventTracker](../addons/PubliceventTracker.md), [RewardIcons](../addons/RewardIcons.md), [ZoneMap](../addons/ZoneMap.md)

<a id="ev-publiceventstart"></a>
### PublicEventStart

Fires whenever a public event begins.

| Parameter | Type | Description |
|---|---|---|
| `peStarting` | PublicEvent | The public event that just started. |

*Argument types passed by the client binary:* `N` → (PublicEvent)

**Trigger:** inferred from naming
- probably `ServerPublicEventStart` (0x112) (name match only; no handler path found)

**Registered by:** [DungeonMedals](../addons/DungeonMedals.md), [MiniMap](../addons/MiniMap.md), [Protogames](../addons/Protogames.md), [PublicEventStats](../addons/PublicEventStats.md), [PubliceventTracker](../addons/PubliceventTracker.md), [Sabotage](../addons/Sabotage.md), [Warplots](../addons/Warplots.md), [ZoneMap](../addons/ZoneMap.md)

<a id="ev-publiceventstatsupdate"></a>
### PublicEventStatsUpdate

Fires whenever players' public event stats update.

| Parameter | Type | Description |
|---|---|---|
| `peUpdated` | PublicEvent | The public event whose stats were updated. |

*Argument types passed by the client binary:* `N` → (PublicEvent)

**Trigger:** inferred from naming
- probably `ServerPublicEventStatsUpdate` (0x130) (name match only; no handler path found)

**Registered by:** [DungeonMedals](../addons/DungeonMedals.md)

<a id="ev-publiceventunitupdate"></a>
### PublicEventUnitUpdate

*flags: Incomplete*

*Argument types passed by the client binary:* `U` → (Unit)

**Trigger:** traced (direct)
- server message `ServerPublicEventUnitAdd` (0x8BB) — handler fires it directly
- server message `ServerPublicEventUnitUpdate` (0x8BC) — handler fires it directly

**Registered by:** no shipped addon

<a id="ev-publiceventupdate"></a>
### PublicEventUpdate

*flags: NotTested*

Fires whenever a public event updates.

| Parameter | Type | Description |
|---|---|---|
| `peUpdated` | PublicEvent | The public event that was updated. |

*Developer note (from the docs):* Need to find a test case for this

*Argument types passed by the client binary:* `N` → (PublicEvent)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [PubliceventTracker](../addons/PubliceventTracker.md)

<a id="ev-publiceventvoteended"></a>
### PublicEventVoteEnded

Fires when every member of a group has voted when the public event requires it, or when the voting timer runs out.

| Parameter | Type | Description |
|---|---|---|
| `nWinner` | Integer | The voting option with the most votes. |

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** traced (direct)
- server message `ServerPublicEventVoteEnd` (0x6FD) — handler fires it directly

**Registered by:** [PublicEventVote](../addons/PublicEventVote.md)

<a id="ev-publiceventvotetallied"></a>
### PublicEventVoteTallied

Fires whenever a group member selections an option during a public event vote.

| Parameter | Type | Description |
|---|---|---|
| `nSelection` | Integer | The option that was selected by a player. |

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** traced (direct)
- server message `ServerPublicEventVoteTally` (0x6FF) — handler fires it directly

**Registered by:** [PublicEventVote](../addons/PublicEventVote.md)

<a id="ev-purchaseconfirmed"></a>
### PurchaseConfirmed

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md)

<a id="ev-pveratingupdated"></a>
### PveRatingUpdated

*Not in the client's bundled docs.*

*Argument types passed by the client binary:* `iii` → (Integer, Integer, Integer)

**Trigger:** traced (direct)
- server message `ServerPveRatingUpdate` (0x13C) — handler fires it directly

**Registered by:** no shipped addon

<a id="ev-pvp-bg-halls-round-winner"></a>
### PVP_BG_HALLS_ROUND_WINNER

*Not in the client's bundled docs.*

**Trigger:** server (ServerQuestLuaEvent by id)
- fired when the server sends `ServerQuestLuaEvent` (0x359) with LuaEvent id **106** (row of `LuaEvent.tbl`, argument types `ii`). Scripted content (quests, adventures, battlegrounds) uses this to drive custom HUD events.

**Registered by:** [MatchTracker](../addons/MatchTracker.md)

<a id="ev-pvp-ctf-flagcollected"></a>
### PvP_CTF_FlagCollected

*Not in the client's bundled docs.*

**Trigger:** server (ServerQuestLuaEvent by id)
- fired when the server sends `ServerQuestLuaEvent` (0x359) with LuaEvent id **55** (row of `LuaEvent.tbl`, argument types `i`). Scripted content (quests, adventures, battlegrounds) uses this to drive custom HUD events.

**Registered by:** [MatchTracker](../addons/MatchTracker.md)

<a id="ev-pvp-ctf-flagdropped"></a>
### PvP_CTF_FlagDropped

*Not in the client's bundled docs.*

**Trigger:** server (ServerQuestLuaEvent by id)
- fired when the server sends `ServerQuestLuaEvent` (0x359) with LuaEvent id **57** (row of `LuaEvent.tbl`, argument types `i`). Scripted content (quests, adventures, battlegrounds) uses this to drive custom HUD events.

**Registered by:** [MatchTracker](../addons/MatchTracker.md)

<a id="ev-pvp-ctf-flagrecovered"></a>
### PvP_CTF_FlagRecovered

*Not in the client's bundled docs.*

**Trigger:** server (ServerQuestLuaEvent by id)
- fired when the server sends `ServerQuestLuaEvent` (0x359) with LuaEvent id **59** (row of `LuaEvent.tbl`, argument types `i`). Scripted content (quests, adventures, battlegrounds) uses this to drive custom HUD events.

**Registered by:** [MatchTracker](../addons/MatchTracker.md)

<a id="ev-pvp-ctf-flagsocketed"></a>
### PvP_CTF_FlagSocketed

*Not in the client's bundled docs.*

**Trigger:** server (ServerQuestLuaEvent by id)
- fired when the server sends `ServerQuestLuaEvent` (0x359) with LuaEvent id **56** (row of `LuaEvent.tbl`, argument types `i`). Scripted content (quests, adventures, battlegrounds) uses this to drive custom HUD events.

**Registered by:** [MatchTracker](../addons/MatchTracker.md)

<a id="ev-pvp-ctf-flagspawned"></a>
### PvP_CTF_FlagSpawned

*Not in the client's bundled docs.*

**Trigger:** server (ServerQuestLuaEvent by id)
- fired when the server sends `ServerQuestLuaEvent` (0x359) with LuaEvent id **54** (row of `LuaEvent.tbl`, argument types `i`). Scripted content (quests, adventures, battlegrounds) uses this to drive custom HUD events.

**Registered by:** [MatchTracker](../addons/MatchTracker.md)

<a id="ev-pvp-ctf-flagstolen"></a>
### PvP_CTF_FlagStolen

*Not in the client's bundled docs.*

**Trigger:** server (ServerQuestLuaEvent by id)
- fired when the server sends `ServerQuestLuaEvent` (0x359) with LuaEvent id **58** (row of `LuaEvent.tbl`, argument types `i`). Scripted content (quests, adventures, battlegrounds) uses this to drive custom HUD events.

**Registered by:** [MatchTracker](../addons/MatchTracker.md)

<a id="ev-pvp-ctf-flagstolendroppedcollected"></a>
### PvP_CTF_FlagStolenDroppedCollected

*Not in the client's bundled docs.*

**Trigger:** server (ServerQuestLuaEvent by id)
- fired when the server sends `ServerQuestLuaEvent` (0x359) with LuaEvent id **60** (row of `LuaEvent.tbl`, argument types `i`). Scripted content (quests, adventures, battlegrounds) uses this to drive custom HUD events.

**Registered by:** [MatchTracker](../addons/MatchTracker.md)

<a id="ev-pvp-ctf-neutraldespawned"></a>
### PvP_CTF_NeutralDespawned

*Not in the client's bundled docs.*

**Trigger:** server (ServerQuestLuaEvent by id)
- fired when the server sends `ServerQuestLuaEvent` (0x359) with LuaEvent id **97** (row of `LuaEvent.tbl`, argument types `i`). Scripted content (quests, adventures, battlegrounds) uses this to drive custom HUD events.

**Registered by:** [MatchTracker](../addons/MatchTracker.md)

<a id="ev-pvp-htl-capturemodifier"></a>
### PvP_HTL_CaptureModifier

*Not in the client's bundled docs.*

**Trigger:** server (ServerQuestLuaEvent by id)
- fired when the server sends `ServerQuestLuaEvent` (0x359) with LuaEvent id **74** (row of `LuaEvent.tbl`, argument types `ii`). Scripted content (quests, adventures, battlegrounds) uses this to drive custom HUD events.

**Registered by:** [MatchTracker](../addons/MatchTracker.md)

<a id="ev-pvp-htl-prepphase"></a>
### PvP_HTL_PrepPhase

*Not in the client's bundled docs.*

**Trigger:** server (ServerQuestLuaEvent by id)
- fired when the server sends `ServerQuestLuaEvent` (0x359) with LuaEvent id **75** (row of `LuaEvent.tbl`, argument types `b`). Scripted content (quests, adventures, battlegrounds) uses this to drive custom HUD events.

**Registered by:** [MatchTracker](../addons/MatchTracker.md)

<a id="ev-pvp-htl-respawn"></a>
### PvP_HTL_Respawn

*Not in the client's bundled docs.*

**Trigger:** server (ServerQuestLuaEvent by id)
- fired when the server sends `ServerQuestLuaEvent` (0x359) with LuaEvent id **63** (row of `LuaEvent.tbl`, argument types `-`). Scripted content (quests, adventures, battlegrounds) uses this to drive custom HUD events.

**Registered by:** [MatchTracker](../addons/MatchTracker.md)

<a id="ev-pvp-htl-timetobeat"></a>
### PvP_HTL_TimeToBeat

*Not in the client's bundled docs.*

**Trigger:** server (ServerQuestLuaEvent by id)
- fired when the server sends `ServerQuestLuaEvent` (0x359) with LuaEvent id **62** (row of `LuaEvent.tbl`, argument types `ib`). Scripted content (quests, adventures, battlegrounds) uses this to drive custom HUD events.

**Registered by:** [MatchTracker](../addons/MatchTracker.md)

<a id="ev-pvpdeathmatchpoolupdated"></a>
### PVPDeathmatchPoolUpdated

Fires whenever the respawn pool is updated during a PvP match with the Deathmatch ruleset, such as Arenas.

| Parameter | Type | Description |
|---|---|---|
| `nLivesRemainingTeam1` | Integer | The number of respawns team 1 has left. |
| `nLivesRemainingTeam2` | Integer | The number of respawns team 2 has left. |

*Argument types passed by the client binary:* `ii` → (Integer, Integer)

**Trigger:** traced (direct)
- server message `ServerMatchingMatchPvpPoolUpdated` (0x5E5) — handler fires it directly

**Registered by:** [Death](../addons/Death.md), [MatchTracker](../addons/MatchTracker.md)

<a id="ev-pvpkillnotification"></a>
### PvpKillNotification

Fires when a player is killed in PvP.

| Parameter | Type | Description |
|---|---|---|
| `strVictimName` | String | The name of the player that was killed. |
| `eReason` | MatchingGame.PvpDeathReason | The reason the victim died. |
| `strKillerName` | String | The name of the unit that killed the victim. |
| `eKillerClass` | GameLib.CodeEnumClass | The killer's class. |
| `eVictimTeam` | MatchingGame.Team | The team that the victim is on. |

*Argument types passed by the client binary:* `SiSii` → (String, Integer, String, Integer, Integer)

**Trigger:** traced (direct)
- server message `ServerMatchingPvpKillNotification` (0x5E7) — handler fires it directly

**Registered by:** [PvPKillBoard](../addons/PvPKillBoard.md)

<a id="ev-pvpmatchfinished"></a>
### PVPMatchFinished

Fires when a PvP match ends.

| Parameter | Type | Description |
|---|---|---|
| `eWinner` | MatchingGame.Winner | The team that won the match. |
| `eReason` | MatchingGame.MatchEndReason | The reason that the match ended. |
| `nRatingChangeTeam1` | Integer | The amount that Team 1's rating was changed by. |
| `nRatingChangeTeam2` | Integer | The amount that Team 2's rating was changed by. |

*Argument types passed by the client binary:* `iiii` → (Integer, Integer, Integer, Integer)

**Trigger:** traced (direct)
- server message `ServerMatchingMatchPvpFinished` (0x5E9) — handler fires it directly

**Registered by:** [MatchTracker](../addons/MatchTracker.md), [PublicEventStats](../addons/PublicEventStats.md)

<a id="ev-pvpmatchstateupdated"></a>
### PVPMatchStateUpdated

Fires whenever the PvP match's state is changed.

| Parameter | Type | Description |
|---|---|---|
| `eState` | MatchingGame.PVPGameState | The match's new state. |
| `fTimeRemaining` | Float | The amount of time remaining before the match automatically changes states, in seconds. |

*Argument types passed by the client binary:* `if` → (Integer, Float)

**Trigger:** traced (direct)
- server message `ServerMatchingMatchPvpStateInitial` (0x5E8) — handler fires it directly
- server message `ServerMatchingMatchPvpStateUpdated` (0x5EA) — handler fires it directly

**Registered by:** [MatchTracker](../addons/MatchTracker.md)

<a id="ev-pvpmatchteaminfoupdated"></a>
### PVPMatchTeamInfoUpdated

Fires whenever the information for a team in a PvP match is updated during a match. This includes when a team first joins a match.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerMatchingPvpTeamInfoUpdate` (0x5EE) — handler fires it directly

**Registered by:** no shipped addon

<a id="ev-pvpratingupdated"></a>
### PvpRatingUpdated

Fires whenever a player's or PvP team's rating changes.

| Parameter | Type | Description |
|---|---|---|
| `eRatingType` | MatchingGame.RatingType | The type of rating that was changed. |

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** traced (direct)
- server message `ServerPvpRatingUpdate` (0x140) — handler fires it directly
- server message `ServerMatchingPvpRatingUpdated` (0x5ED) — handler fires it directly

**Registered by:** no shipped addon
