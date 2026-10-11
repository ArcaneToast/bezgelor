# Events: D

[← Events overview](../events.md) · [Index](../index.md) · [Server feature guide](../server-feature-guide.md)

[A](A.md) · [B](B.md) · [C](C.md) · **D** · [E](E.md) · [F](F.md) · [G](G.md) · [H](H.md) · [I](I.md) · [K](K.md) · [L](L.md) · [M](M.md) · [N](N.md) · [O](O.md) · [P](P.md) · [Q](Q.md) · [R](R.md) · [S](S.md) · [T](T.md) · [U](U.md) · [V](V.md) · [W](W.md) · [Z](Z.md)

<a id="ev-dailyloginupdate"></a>
### DailyLoginUpdate

*flags: Incomplete*

*Argument types passed by the client binary:* `T` → (Table)

**Trigger:** traced (indirect)
- server message `ServerDailyLoginUpdate` (0x96E) — handler fires it through 2 helper calls

**Registered by:** [WelcomeWindow](../addons/WelcomeWindow.md)

<a id="ev-damageorhealingdone"></a>
### DamageOrHealingDone

*documented under [CombatFloater](../libraries/CombatFloater.md#ev-damageorhealingdone)*

Fires whenever damage or healing is done to a unit within the player's area of interest.

| Parameter | Type | Description |
|---|---|---|
| `unitCaster` | Unit | The unit that used the ability that caused the damage or healing. |
| `unitTarget` | Unit | The unit that received the damage or healing. |
| `eDamageType` | GameLib.CodeEnumDamageType | The type of damage that was done to the target. |
| `nHealthChange` | Integer | The amount that the target's health was changed by. |
| `nShieldAbsorbAmount` | Integer | The amount of damage that was absorbed by the unit's shields. |
| `nAbsorbedAmount` | Integer | The amount of damage that was absorbed by the unit's absorption shield. |
| `bIsCritical` | Boolean | Whether the damage or healing effect was a critical hit. |
| `strSpellName` | String | The name of the ability that caused the damage or healing. |

*Argument types passed by the client binary:* `UUiiiibS` → (Unit, Unit, Integer, Integer, Integer, Integer, Boolean, String)

**Trigger:** traced (direct)
- server message `ServerPlayerHealthUpdate` (0x92F) — handler fires it directly
- also fired synchronously by Lua API call: `CombatFloater.TestTextFloater`

**Registered by:** [FloatText](../addons/FloatText.md)

<a id="ev-dashcastfail"></a>
### DashCastFail

Fires when the player attempts to dash while they have no dash charges.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** no shipped addon

<a id="ev-dashcastsuccess"></a>
### DashCastSuccess

Fires when the player successfully dashes.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** no shipped addon

<a id="ev-dashenergyupdated"></a>
### DashEnergyUpdated

*flags: Incomplete*

*Argument types passed by the client binary:* `ii` → (Integer, Integer)

**Trigger:** traced (indirect)
- server message `ServerEntityStatUpdateFloat` (0x935) — handler fires it through 2 helper calls
- server message `ServerEntityStatUpdateInteger` (0x938) — handler fires it through 2 helper calls

**Registered by:** [SprintMeter](../addons/SprintMeter.md)

<a id="ev-datachron-hidecallpulse"></a>
### Datachron_HideCallPulse

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [HUDAlerts](../addons/HUDAlerts.md)

**Registered by:** [Datachron](../addons/Datachron.md)

<a id="ev-datachron-loadhousingcontent"></a>
### Datachron_LoadHousingContent

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [Housing](../addons/Housing.md)

<a id="ev-datachron-loadpathexplorercontent"></a>
### Datachron_LoadPathExplorerContent

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Datachron](../addons/Datachron.md)

**Registered by:** no shipped addon

<a id="ev-datachron-loadpathscientistcontent"></a>
### Datachron_LoadPathScientistContent

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Datachron](../addons/Datachron.md)

**Registered by:** no shipped addon

<a id="ev-datachron-loadpathsettlercontent"></a>
### Datachron_LoadPathSettlerContent

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Datachron](../addons/Datachron.md)

**Registered by:** no shipped addon

<a id="ev-datachron-loadpathsoldiercontent"></a>
### Datachron_LoadPathSoldierContent

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Datachron](../addons/Datachron.md)

**Registered by:** no shipped addon

<a id="ev-datachron-loadquestholdoutcontent"></a>
### Datachron_LoadQuestHoldoutContent

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Datachron](../addons/Datachron.md)

**Registered by:** no shipped addon

<a id="ev-datachron-soldiermissionsclosed"></a>
### Datachron_SoldierMissionsClosed

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [PathSoldierContent](../addons/PathSoldierContent.md)

**Registered by:** no shipped addon

<a id="ev-datachron-toggleholdoutcontent"></a>
### Datachron_ToggleHoldoutContent

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Datachron](../addons/Datachron.md)

**Registered by:** no shipped addon

<a id="ev-datachron-togglepathcontent"></a>
### Datachron_TogglePathContent

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Datachron](../addons/Datachron.md)

**Registered by:** no shipped addon

<a id="ev-datachroncallcleared"></a>
### DatachronCallCleared

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Datachron](../addons/Datachron.md)

**Registered by:** [HUDAlerts](../addons/HUDAlerts.md)

<a id="ev-datachroncallincoming"></a>
### DatachronCallIncoming

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Datachron](../addons/Datachron.md)

**Registered by:** [HUDAlerts](../addons/HUDAlerts.md)

<a id="ev-datachroncallmissed"></a>
### DatachronCallMissed

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Datachron](../addons/Datachron.md)

**Registered by:** [HUDAlerts](../addons/HUDAlerts.md)

<a id="ev-datachrondecoratebtn"></a>
### DatachronDecorateBtn

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Housing](../addons/Housing.md)

**Registered by:** no shipped addon

<a id="ev-datachronhousinglistbtn"></a>
### DatachronHousingListBtn

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Housing](../addons/Housing.md)

**Registered by:** no shipped addon

<a id="ev-datachronlandscapebtn"></a>
### DatachronLandscapeBtn

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Housing](../addons/Housing.md)

**Registered by:** no shipped addon

<a id="ev-datachronminimized"></a>
### DatachronMinimized

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Datachron](../addons/Datachron.md)

**Registered by:** no shipped addon

<a id="ev-datachronoptionsbtn"></a>
### DatachronOptionsBtn

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Housing](../addons/Housing.md)

**Registered by:** no shipped addon

<a id="ev-datachronpanel-playerpathshow"></a>
### DatachronPanel_PlayerPathShow

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [PathTracker](../addons/PathTracker.md)

**Registered by:** [PlayerPath](../addons/PlayerPath.md)

<a id="ev-datachronremodel2btn"></a>
### DatachronRemodel2Btn

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Housing](../addons/Housing.md)

**Registered by:** no shipped addon

<a id="ev-datachronremodelbtn"></a>
### DatachronRemodelBtn

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Housing](../addons/Housing.md)

**Registered by:** no shipped addon

<a id="ev-datachronrestored"></a>
### DatachronRestored

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Datachron](../addons/Datachron.md)

**Registered by:** no shipped addon

<a id="ev-datacubeplaybackended"></a>
### DatacubePlaybackEnded

Fires when a datacube's VO ends or is forced to end.

**Trigger:** unknown

**Registered by:** [HUDAlerts](../addons/HUDAlerts.md), [LoreWindow](../addons/LoreWindow.md)

<a id="ev-datacubeupdated"></a>
### DatacubeUpdated

Fires when the player unlocks with a new datacube, journal entry, or Tales From Beyond the Fringe.

| Parameter | Type | Description |
|---|---|---|
| `idEntry` | Integer | The id number for the entry. |
| `bIsVolume` | Boolean | Whether or not the entry was unlocked by entering a trigger volume. |

*Developer note (from the docs):* Also fires when all datacube info is forgotten.

*Argument types passed by the client binary:* `()` (no arguments) — **differs from the documented parameters: docs list 2 parameters, client passes 0.**

**Trigger:** traced (direct)
- server message `Msg_0x0DF` (0x0DF) — handler fires it directly
- server message `ServerDatacubeUpdateList` (0x0E0) — handler fires it directly
- server message `ServerDatacubeUpdate` (0x0E1) — handler fires it directly
- server message `ServerDatacubeVolumeUpdate` (0x0E2) — handler fires it directly

**Registered by:** [HUDAlerts](../addons/HUDAlerts.md), [LoreWindow](../addons/LoreWindow.md)

<a id="ev-death"></a>
### Death

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [Character](../addons/Character.md), [FloatText](../addons/FloatText.md)

<a id="ev-debugprerequisite"></a>
### DebugPrerequisite

*flags: Deprecated, NotTested*

Fires when certain dev commands are used. Displays the debug string for prereqs.

| Parameter | Type | Description |
|---|---|---|
| `outputStr` | String |  |

*Developer note (from the docs):* Not player facing.

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-decorpreviewclose"></a>
### DecorPreviewClose

Fires whenever a decor or plug preview window closes.

**Trigger:** unknown

**Registered by:** [Housing](../addons/Housing.md)

<a id="ev-decorpreviewopen"></a>
### DecorPreviewOpen

Fires whenever the player opens the decor or plug preview window.

| Parameter | Type | Description |
|---|---|---|
| `idItemDisplayed` | Integer | The id number for the plug or decor being previewed. |

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [ContextMenuItem](../addons/ContextMenuItem.md)

<a id="ev-deleteitemrequested"></a>
### DeleteItemRequested

*documented under [ActionConfirmButton](../libraries/ActionConfirmButton.md#ev-deleteitemrequested); flags: Incomplete*

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-dialog-close"></a>
### Dialog_Close

Fires whenever the player picks a dialog option that should close the dialog window.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerDialogEnd` (0x358) — handler fires it directly
- server message `ServerDialogStart` (0x357) — handler fires it through 2 helper calls
- server message `ServerUnitInUse` (0x755) — handler fires it through 2 helper calls
- fired by the client when an NPC interaction of type `QuestReward` (0x0B) closes (e.g. `ServerInteractionChange` for the current unit) ([table](../server-feature-guide.md#npc-interactions))
- fired by the client when an NPC interaction of type `QuestInstant` (0x0C) closes (e.g. `ServerInteractionChange` for the current unit) ([table](../server-feature-guide.md#npc-interactions))
- fired by the client when an NPC interaction of type `QuestNewMain` (0x0D) closes (e.g. `ServerInteractionChange` for the current unit) ([table](../server-feature-guide.md#npc-interactions))
- fired by the client when an NPC interaction of type `QuestNewMain2` (0x0E) closes (e.g. `ServerInteractionChange` for the current unit) ([table](../server-feature-guide.md#npc-interactions))
- fired by the client when an NPC interaction of type `QuestNewMain3` (0x0F) closes (e.g. `ServerInteractionChange` for the current unit) ([table](../server-feature-guide.md#npc-interactions))
- fired by the client when an NPC interaction of type `QuestNew` (0x10) closes (e.g. `ServerInteractionChange` for the current unit) ([table](../server-feature-guide.md#npc-interactions))
- fired by the client when an NPC interaction of type `QuestNewTradeskill` (0x11) closes (e.g. `ServerInteractionChange` for the current unit) ([table](../server-feature-guide.md#npc-interactions))
- fired by the client when an NPC interaction of type `QuestNewPVP` (0x12) closes (e.g. `ServerInteractionChange` for the current unit) ([table](../server-feature-guide.md#npc-interactions))
- fired by the client when an NPC interaction of type `QuestNewRepeatable` (0x13) closes (e.g. `ServerInteractionChange` for the current unit) ([table](../server-feature-guide.md#npc-interactions))
- fired by the client when an NPC interaction of type `TalkTo` (0x25) closes (e.g. `ServerInteractionChange` for the current unit) ([table](../server-feature-guide.md#npc-interactions))
- fired by the client when an NPC interaction of type `QuestGiving` (0x33) closes (e.g. `ServerInteractionChange` for the current unit) ([table](../server-feature-guide.md#npc-interactions))
- fired by the client when an NPC interaction of type `QuestReceiving` (0x3D) closes (e.g. `ServerInteractionChange` for the current unit) ([table](../server-feature-guide.md#npc-interactions))
- fired by the client when an NPC interaction of type `QuestGivingTradeskill` (0x3E) closes (e.g. `ServerInteractionChange` for the current unit) ([table](../server-feature-guide.md#npc-interactions))
- fired by the client when an NPC interaction of type `QuestReceivingTradeskill` (0x3F) closes (e.g. `ServerInteractionChange` for the current unit) ([table](../server-feature-guide.md#npc-interactions))
- also fired synchronously by Lua API calls: `DialogSys.End`, `DialogResponse.Select`

**Registered by:** [Datachron](../addons/Datachron.md), [Dialog](../addons/Dialog.md), [HUDAlerts](../addons/HUDAlerts.md)

<a id="ev-dialog-questshare"></a>
### Dialog_QuestShare

Fires whenever a group member attempts to share a quest that the player does not have yet.

| Parameter | Type | Description |
|---|---|---|
| `queShared` | Quest | The quest that the player is attempting to share. |
| `unitSharingPlayer` | Unit | The unit that shared the quest. |

*Argument types passed by the client binary:* `QU` → (Quest, Unit)

**Trigger:** traced (direct)
- server message `ServerQuestShared` (0x363) — handler fires it directly

**Registered by:** [QuestLog](../addons/QuestLog.md)

<a id="ev-dialog-responsetext"></a>
### Dialog_ResponseText

Fires whenever the player selects an option in the dialog text.

| Parameter | Type | Description |
|---|---|---|
| `strText` | String | The option that the player selected in the dialog tree. |

*Argument types passed by the client binary:* `s` → (String) — **differs from the documented parameters: parameter `strText` is documented as String but the client passes String.**

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).
- also fired synchronously by Lua API call: `DialogResponse.Select`

**Registered by:** no shipped addon

<a id="ev-dialog-showpvpflagwarningchanged"></a>
### Dialog_ShowPvpFlagWarningChanged

*Not in the client's bundled docs.*

**Trigger:** addon (Lua generic event)
- fired from Lua by shipped addon via `Event_FireGenericEvent`: [Dialog](../addons/Dialog.md)

**Registered by:** [OptionsInterface](../addons/OptionsInterface.md)

<a id="ev-dialog-showstate"></a>
### Dialog_ShowState

Updates and displays the Dialog's contents and responses based on the provided Ids.

| Parameter | Type | Description |
|---|---|---|
| `nStateId` | Integer | The id of the state, such as DialogState_TopicChoice or DialogState_QuestAccept or DialogState_QuestComplete or more. |
| `queDialog` | Quest | The quest associated with the dialog tree. |

*Argument types passed by the client binary:* `i` → (Integer) — **differs from the documented parameters: docs list 2 parameters, client passes 1.**

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [Datachron](../addons/Datachron.md), [Dialog](../addons/Dialog.md), [HUDAlerts](../addons/HUDAlerts.md)

<a id="ev-dialog-viewintro"></a>
### Dialog_ViewIntro

*flags: Deprecated*

*Developer note (from the docs):* This does not appear to be called in code.

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-dialogclosing"></a>
### DialogClosing

*flags: Deprecated, NotTested, NotStandard*

*Developer note (from the docs):* Unknown usage.

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-disabledgameplaysystemnotification"></a>
### DisabledGameplaySystemNotification

*flags: Incomplete*

*Argument types passed by the client binary:* `ib` → (Integer, Boolean)

**Trigger:** traced (direct)
- server message `ServerDisabledGameplaySystems` (0x366) — handler fires it directly

**Registered by:** no shipped addon

<a id="ev-dragdrop"></a>
### DragDrop

*documented under [Window](../libraries/Window.md#ev-dragdrop); flags: Incomplete*

| Parameter | Type | Description |
|---|---|---|
| `x` | Integer |  |
| `y` | Integer |  |
| `wndSource` | Window |  |
| `strType` | String |  |
| `iData` | Integer |  |
| `bDragDropHasBeenReset` | Boolean |  |

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-dragdropcancel"></a>
### DragDropCancel

*documented under [Window](../libraries/Window.md#ev-dragdropcancel); flags: Incomplete*

| Parameter | Type | Description |
|---|---|---|
| `strType` | String |  |
| `iData` | Integer |  |
| `eReason` | EDragDropCancelReason |  |
| `bDragDropHasBeenReset` | Boolean |  |

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-dragdropclear"></a>
### DragDropClear

*documented under [Window](../libraries/Window.md#ev-dragdropclear); flags: Incomplete*

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-dragdropend"></a>
### DragDropEnd

*documented under [Window](../libraries/Window.md#ev-dragdropend); flags: Incomplete*

| Parameter | Type | Description |
|---|---|---|
| `strType` | String |  |
| `iData` | Integer |  |
| `bDragDropHasBeenReset` | Boolean |  |

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-dragdropnothingcursor"></a>
### DragDropNothingCursor

*documented under [Window](../libraries/Window.md#ev-dragdropnothingcursor); flags: Incomplete*

| Parameter | Type | Description |
|---|---|---|
| `strType` | String |  |
| `iData` | Integer |  |

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-dragdropsysbegin"></a>
### DragDropSysBegin

*documented under [Apollo](../libraries/Apollo.md#ev-dragdropsysbegin)*

Fires when the player starts a drag-drop operation by holding the mouse button down while the cursor is over a BagWindow or ActionBarButton.

| Parameter | Type | Description |
|---|---|---|
| `wndSource` | Window | The window that the object originated from. |
| `strType` | String | The type of object that will be affected by the drag-drop operation. This should either be "DDBagItem" for items and "DDSpellbookItem" for spells. |
| `nStartLocation` | Integer | The location where the object was grabbed. |

**Trigger:** unknown

**Registered by:** [Housing](../addons/Housing.md), [Inventory](../addons/Inventory.md), [Runecrafting](../addons/Runecrafting.md)

<a id="ev-dragdropsysend"></a>
### DragDropSysEnd

*documented under [Apollo](../libraries/Apollo.md#ev-dragdropsysend)*

Fires whenever the player lets go of the mouse button during a drag-drop operation.

| Parameter | Type | Description |
|---|---|---|
| `strType` | String | The type of object that was dragged by the operation. |
| `nEndLocation` | Integer | The location where the object was dropped. |

**Trigger:** unknown

**Registered by:** [Abilities](../addons/Abilities.md), [Housing](../addons/Housing.md), [Inventory](../addons/Inventory.md), [Runecrafting](../addons/Runecrafting.md)

<a id="ev-dragdroptargetnotify"></a>
### DragDropTargetNotify

*documented under [Window](../libraries/Window.md#ev-dragdroptargetnotify); flags: Incomplete*

| Parameter | Type | Description |
|---|---|---|
| `bMe` | Boolean |  |

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-duelaccepted"></a>
### DuelAccepted

Fires whenever a player accepts a duel request.

| Parameter | Type | Description |
|---|---|---|
| `fCountdownTimer` | Float | The countdown timer before the duel starts (in seconds). |

*Argument types passed by the client binary:* `f` → (Float)

**Trigger:** traced (direct)
- server message `ServerDuelCountdown` (0x893) — handler fires it directly

**Registered by:** [MatchMaker](../addons/MatchMaker.md)

<a id="ev-duelcancelwarning"></a>
### DuelCancelWarning

Fires whenever a player re-enters the dueling area while the "Left Area" warning is displayed.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerDuelCancelWarning` (0x0C1) — handler fires it directly

**Registered by:** [MatchMaker](../addons/MatchMaker.md)

<a id="ev-duelleftarea"></a>
### DuelLeftArea

Fires whenever the player leaves the dueling area.

| Parameter | Type | Description |
|---|---|---|
| `fWarningTime` | Float | The amount of time (in seconds) that the player has to re-enter the dueling area before they forfiet. |

*Argument types passed by the client binary:* `f` → (Float)

**Trigger:** traced (direct)
- server message `ServerDuelLeftArea` (0x114) — handler fires it directly

**Registered by:** [MatchMaker](../addons/MatchMaker.md)

<a id="ev-duelstatechanged"></a>
### DuelStateChanged

Fires whenever the player's duel state changes.

| Parameter | Type | Description |
|---|---|---|
| `unitDueling` | Unit | The player's duel opponent. |
| `eDuelState` | GameLib.CodeEnumDuelState | The duel state that the player has entered. |

*Argument types passed by the client binary:* `iU` → (Integer, Unit) — **differs from the documented parameters: parameter `unitDueling` is documented as Unit but the client passes Integer.**

**Trigger:** traced (direct)
- server message `ServerDuelCountdown` (0x893) — handler fires it directly
- server message `ServerDuelStart` (0x895) — handler fires it directly
- server message `ServerDuelResult` (0x894) — handler fires it through 2 helper calls
- server message `ServerDuelChallenge` (0x896) — handler fires it through 2 helper calls

**Registered by:** [MatchMaker](../addons/MatchMaker.md)

<a id="ev-dyelearned"></a>
### DyeLearned

Fires whenever the player learns a new dye color.

| Parameter | Type | Description |
|---|---|---|
| `idDye` | Integer | The id number of the dye. |
| `arDyeInfo` | Integer[] | A list of ids for each dye the player has learned. |

*Argument types passed by the client binary:* `iT` → (Integer, Table) — **differs from the documented parameters: parameter `arDyeInfo` is documented as Integer but the client passes Table.**

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [Costumes](../addons/Costumes.md) (2)
