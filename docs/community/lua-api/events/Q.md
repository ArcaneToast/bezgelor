# Events: Q

[← Events overview](../events.md) · [Index](../index.md) · [Server feature guide](../server-feature-guide.md)

[A](A.md) · [B](B.md) · [C](C.md) · [D](D.md) · [E](E.md) · [F](F.md) · [G](G.md) · [H](H.md) · [I](I.md) · [K](K.md) · [L](L.md) · [M](M.md) · [N](N.md) · [O](O.md) · [P](P.md) · **Q** · [R](R.md) · [S](S.md) · [T](T.md) · [U](U.md) · [V](V.md) · [W](W.md) · [Z](Z.md)

<a id="ev-querybeginclickstick"></a>
### QueryBeginClickStick

*documented under [GridWindow](../libraries/GridWindow.md#ev-querybeginclickstick); flags: Incomplete*

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-querybegindragdrop"></a>
### QueryBeginDragDrop

*documented under [Button](../libraries/Button.md#ev-querybegindragdrop); flags: Incomplete*

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-querycursor"></a>
### QueryCursor

*documented under [Window](../libraries/Window.md#ev-querycursor); flags: Incomplete*

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-querydragdrop"></a>
### QueryDragDrop

*documented under [Window](../libraries/Window.md#ev-querydragdrop); flags: Incomplete*

| Parameter | Type | Description |
|---|---|---|
| `x` | Integer |  |
| `y` | Integer |  |
| `wndSource` | Window |  |
| `strType` | String |  |
| `iData` | Integer |  |
| `eResult` | EDragDropQueryResult |  |

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-questcallouttoggle"></a>
### QuestCalloutToggle

Fires in response to the GameLib.ToggleQuestUnitCallouts() function. This event tells the UI that the gear / path interact icons on objects in the world were toggled on or off.

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).
- also fired synchronously by Lua API call: `GameLib.ToggleQuestUnitCallouts`

**Registered by:** no shipped addon

<a id="ev-questfloater"></a>
### QuestFloater

Fires whenever the quest is advanced, abandoned, failed, or completed. This event is meant to give the UI the information it needs to show floating text related to the quest's state change.

| Parameter | Type | Description |
|---|---|---|
| `unitTarget` | Unit | The unit who the quest belonged to. |
| `strMessage` | String | The message that should be shown in the floating text. |
| `queUpdated` | Quest | The quest that was updated. |

*Argument types passed by the client binary:* `USQ` → (Unit, String, Quest)

**Trigger:** traced (indirect)
- server message `ServerQuestStateChange` (0x35C) — handler fires it through 3 helper calls

**Registered by:** [FloatText](../addons/FloatText.md)

<a id="ev-questgetcurrentquestid"></a>
### QuestGetCurrentQuestId

*flags: Deprecated*

*Developer note (from the docs):* This exists in code, but does not seem to be called anywhere.

**Trigger:** unknown

**Registered by:** no shipped addon

<a id="ev-questhighlightchanged"></a>
### QuestHighlightChanged

*Not in the client's bundled docs.*

*Argument types passed by the client binary:* `Qb` → (Quest, Boolean)

**Trigger:** client-internal
- fired from client code in 2 places that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).
- also fired synchronously by Lua API call: `Quest.ToggleActiveQuest`

**Registered by:** [ZoneMap](../addons/ZoneMap.md)

<a id="ev-questinit"></a>
### QuestInit

Fires when the quest system is initialized.

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** traced (direct)
- server message `ServerQuestInit` (0x35F) — handler fires it directly

**Registered by:** [ContractTracker](../addons/ContractTracker.md), [FloatText](../addons/FloatText.md), [QuestTracker](../addons/QuestTracker.md)

<a id="ev-questlog-togglelongquesttext"></a>
### QuestLog_ToggleLongQuestText

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [QuestTracker](../addons/QuestTracker.md)

<a id="ev-questobjectiveupdated"></a>
### QuestObjectiveUpdated

*flags: NotStandard*

Fires whenever the player makes progress on a quest objective.

| Parameter | Type | Description |
|---|---|---|
| `queUpdated` | Quest | The quest that the objective belongs to. |
| `idObjective` | Integer | The id of the quest objective that was updated. |
| `bIsPathQuest` | Boolean | Whether or not the quest objective belongs to a path quest. |

*Developer note (from the docs):* Are "Path Quests" actually a thing?

*Argument types passed by the client binary:* `Qib` → (Quest, Integer, Boolean)

**Trigger:** traced (indirect)
- server message `ServerQuestSpellShortcut` (0x176) — handler fires it through 2 helper calls
- server message `ServerQuestObjectiveUpdate` (0x361) — handler fires it through 2 helper calls

**Registered by:** [HUDAlerts](../addons/HUDAlerts.md), [Inventory](../addons/Inventory.md), [MiniMap](../addons/MiniMap.md), [QuestLog](../addons/QuestLog.md), [QuestTracker](../addons/QuestTracker.md), [ZoneMap](../addons/ZoneMap.md)

<a id="ev-questperiodicreset"></a>
### QuestPeriodicReset

*flags: Incomplete*

*Argument types passed by the client binary:* `bbbb` → (Boolean, Boolean, Boolean, Boolean)

**Trigger:** traced (direct)
- server message `ServerQuestPeriodicReset` (0x362) — handler fires it directly

**Registered by:** no shipped addon

<a id="ev-questsharefloater"></a>
### QuestShareFloater

*Not in the client's bundled docs.*

**Trigger:** unknown

**Registered by:** [FloatText](../addons/FloatText.md)

<a id="ev-queststatechanged"></a>
### QuestStateChanged

*flags: NotStandard*

Fires whenever the quest's state is updated.

| Parameter | Type | Description |
|---|---|---|
| `queUpdated` | Quest | The quest whose state was changed. |
| `eState` | Integer | The quest's new state. This value lines up with the Quest.QuestState set of int constants. |

*Developer note (from the docs):* Quest.QuestState needs to be made an enum.

*Argument types passed by the client binary:* `Qib` → (Quest, Integer, Boolean) — **differs from the documented parameters: docs list 2 parameters, client passes 3.**

**Trigger:** traced (indirect)
- server message `ServerQuestSpellShortcut` (0x176) — handler fires it through 2 helper calls
- server message `ServerQuestStateChange` (0x35C) — handler fires it through 2 helper calls

**Registered by:** [Datachron](../addons/Datachron.md), [HUDAlerts](../addons/HUDAlerts.md), [Inventory](../addons/Inventory.md), [MiniMap](../addons/MiniMap.md), [QuestLog](../addons/QuestLog.md), [QuestTracker](../addons/QuestTracker.md), [ZoneMap](../addons/ZoneMap.md)

<a id="ev-questtrackedchanged"></a>
### QuestTrackedChanged

*flags: NotStandard*

Fires whenever a quest becomes tracked or untracked.

| Parameter | Type | Description |
|---|---|---|
| `queUpdated` | Quest | The quest that was updated. |
| `bTracked` | Boolean | Whether the quest is now tracked or not. |
| `bIsPathQuest` | Boolean | Whether or not the quest is a path quest. |

*Developer note (from the docs):* Are path quests really a thing?

*Argument types passed by the client binary:* `Qbb` → (Quest, Boolean, Boolean)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).
- also fired synchronously by Lua API calls: `Quest.SetTracked`, `Quest.ToggleTracked`

**Registered by:** [QuestLog](../addons/QuestLog.md), [QuestTracker](../addons/QuestTracker.md)

<a id="ev-queuefinished"></a>
### QueueFinished

*documented under [CharacterScreenLib](../libraries/CharacterScreenLib.md#ev-queuefinished); flags: DevOnly, Incomplete*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** inferred from naming
- probably `ServerQueueFinish` (0x715) (name match only; no handler path found)

**Registered by:** [PreGame/Character](../addons/PreGame-Character.md)

<a id="ev-queuestatus"></a>
### QueueStatus

*documented under [CharacterScreenLib](../libraries/CharacterScreenLib.md#ev-queuestatus); flags: DevOnly, Incomplete*

*Argument types passed by the client binary:* `iib` → (Integer, Integer, Boolean)

**Trigger:** inferred from naming
- probably `ServerMatchingQueueStatus` (0x5E3), `ServerQueueStatus` (0x717) (name match only; no handler path found)

**Registered by:** [PreGame/AccountServices](../addons/PreGame-AccountServices.md), [PreGame/Character](../addons/PreGame-Character.md)
