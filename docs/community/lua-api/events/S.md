# Events: S

[← Events overview](../events.md) · [Index](../index.md) · [Server feature guide](../server-feature-guide.md)

[A](A.md) · [B](B.md) · [C](C.md) · [D](D.md) · [E](E.md) · [F](F.md) · [G](G.md) · [H](H.md) · [I](I.md) · [K](K.md) · [L](L.md) · [M](M.md) · [N](N.md) · [O](O.md) · [P](P.md) · [Q](Q.md) · [R](R.md) · **S** · [T](T.md) · [U](U.md) · [V](V.md) · [W](W.md) · [Z](Z.md)

<a id="ev-salvageitemrequested"></a>
### SalvageItemRequested

*documented under [ActionConfirmButton](../libraries/ActionConfirmButton.md#ev-salvageitemrequested); flags: Incomplete*

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-salvagekeyrequiresconfirm"></a>
### SalvageKeyRequiresConfirm

*Not in the client's bundled docs.*

*Argument types passed by the client binary:* `O` → (Item)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [Inventory](../addons/Inventory.md)

<a id="ev-savemodules"></a>
### SaveModules

*documented under [Apollo](../libraries/Apollo.md#ev-savemodules)*

Fires immediately before any addon calls its OnSave() function.

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-scanbotcooldowncomplete"></a>
### ScanBotCooldownComplete

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [PathScientistContent](../addons/PathScientistContent.md)

<a id="ev-scientistexperimentationresult"></a>
### ScientistExperimentationResult

*flags: NotStandard*

Fires in response to a valid call to PathMission:AttemptScientistExperimentation(). This event returns the results of the player's attempt.

| Parameter | Type | Description |
|---|---|---|
| `arResults` | Integer[] | An array of all the results from the player's experimentation attempt. These values line up with the PathMission.ScientistExperimentationResult set of int constants. |

*Developer note (from the docs):* PathMission.ScientistExperimentationResult needs to be converted to an enum.

*Argument types passed by the client binary:* `T` → (Table) — **differs from the documented parameters: parameter `arResults` is documented as Integer but the client passes Table.**

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [PathScientistContent](../addons/PathScientistContent.md)

<a id="ev-scriptresurrect"></a>
### ScriptResurrect

Fires when the player is forced to resurrect by a scripted event in game.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `Msg_0x160` (0x160) — handler fires it directly

**Registered by:** [Death](../addons/Death.md)

<a id="ev-select-setmodel"></a>
### Select_SetModel

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [PreGame/CharacterSelection](../addons/PreGame-CharacterSelection.md)

**Registered by:** [PreGame/Character](../addons/PreGame-Character.md)

<a id="ev-selectcharacter"></a>
### SelectCharacter

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [PreGame/Character](../addons/PreGame-Character.md)

**Registered by:** [PreGame/CharacterSelection](../addons/PreGame-CharacterSelection.md)

<a id="ev-servicetokencastresult"></a>
### ServiceTokenCastResult

*documented under [ActionConfirmButton](../libraries/ActionConfirmButton.md#ev-servicetokencastresult); flags: Incomplete*

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-servicetokenclosed-charactercustomization"></a>
### ServiceTokenClosed_CharacterCustomization

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [CharacterCustomization](../addons/CharacterCustomization.md)

<a id="ev-servicetokenclosed-community"></a>
### ServiceTokenClosed_Community

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [GuildRegistration](../addons/GuildRegistration.md)

<a id="ev-servicetokenclosed-costumes"></a>
### ServiceTokenClosed_Costumes

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [Costumes](../addons/Costumes.md)

<a id="ev-servicetokenclosed-playerpath"></a>
### ServiceTokenClosed_PlayerPath

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [PlayerPath](../addons/PlayerPath.md)

<a id="ev-servicetokenclosed-renamecommunity"></a>
### ServiceTokenClosed_RenameCommunity

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [Housing](../addons/Housing.md)

<a id="ev-servicetokenclosed-runecrafting"></a>
### ServiceTokenClosed_RuneCrafting

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [Runecrafting](../addons/Runecrafting.md)

<a id="ev-setnavpointfailed"></a>
### SetNavPointFailed

*flags: Incomplete*

*Argument types passed by the client binary:* `T` → (Table)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).
- also fired synchronously by Lua API call: `GameLib.SetNavPoint`

**Registered by:** [ZoneMap](../addons/ZoneMap.md)

<a id="ev-setplayerpath"></a>
### SetPlayerPath

Fires whenever the player's path changes. This should only be fired when the character is initially created.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerPathInitialise` (0x6BC) — handler fires it directly

**Registered by:** [Datachron](../addons/Datachron.md), [PathExplorerContent](../addons/PathExplorerContent.md), [PathSettlerContent](../addons/PathSettlerContent.md), [PathTracker](../addons/PathTracker.md), [PlayerPath](../addons/PlayerPath.md)

<a id="ev-setprogressclicktimes"></a>
### SetProgressClickTimes

Fires whenever the player starts a Press and Hold, Rapid Tap, Precision, or Metronome CSI. Informs the UI of the areas the player is supposed to hit during the CSI.

| Parameter | Type | Description |
|---|---|---|
| `nWidth` | Integer | The width of the target area. If this is 0, the target area is hidden. |
| `nLocation1Start` | Integer | The starting location of the first target area. |
| `nLocation2Start` | Integer | The starting area of the second target area. |
| `nPasses` | Integer | The number of times the progress meter is supposed to move back and forth over the CSI. This value is nil for Press and Hold and Rapid Tap CSIs, 1 for Precision CSIs, and a number larger than 1 for Metronome CSIs. |

*Argument types passed by the client binary:* `iiii` → (Integer, Integer, Integer, Integer)

**Trigger:** client-internal
- fired from client code in 4 places that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [CSI](../addons/CSI.md)

<a id="ev-settlerbuildresult"></a>
### SettlerBuildResult

Fires whenever the player build's a settler improvement.

| Parameter | Type | Description |
|---|---|---|
| `eResult` | Integer | The result of the player's build action. |
| `strName` | String | The name of the improvement that was built. |

*Developer note (from the docs):* We really need an enum saying wtf eResult is.

*Argument types passed by the client binary:* `iS` → (Integer, String)

**Trigger:** traced (direct)
- server message `ServerPathSettlerBuildResult` (0x66C) — handler fires it directly

**Registered by:** [BuildMap](../addons/BuildMap.md)

<a id="ev-settlerbuildstatusupdate"></a>
### SettlerBuildStatusUpdate

Fires whenever the player builds or adds time to a settler improvement.

| Parameter | Type | Description |
|---|---|---|
| `idHub` | Integer | The id number of the hub that the player built the improvement at. |
| `unitHub` | Unit | The settler hub that the improvement was buit at. |

*Argument types passed by the client binary:* `iU` → (Integer, Unit)

**Trigger:** traced (direct)
- server message `ServerPathSettlerBuildStatus` (0x671) — handler fires it directly

**Registered by:** [BuildMap](../addons/BuildMap.md)

<a id="ev-settlerhubclose"></a>
### SettlerHubClose

Fires whenever the UI calls Event_CancelSettlerHub() or the player moves too far from a settler hub that they are interacting with.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client (NPC interaction)
- fired by the client when an NPC interaction of type `SettlerImprovement` (0x1E) closes (e.g. `ServerInteractionChange` for the current unit) ([table](../server-feature-guide.md#npc-interactions))

**Registered by:** [BuildMap](../addons/BuildMap.md)

<a id="ev-settlerhubreward"></a>
### SettlerHubReward

Fires whenever settlers unlock a reward for the players in the zone.

| Parameter | Type | Description |
|---|---|---|
| `strNotification` | String | The message that was broadcast, telling players about the reward that was unlocked. |

*Developer note (from the docs):* Need to find out how these work.

*Argument types passed by the client binary:* `S` → (String)

**Trigger:** traced (direct)
- server message `ServerPathSettlerHubReward` (0x66F) — handler fires it directly

**Registered by:** [FloatText](../addons/FloatText.md)

<a id="ev-settlerhubupdated"></a>
### SettlerHubUpdated

Fires whenever a settler builds an improvement, the time on an improvement is updated, or a player adds time to an improvement. This event is only sent to settlers.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerPathSettlerHubUpdate` (0x8B7) — handler fires it directly

**Registered by:** [BuildMap](../addons/BuildMap.md)

<a id="ev-settlerinfrastructureadvanced"></a>
### SettlerInfrastructureAdvanced

*flags: Deprecated*

Fires whenever a the completion percentage of an infrastructure project is updated. This event is only sent to settlers.

*Developer note (from the docs):* Need to find out how this is called, because it doesn't seem to be

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-settlerinfrastructurecomplete"></a>
### SettlerInfrastructureComplete

Fires when a settler brings the last resource needed to finish an infrastructure project.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerPathSettlerInfrastructureComplete` (0x673) — handler fires it directly

**Registered by:** no shipped addon

<a id="ev-settlerinfrastructurestarted"></a>
### SettlerInfrastructureStarted

Fires whenever a settler interacts with an infrastructure NPC while the project is not in progress.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerPathSettlerInfrastructureStarted` (0x675) — handler fires it directly

**Registered by:** no shipped addon

<a id="ev-settlerinfrastructureupdated"></a>
### SettlerInfrastructureUpdated

Fires whenever a the completion percentage of an infrastructure project is updated. This event is only sent to settlers.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** inferred from naming
- probably `ServerPathSettlerInfrastructureUpdated` (0x674) (name match only; no handler path found)

**Registered by:** no shipped addon

<a id="ev-settlernotifyuse"></a>
### SettlerNotifyUse

*flags: Deprecated, NotTested*

*Developer note (from the docs):* Unsure of how this is being used. Not handled in Lua.

*Argument types passed by the client binary:* `SS` → (String, String)

**Trigger:** inferred from naming
- probably `ServerPathSettlerNotifyUse` (0x672) (name match only; no handler path found)

**Registered by:** no shipped addon

<a id="ev-shieldsoverloaded"></a>
### ShieldsOverloaded

*flags: NotTested*

Fires whenever a unit's shields are overloaded or the overload effect ends.

| Parameter | Type | Description |
|---|---|---|
| `unitTarget` | Unit | The unit whose shields are overloaded or lost the overloaded state. |
| `bOverloaded` | Boolean | Whether the shields entered or left the overloaded state. |

*Developer note (from the docs):* Need to figure out how shields get overloaded.

*Argument types passed by the client binary:* `Ub` → (Unit, Boolean)

**Trigger:** client-internal
- fired from client code in 2 places that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** no shipped addon

<a id="ev-shinytooltip"></a>
### ShinyTooltip

*flags: Incomplete*

**Trigger:** unknown

**Registered by:** [ProtectedAddons/Gacha](../addons/ProtectedAddons-Gacha.md)

<a id="ev-showactionbarshortcut"></a>
### ShowActionBarShortcut

Fires whenever an action bar shortcut is supposed to be shown or hidden.

| Parameter | Type | Description |
|---|---|---|
| `nBarIdx` | Integer | The bar whose visiblity state has updated. |
| `bShow` | Boolean | Whether the bar is supposed to be shown or not. |
| `nShortcuts` | Integer | The number of buttons to show from the bar. |

*Argument types passed by the client binary:* `ibi` → (Integer, Boolean, Integer)

**Trigger:** traced (direct)
- server message `Msg_0x16B` (0x16B) — handler fires it directly
- server message `ServerShowActionBar` (0x16C) — handler fires it directly
- server message `ServerChangeWorld` (0x0AD) — handler fires it through 2 helper calls

**Registered by:** [ActionBarFrame](../addons/ActionBarFrame.md), [ActionBarShortcut](../addons/ActionBarShortcut.md), [ClassResources](../addons/ClassResources.md)

<a id="ev-showactionbarshortcutdocked"></a>
### ShowActionBarShortcutDocked

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [ActionBarShortcut](../addons/ActionBarShortcut.md)

**Registered by:** [ActionBarFrame](../addons/ActionBarFrame.md)

<a id="ev-showbank"></a>
### ShowBank

Fires whenever the player interacts with a bank NPC.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client (NPC interaction)
- fired by the client when an NPC interaction of type `Bank` (0x42) opens (the client also sends `ClientEntityInteract`) ([table](../server-feature-guide.md#npc-interactions))

**Registered by:** [BankViewer](../addons/BankViewer.md), [Inventory](../addons/Inventory.md)

<a id="ev-showclueui"></a>
### ShowClueUI

*Not in the client's bundled docs.*

**Trigger:** server (ServerQuestLuaEvent by id)
- fired when the server sends `ServerQuestLuaEvent` (0x359) with LuaEvent id **30** (row of `LuaEvent.tbl`, argument types `-`). Scripted content (quests, adventures, battlegrounds) uses this to drive custom HUD events.

**Registered by:** [AdventureClueTracker](../addons/AdventureClueTracker.md)

<a id="ev-showcredits"></a>
### ShowCredits

*documented under [PreGameLib](../libraries/PreGameLib.md#ev-showcredits); flags: NotImplemented*

Fired in response to PreGameLib.GetCredits().

*Developer note (from the docs):* Not player facing. This is all in pregame.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).
- also fired synchronously by Lua API call: `PreGameLib.OnCredits`

**Registered by:** [PreGame/Credits](../addons/PreGame-Credits.md)

<a id="ev-showdialog"></a>
### ShowDialog

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addons via `Event_FireGenericEvent`: [PreGame/Microstore](../addons/PreGame-Microstore.md), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md)

**Registered by:** [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (4), [PreGame/Microstore](../addons/PreGame-Microstore.md), [ProtectedAddons/AccountInventory](../addons/ProtectedAddons-AccountInventory.md)

<a id="ev-showdye"></a>
### ShowDye

Fires whenever the player interacts with a stylist NPC.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client (NPC interaction)
- fired by the client when an NPC interaction of type `Dye` (0x45) opens (the client also sends `ClientEntityInteract`) ([table](../server-feature-guide.md#npc-interactions))

**Registered by:** [CharacterCustomization](../addons/CharacterCustomization.md)

<a id="ev-showfraudreminder"></a>
### ShowFraudReminder

*Not in the client's bundled docs.*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [ProtectedAddons/Gacha](../addons/ProtectedAddons-Gacha.md)

<a id="ev-showgachaui"></a>
### ShowGachaUI

*flags: Incomplete*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 2 places that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [ProtectedAddons/Gacha](../addons/ProtectedAddons-Gacha.md)

<a id="ev-showincapacitationbar"></a>
### ShowIncapacitationBar

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [Death](../addons/Death.md)

<a id="ev-showinstancegamemodedialog"></a>
### ShowInstanceGameModeDialog

Fires whenever a player should be shown the instance difficulty window. This is primarily used when a player attempts to enter an adventure or dungeon via the entrance instead of via the group finder UI.

| Parameter | Type | Description |
|---|---|---|
| `tInfo` | Table |  Fields: `bDifficultyNormal` Boolean; `bDifficultyVeteran` Boolean; `bFlagsScaling` Boolean; `eExistingDifficulty` GroupLib.Difficulty; `bExistingScaling` Boolean |

*Argument types passed by the client binary:* `T` → (Table)

**Trigger:** traced (indirect)
- server message `ServerShowInstanceGameModeDialog` (0x164) — handler fires it through 2 helper calls

**Registered by:** [InstanceSettings](../addons/InstanceSettings.md)

<a id="ev-showinstancerestricteddialog"></a>
### ShowInstanceRestrictedDialog

*flags: Deprecated, NotTested*

*Developer note (from the docs):* Unsure of how to get this to fire.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerShowInstanceRestrictedDialog` (0x158) — handler fires it directly

**Registered by:** [InstanceSettings](../addons/InstanceSettings.md)

<a id="ev-showinstancewaitingdialog"></a>
### ShowInstanceWaitingDialog

*flags: Deprecated, NotTested*

*Developer note (from the docs):* Unsure of what fires this.

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-showinventory"></a>
### ShowInventory

Fires in response to the ShowInventory() function.

| Parameter | Type | Description |
|---|---|---|
| `bShow` | Boolean | Whether the inventory should be shown or not. |

*Argument types passed by the client binary:* `b` → (Boolean)

**Trigger:** client-internal
- fired from client code in 3 places that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).
- also fired synchronously by Lua API calls: `Global.OpenInventory`, `ZoneMapWindow.ShowInventory`, `CharacterTitle.OpenInventory`
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [WelcomeWindow](../addons/WelcomeWindow.md)

**Registered by:** [Inventory](../addons/Inventory.md)

<a id="ev-showitemindressingroom"></a>
### ShowItemInDressingRoom

Fires when the player presses Control + right click on a piece of equipment in a bag window.

| Parameter | Type | Description |
|---|---|---|
| `itemPreview` | Item | The item that the player wants to preview. |

*Argument types passed by the client binary:* `O` → (Item)

**Trigger:** client-internal
- fired from client code in 2 places that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [ContextMenuItem](../addons/ContextMenuItem.md)

<a id="ev-showloconworldmap"></a>
### ShowLocOnWorldMap

Fires whenever a player clicks a location that was linked in an galactic archive article or quest.

| Parameter | Type | Description |
|---|---|---|
| `tLocationInfo` | Table |  Fields: `zoneMap` Table; `worldLoc` Table |

*Argument types passed by the client binary:* `T` → (Table)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [ZoneMap](../addons/ZoneMap.md)

<a id="ev-shownearestrapidtransportnode"></a>
### ShowNearestRapidTransportNode

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [WelcomeWindow](../addons/WelcomeWindow.md)

**Registered by:** [TaxiMap](../addons/TaxiMap.md)

<a id="ev-showneedsfunds"></a>
### ShowNeedsFunds

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addons via `Event_FireGenericEvent`: [PreGame/Microstore](../addons/PreGame-Microstore.md), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md)

**Registered by:** [PreGame/Microstore](../addons/PreGame-Microstore.md), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md)

<a id="ev-showpremiumpage"></a>
### ShowPremiumPage

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md)

**Registered by:** [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md)

<a id="ev-showpurchasereminder"></a>
### ShowPurchaseReminder

*flags: Incomplete*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [ProtectedAddons/Gacha](../addons/ProtectedAddons-Gacha.md)

<a id="ev-showquestlog"></a>
### ShowQuestLog

Fires when the UI calls the Event_ShowQuestLoc() function.

| Parameter | Type | Description |
|---|---|---|
| `idQuest` | Integer | The id number of the quest that the quest log should open to. |

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).
- also fired synchronously by Lua API call: `Global.Event_ShowQuestLog`
- fired from Lua by shipped addons via `Event_FireGenericEvent`: [Challenges](../addons/Challenges.md), [ChatLog](../addons/ChatLog.md), [ProgressLog](../addons/ProgressLog.md), [QuestTracker](../addons/QuestTracker.md)

**Registered by:** [ProgressLog](../addons/ProgressLog.md), [QuestLog](../addons/QuestLog.md)

<a id="ev-showrealmbank"></a>
### ShowRealmBank

*Not in the client's bundled docs.*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client (NPC interaction)
- fired by the client when an NPC interaction of type `SharedRealmBank` (0x43) opens (the client also sends `ClientEntityInteract`) ([table](../server-feature-guide.md#npc-interactions))

**Registered by:** [RealmBankViewer](../addons/RealmBankViewer.md)

<a id="ev-showresurrectdialog"></a>
### ShowResurrectDialog

Fires when the player shows up as a ghost after death and when the player's resurrect options update.

| Parameter | Type | Description |
|---|---|---|
| `bPlayerIsDead` | Boolean | Whether the player is dead or not. |
| `bWakeHere` | Boolean | Whether the player has the option to resurrect at their current location or not. |
| `bRezHolocrypt` | Boolean | Whether the player has the option to resurrect at the nearest holocrypt or not. |
| `bExitInstance` | Boolean | Whether the player has the option to exit the instance to resurrect or not. This option is only available during dungeons, adventures, and shiphand missions. |
| `bRezAtCaster` | Boolean | Whether the player has the option to resurrect at the same location as a player who revived them or not. |
| `bHasRezFromPlayer` | Boolean | Whether another player has attempted to revive the player or not. |
| `nTimeBeforeRez` | Integer | How long the player must wait before they are able to select any resurrect options, in milliseconds. |
| `nTimeBeforeWakeHere` | Integer | The amount of time before the player is able to use the "Wake Here" option, in milliseconds. |
| `nForceRezTimer` | Integer | The amount of time before the player is forced to resurrect at the nearest holocrypt. |

*Argument types passed by the client binary:* `T` → (Table) — **differs from the documented parameters: the client passes a single table; the documented parameters are presumably its fields.**

**Trigger:** traced (indirect)
- server message `ServerResurrectionShow` (0x1B3) — handler fires it through 2 helper calls

**Registered by:** [AbilityAMPs](../addons/AbilityAMPs.md), [Datachron](../addons/Datachron.md), [Death](../addons/Death.md), [PathExplorerContent](../addons/PathExplorerContent.md), [PathSettlerContent](../addons/PathSettlerContent.md), [QuestTracker](../addons/QuestTracker.md), [XPBar](../addons/XPBar.md)

<a id="ev-showtutorial"></a>
### ShowTutorial

Fires whenever a tutorial should be shown or when the UI calls Event_ShowTutorial(). It informs the UI which tutorial to display and where to display it.

| Parameter | Type | Description |
|---|---|---|
| `idTutorial` | Integer | The tutorial's id number. |
| `bInstant` | Boolean | Whether the tutorial is shown immediately or is placed in a queue. |
| `strText` | String | The text for the tutorial. |
| `eAnchor` | GameLib.CodeEnumTutorialAnchor | The anchor that the tutorial should be attached to. |
| `wndContainer` | Window | The window where the tutorial is displayed. |
| `nOffsetX` | Integer | The amount the window is offset from the anchor along the X axis. |
| `nOffsetY` | Integer | The amount the window is offset from the anchor point along the Y axis. |

*Argument types passed by the client binary:* `ibSibWiii` → (Integer, Boolean, String, Integer, Boolean, ?W, Integer, Integer, Integer) — **differs from the documented parameters: docs list 7 parameters, client passes 9.**

**Trigger:** server (ServerQuestLuaEvent by id)
- fired when the server sends `ServerQuestLuaEvent` (0x359) with LuaEvent id **40** (row of `LuaEvent.tbl`, argument types `i`). Scripted content (quests, adventures, battlegrounds) uses this to drive custom HUD events.

**Registered by:** [Tutorial](../addons/Tutorial.md)

<a id="ev-shuttlepromptclose"></a>
### ShuttlePromptClose

Fires whenever the player interacts with another unit or moves too far from a shuttle NPC while interacting with it.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client (NPC interaction)
- fired by the client when an NPC interaction of type `Shuttle` (0x2D) closes (e.g. `ServerInteractionChange` for the current unit) ([table](../server-feature-guide.md#npc-interactions))

**Registered by:** no shipped addon

<a id="ev-sliderbarchanged"></a>
### SliderBarChanged

*documented under [SliderBar](../libraries/SliderBar.md#ev-sliderbarchanged); flags: Incomplete*

| Parameter | Type | Description |
|---|---|---|
| `fNewValue` | Float |  |
| `fOldValue` | Float |  |

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-sliderbarchanging"></a>
### SliderBarChanging

*documented under [SliderBar](../libraries/SliderBar.md#ev-sliderbarchanging); flags: Incomplete*

| Parameter | Type | Description |
|---|---|---|
| `fNewValue` | Float |  |
| `fOldValue` | Float |  |
| `bOkToChange` | Boolean |  |

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-socialwindowhasbeenclosed"></a>
### SocialWindowHasBeenClosed

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [SocialPanel](../addons/SocialPanel.md)

**Registered by:** no shipped addon

<a id="ev-soldierholdoutdeath"></a>
### SoldierHoldoutDeath

Fires if a player that has either triggered the Holdout or damaged Holdout NPCs dies.

| Parameter | Type | Description |
|---|---|---|
| `solHoldout` | SoldierEvent | The holdout that the player was participating in. |

*Argument types passed by the client binary:* `#` → (SoldierEvent)

**Trigger:** traced (direct)
- server message `ServerPathSoldierHoldoutDeath` (0x67F) — handler fires it directly

**Registered by:** [PathSoldierContent](../addons/PathSoldierContent.md)

<a id="ev-soldierholdoutend"></a>
### SoldierHoldoutEnd

Fires whenever a soldier holdout ends, no matter if it was successful or unsuccessful. This event fires for everyone who participated in the holdout.

| Parameter | Type | Description |
|---|---|---|
| `solHoldout` | SoldierEvent | The holdout that ended. |
| `eReason` | Integer | The reason the holdout ended. This value lines up with the PathMission.PlayerPathSoldierResult set of int constants. |

*Argument types passed by the client binary:* `#i` → (SoldierEvent, Integer)

**Trigger:** traced (direct)
- server message `ServerPathSoldierHoldoutEnd` (0x67C) — handler fires it directly
- fired when the server sends `ServerQuestLuaEvent` (0x359) with LuaEvent id **6** (row of `LuaEvent.tbl`, argument types `i`). Scripted content (quests, adventures, battlegrounds) uses this to drive custom HUD events.

**Registered by:** [PathSoldierContent](../addons/PathSoldierContent.md), [PathTracker](../addons/PathTracker.md)

<a id="ev-soldierholdoutnextwave"></a>
### SoldierHoldoutNextWave

Fires whenever the next wave of a soldier holdout begins. This event fires for everyone participating in the holdout.

| Parameter | Type | Description |
|---|---|---|
| `solHoldout` | SoldierEvent | The holdout that triggered the event. |

*Argument types passed by the client binary:* `#` → (SoldierEvent)

**Trigger:** traced (direct)
- server message `ServerPathSoldierHoldOutNextWave` (0x679) — handler fires it directly
- fired when the server sends `ServerQuestLuaEvent` (0x359) with LuaEvent id **5** (row of `LuaEvent.tbl`, argument types `b`). Scripted content (quests, adventures, battlegrounds) uses this to drive custom HUD events.

**Registered by:** [PathSoldierContent](../addons/PathSoldierContent.md), [PathTracker](../addons/PathTracker.md)

<a id="ev-soldierholdoutstatus"></a>
### SoldierHoldoutStatus

Fires whenever a holdout's state updates. This is sent to every player involved in the holdout.

| Parameter | Type | Description |
|---|---|---|
| `solUpdated` | SoldierEvent | The soldier event whose state was updated. |

*Argument types passed by the client binary:* `#` → (SoldierEvent)

**Trigger:** traced (direct)
- server message `ServerPathSoldierHoldoutStatus` (0x67B) — handler fires it directly

**Registered by:** [BuildMap](../addons/BuildMap.md), [Challenges](../addons/Challenges.md), [PathSoldierContent](../addons/PathSoldierContent.md), [PathTracker](../addons/PathTracker.md)

<a id="ev-specchanged"></a>
### SpecChanged

Fires whenever the player attempts to change their spec. This event is only seen by the player that triggers the event.

| Parameter | Type | Description |
|---|---|---|
| `nSpecIndex` | Integer | The index of the spec that the player changed to. |
| `eResult` | AbilityBook.CodeEnumSpecError | The result of the player's attempt to change their spec. This will show any errors caused by the attempt, or OK if successful. |

*Argument types passed by the client binary:* `ii` → (Integer, Integer)

**Trigger:** traced (direct)
- server message `ServerSpecChanged` (0x175) — handler fires it directly
- also fired synchronously by Lua API calls: `AbilityBook.SetCurrentSpec`, `AbilityBook.NextSpec`, `AbilityBook.PrevSpec`

**Registered by:** [Abilities](../addons/Abilities.md)

<a id="ev-spellcastfailed"></a>
### SpellCastFailed

*documented under [Unit](../libraries/Unit.md#ev-spellcastfailed); flags: NotImplemented*

An event that fires whenever a spell is canceled by any means

| Parameter | Type | Description |
|---|---|---|
| `eMessageType` | Integer | An enum representing how long it will be before the unit can cast again. This value is currently set to ECombatMessageType, which is not available to the Lua API at the moment. |
| `eCastResult` | Integer | An enum representing why the cast failed. This value uses the ESpell4CastResult enum, which is not available to players at the moment. |
| `unitTarget` | Unit | The target of the failed spell |
| `unitSource` | Unit | The caster of the failed spell |
| `strMessage` | String | A string describing why the spell failed |
| `strSpellName` | string | The name of the spell that failed |

*Developer note (from the docs):* Need to give Lua access to ECombatMessageType and ESpell4CastResul

*Argument types passed by the client binary:* `iiUUSS` → (Integer, Integer, Unit, Unit, String, String)

**Trigger:** traced (indirect)
- server message `ServerSpellReflect` (0x7F6) — handler fires it through 3 helper calls

**Registered by:** [FloatText](../addons/FloatText.md)

<a id="ev-spellcastwithservicetoken"></a>
### SpellCastWithServiceToken

*flags: Incomplete*

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** traced (indirect)
- server message `ServerSpellCastResult` (0x7FC) — handler fires it through 2 helper calls

**Registered by:** [ServiceTokenConfirmation](../addons/ServiceTokenConfirmation.md)

<a id="ev-spinnerchanged"></a>
### SpinnerChanged

*documented under [Spinner](../libraries/Spinner.md#ev-spinnerchanged); flags: Incomplete*

| Parameter | Type | Description |
|---|---|---|
| `fNewValue` | Float |  |
| `fOldValue` | Float |  |

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-spinnerchanging"></a>
### SpinnerChanging

*documented under [Spinner](../libraries/Spinner.md#ev-spinnerchanging); flags: Incomplete*

| Parameter | Type | Description |
|---|---|---|
| `fNewValue` | Float |  |
| `fOldValue` | Float |  |
| `bOkToChange` | Boolean |  |

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-splinehintobjectend"></a>
### SplineHintObjectEnd

*flags: Deprecated, NotTested*

*Developer note (from the docs):* No clue how to fire this.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** no shipped addon

<a id="ev-splititemstack"></a>
### SplitItemStack

Fires whenever the player attempts to split a stack of items in their inventory. The default keybind for this is Shift + Left Click on the item. This event is only fired for the player who tried to split the stack.

| Parameter | Type | Description |
|---|---|---|
| `itemSplitting` | Item | The item stack that the player is trying to split. |

*Argument types passed by the client binary:* `O` → (Item)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [ContextMenuItem](../addons/ContextMenuItem.md)

<a id="ev-sprintenergyupdated"></a>
### SprintEnergyUpdated

*flags: Incomplete*

*Argument types passed by the client binary:* `ii` → (Integer, Integer)

**Trigger:** traced (indirect)
- server message `ServerEntityStatUpdateFloat` (0x935) — handler fires it through 2 helper calls
- server message `ServerEntityStatUpdateInteger` (0x938) — handler fires it through 2 helper calls

**Registered by:** [SprintMeter](../addons/SprintMeter.md)

<a id="ev-sprintstateupdated"></a>
### SprintStateUpdated

*flags: Incomplete*

*Argument types passed by the client binary:* `b` → (Boolean)

**Trigger:** traced (direct)
- server message `ServerSpellFinish` (0x7FE) — handler fires it directly
- server message `ServerSpellCastResult` (0x7FC) — handler fires it through 2 helper calls
- server message `ServerSpellConfirmCast` (0x7FD) — handler fires it through 2 helper calls
- server message `ServerSpellStart` (0x7FF) — handler fires it through 2 helper calls
- server message `ServerChangeWorld` (0x0AD) — handler fires it through 3 helper calls

**Registered by:** [SprintMeter](../addons/SprintMeter.md)

<a id="ev-stalkerwoundsupdate"></a>
### StalkerWoundsUpdate

*flags: Deprecated, NotStandard*

| Parameter | Type | Description |
|---|---|---|
| `percent` | Integer |  |
| `numWounds` | Integer |  |

*Developer note (from the docs):* This does not appear to be fired and should be removed.

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-stancechanged"></a>
### StanceChanged

Fires whenever the player changes their character's innate ability. This event is only sent to the player who triggered it.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerStanceChanged` (0x19F) — handler fires it directly

**Registered by:** [ActionBarFrame](../addons/ActionBarFrame.md)

<a id="ev-startspellthreshold"></a>
### StartSpellThreshold

Fires whenever the player uses a spell that can be used multiple times within the same cooldown, such as the Warrior's Rampage or Esper's Telekinetic Strike.

| Parameter | Type | Description |
|---|---|---|
| `idSpell` | Integer | The id number of the spell that triggered this event. |
| `nMaxThresholds` | Integer | The maximum number of thresholds the spell has |
| `eCastMethod` | Spell.CodeEnumCastMethod | The method the player used to activate the spell. |

*Argument types passed by the client binary:* `iii` → (Integer, Integer, Integer)

**Trigger:** inferred from naming
- probably `ServerSpellThresholdStart` (0x816) (name match only; no handler path found)

**Registered by:** [CastBar](../addons/CastBar.md)

<a id="ev-stoptalkingcommdisplay"></a>
### StopTalkingCommDisplay

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Datachron](../addons/Datachron.md)

**Registered by:** [CommDisplay](../addons/CommDisplay.md)

<a id="ev-storebannersready"></a>
### StoreBannersReady

*Not in the client's bundled docs.*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md), [WelcomeWindow](../addons/WelcomeWindow.md)

<a id="ev-storecatalogready"></a>
### StoreCatalogReady

*flags: Incomplete*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerStoreFinalise` (0x987) — handler fires it directly

**Registered by:** [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (3), [PreGame/Character](../addons/PreGame-Character.md), [PreGame/CharacterSelection](../addons/PreGame-CharacterSelection.md), [PreGame/Microstore](../addons/PreGame-Microstore.md)

<a id="ev-storecatalogupdated"></a>
### StoreCatalogUpdated

*flags: Incomplete*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `Msg_0x989` (0x989) — handler fires it directly

**Registered by:** [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md)

<a id="ev-storeclosed"></a>
### StoreClosed

*flags: Incomplete*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (indirect)
- server message `ServerChangeWorld` (0x0AD) — handler fires it through 3 helper calls
- server message `ServerForceKick` (0x36A) — handler fires it through 3 helper calls
- server message `ServerLogout` (0x594) — handler fires it through 3 helper calls
- also fired synchronously by Lua API calls: `Global.OpenAccountInventory`, `Global.OpenInventory`, `Global.OpenFortunes`, `Global.CloseStore`

**Registered by:** [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md)

<a id="ev-storecompleteordervirtualcurrencypackageresult"></a>
### StoreCompleteOrderVirtualCurrencyPackageResult

*Not in the client's bundled docs.*

*Argument types passed by the client binary:* `bi` → (Boolean, Integer)

**Trigger:** traced (direct)
- server message `Msg_0x990` (0x990) — handler fires it directly

**Registered by:** no shipped addon

<a id="ev-storeerror"></a>
### StoreError

*flags: Incomplete*

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** traced (direct)
- server message `Msg_0x98A` (0x98A) — handler fires it directly
- also fired synchronously by Lua API call: `StorefrontLib.PurchaseOffer`

**Registered by:** [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (2)

<a id="ev-storelinksrefresh"></a>
### StoreLinksRefresh

*flags: Incomplete*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerStoreFinalise` (0x987) — handler fires it directly

**Registered by:** [Housing](../addons/Housing.md) (3), [GuildRegistration](../addons/GuildRegistration.md) (2), [WelcomeWindow](../addons/WelcomeWindow.md) (2), [BankViewer](../addons/BankViewer.md), [Challenges](../addons/Challenges.md), [Character](../addons/Character.md), [CharacterCustomization](../addons/CharacterCustomization.md), [Costumes](../addons/Costumes.md), [Death](../addons/Death.md), [Inventory](../addons/Inventory.md), [Mail](../addons/Mail.md), [MarketplaceAuction](../addons/MarketplaceAuction.md), [MarketplaceCommodity](../addons/MarketplaceCommodity.md), [MatchMaker](../addons/MatchMaker.md), [MountCustomization](../addons/MountCustomization.md), [PrimalMatrix](../addons/PrimalMatrix.md), [ProtectedAddons/Gacha](../addons/ProtectedAddons-Gacha.md), [RealmBankViewer](../addons/RealmBankViewer.md), [ServiceTokenConfirmation](../addons/ServiceTokenConfirmation.md), [SocialPanel](../addons/SocialPanel.md), [SupplySatchel](../addons/SupplySatchel.md), [TaxiMap](../addons/TaxiMap.md), [VanityPets](../addons/VanityPets.md)

<a id="ev-storepurchasehistoryready"></a>
### StorePurchaseHistoryReady

*flags: Incomplete*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `Msg_0x98E` (0x98E) — handler fires it directly

**Registered by:** [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md)

<a id="ev-storepurchaseofferresult"></a>
### StorePurchaseOfferResult

*flags: Incomplete*

*Argument types passed by the client binary:* `bi` → (Boolean, Integer)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md)

<a id="ev-storepurchasevirtualcurrencypackageresult"></a>
### StorePurchaseVirtualCurrencyPackageResult

*flags: Incomplete*

**Trigger:** traced (direct)
- server message `Msg_0x991` (0x991) — handler fires it directly

**Registered by:** [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md)

<a id="ev-storerealcurrencypurchasehistoryready"></a>
### StoreRealCurrencyPurchaseHistoryReady

*flags: Incomplete*

**Trigger:** unknown

**Registered by:** [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md)

<a id="ev-storypaneldialog-hide"></a>
### StoryPanelDialog_Hide

Fires whenever the UI is supposed to stop showing the currently displayed Story Panel. This event is fired to individual players.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerStoryPanelHide` (0x759) — handler fires it directly
- server message `ServerCinematicComplete` (0x210) — handler fires it through 3 helper calls
- server message `ServerCinematicCamera` (0x218) — handler fires it through 3 helper calls

**Registered by:** [StoryPanel](../addons/StoryPanel.md)

<a id="ev-storypaneldialog-show"></a>
### StoryPanelDialog_Show

Fires whenever the UI is supposed to show a Story Panel window.

| Parameter | Type | Description |
|---|---|---|
| `ePanel` | GameLib.CodeEnumStoryPanel | The type of story panel that should be shown. |
| `arMessageLines` | String[] | An array of text to show in the story panel. |
| `fDisplayTime` | Float | The amount of time before the Story Panel stould stop being shown. |
| `eStyle` | GameLib.CodeEnumStoryPanelStyle | The style flag for the story panel window. |

*Argument types passed by the client binary:* `iTfi` → (Integer, Table, Float, Integer) — **differs from the documented parameters: parameter `arMessageLines` is documented as String but the client passes Table.**

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [StoryPanel](../addons/StoryPanel.md)

<a id="ev-stringcopiedtoclipboard"></a>
### StringCopiedToClipboard

*documented under [ActionConfirmButton](../libraries/ActionConfirmButton.md#ev-stringcopiedtoclipboard); flags: Incomplete*

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-stunvgpressed"></a>
### StunVGPressed

Fired once every half second that the player is stunned. This informs the UI of whether the player pressed the correct button to break out of the stun. This event is only fired for the person who is stunned.

| Parameter | Type | Description |
|---|---|---|
| `bButtonPressed` | Boolean | Whether the player pressed the correct button or not. |

*Argument types passed by the client binary:* `b` → (Boolean)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [CrowdControlGameplay](../addons/CrowdControlGameplay.md)

<a id="ev-subscriptionexpired"></a>
### SubscriptionExpired

*documented under [CharacterScreenLib](../libraries/CharacterScreenLib.md#ev-subscriptionexpired); flags: Deprecated, DevOnly, Incomplete*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [PreGame/AccountServices](../addons/PreGame-AccountServices.md)

<a id="ev-subzonechanged"></a>
### SubZoneChanged

Fires whenever the player moves into a new subzone.

| Parameter | Type | Description |
|---|---|---|
| `idZone` | Integer | The id number for subzone. |
| `strSubZoneName` | String | The name of the subzone. |

*Argument types passed by the client binary:* `iS` → (Integer, String)

**Trigger:** client-internal
- fired from client code in 4 places that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [Challenges](../addons/Challenges.md), [FloatText](../addons/FloatText.md), [Mail](../addons/Mail.md), [MiniMap](../addons/MiniMap.md), [PathTracker](../addons/PathTracker.md), [QuestTracker](../addons/QuestTracker.md), [TaxiMap](../addons/TaxiMap.md), [Who](../addons/Who.md), [ZoneMap](../addons/ZoneMap.md)

<a id="ev-suggestedcontent-showmatch"></a>
### SuggestedContent_ShowMatch

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [WelcomeWindow](../addons/WelcomeWindow.md)

**Registered by:** [MatchMaker](../addons/MatchMaker.md)

<a id="ev-suggestedmenuresult"></a>
### SuggestedMenuResult

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [SuggestedMenu](../addons/SuggestedMenu.md)

**Registered by:** [ChatLog](../addons/ChatLog.md), [Mail](../addons/Mail.md)

<a id="ev-supplysatchelclosed"></a>
### SupplySatchelClosed

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [SupplySatchel](../addons/SupplySatchel.md)

**Registered by:** [Inventory](../addons/Inventory.md)

<a id="ev-supplysatchelopen"></a>
### SupplySatchelOpen

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [SupplySatchel](../addons/SupplySatchel.md)

**Registered by:** [Inventory](../addons/Inventory.md)

<a id="ev-supportticketsubmitted"></a>
### SupportTicketSubmitted

*documented under [ActionConfirmButton](../libraries/ActionConfirmButton.md#ev-supportticketsubmitted); flags: Incomplete*

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-systemkeydown"></a>
### SystemKeyDown

*documented under [Apollo](../libraries/Apollo.md#ev-systemkeydown)*

Fires whenever the player presses a key.

| Parameter | Type | Description |
|---|---|---|
| `nKey` | Integer | The ASCII code for the key that was pressed. |

**Trigger:** unknown

**Registered by:** [ProtectedAddons/Options](../addons/ProtectedAddons-Options.md), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md)
