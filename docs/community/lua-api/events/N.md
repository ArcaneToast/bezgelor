# Events: N

[← Events overview](../events.md) · [Index](../index.md) · [Server feature guide](../server-feature-guide.md)

[A](A.md) · [B](B.md) · [C](C.md) · [D](D.md) · [E](E.md) · [F](F.md) · [G](G.md) · [H](H.md) · [I](I.md) · [K](K.md) · [L](L.md) · [M](M.md) · **N** · [O](O.md) · [P](P.md) · [Q](Q.md) · [R](R.md) · [S](S.md) · [T](T.md) · [U](U.md) · [V](V.md) · [W](W.md) · [Z](Z.md)

<a id="ev-navpointcleared"></a>
### NavPointCleared

*flags: Incomplete*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).
- also fired synchronously by Lua API call: `GameLib.ClearNavPoint`

**Registered by:** [MiniMap](../addons/MiniMap.md), [ObjectiveTracker](../addons/ObjectiveTracker.md), [ZoneMap](../addons/ZoneMap.md)

<a id="ev-navpointset"></a>
### NavPointSet

*flags: Incomplete*

*Argument types passed by the client binary:* `T` → (Table)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).
- also fired synchronously by Lua API call: `GameLib.SetNavPoint`

**Registered by:** [MiniMap](../addons/MiniMap.md), [ObjectiveTracker](../addons/ObjectiveTracker.md), [ZoneMap](../addons/ZoneMap.md)

<a id="ev-networkstatus"></a>
### NetworkStatus

*documented under [PreGameLib](../libraries/PreGameLib.md#ev-networkstatus); flags: Incomplete*

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 8 places that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).
- also fired synchronously by Lua API call: `PreGameLib.OnOtpAuthSubmit`

**Registered by:** [PreGame/Login](../addons/PreGame-Login.md), [PreGame/RealmSelect](../addons/PreGame-RealmSelect.md)

<a id="ev-newcustomersurveyrequest"></a>
### NewCustomerSurveyRequest

Fires whenever the player is asked to fill out a customer survey.

| Parameter | Type | Description |
|---|---|---|
| `nSurveyCount` | Integer | The number of customer surveys the player has queued. |

*Argument types passed by the client binary:* `i` → (Integer)

**Trigger:** traced (direct)
- server message `ServerCustomerSurveyRequest` (0x33E) — handler fires it directly

**Registered by:** [CustomerSurvey](../addons/CustomerSurvey.md), [WelcomeWindow](../addons/WelcomeWindow.md)

<a id="ev-nextframe"></a>
### NextFrame

*flags: NotStandard*

Fires once every frame.

*Developer note (from the docs):* Really? We're firing an event every frame that's just saying the frame updated?

*Argument types passed by the client binary:* `()` (no arguments)

**Trigger:** client-internal
- fired from client code in 1 place that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).

**Registered by:** [ClassResources](../addons/ClassResources.md) (6), [NCCB](../addons/NCCB.md) (6), [MessageManager](../addons/MessageManager.md) (2), [ChatLog](../addons/ChatLog.md), [HoustonSprEd](../addons/HoustonSprEd.md), [Nameplates](../addons/Nameplates.md), [RaidFrameBase](../addons/RaidFrameBase.md), [TargetFrame](../addons/TargetFrame.md)

<a id="ev-nwadv-hideui"></a>
### NWADV_HideUI

*Not in the client's bundled docs.*

**Trigger:** server (ServerQuestLuaEvent by id)
- fired when the server sends `ServerQuestLuaEvent` (0x359) with LuaEvent id **65** (row of `LuaEvent.tbl`, argument types `-`). Scripted content (quests, adventures, battlegrounds) uses this to drive custom HUD events.

**Registered by:** [AdventureNorthernWilds](../addons/AdventureNorthernWilds.md)

<a id="ev-nwadv-huntershrine"></a>
### NWADV_HunterShrine

*Not in the client's bundled docs.*

**Trigger:** server (ServerQuestLuaEvent by id)
- fired when the server sends `ServerQuestLuaEvent` (0x359) with LuaEvent id **72** (row of `LuaEvent.tbl`, argument types `ii`). Scripted content (quests, adventures, battlegrounds) uses this to drive custom HUD events.

**Registered by:** [AdventureNorthernWilds](../addons/AdventureNorthernWilds.md)

<a id="ev-nwadv-killdeathratio"></a>
### NWADV_KillDeathRatio

*Not in the client's bundled docs.*

**Trigger:** server (ServerQuestLuaEvent by id)
- fired when the server sends `ServerQuestLuaEvent` (0x359) with LuaEvent id **87** (row of `LuaEvent.tbl`, argument types `ii`). Scripted content (quests, adventures, battlegrounds) uses this to drive custom HUD events.

**Registered by:** [AdventureNorthernWilds](../addons/AdventureNorthernWilds.md)

<a id="ev-nwadv-magicshrine"></a>
### NWADV_MagicShrine

*Not in the client's bundled docs.*

**Trigger:** server (ServerQuestLuaEvent by id)
- fired when the server sends `ServerQuestLuaEvent` (0x359) with LuaEvent id **71** (row of `LuaEvent.tbl`, argument types `ii`). Scripted content (quests, adventures, battlegrounds) uses this to drive custom HUD events.

**Registered by:** [AdventureNorthernWilds](../addons/AdventureNorthernWilds.md)

<a id="ev-nwadv-meleeshrine"></a>
### NWADV_MeleeShrine

*Not in the client's bundled docs.*

**Trigger:** server (ServerQuestLuaEvent by id)
- fired when the server sends `ServerQuestLuaEvent` (0x359) with LuaEvent id **70** (row of `LuaEvent.tbl`, argument types `ii`). Scripted content (quests, adventures, battlegrounds) uses this to drive custom HUD events.

**Registered by:** [AdventureNorthernWilds](../addons/AdventureNorthernWilds.md)

<a id="ev-nwadv-moodiebases"></a>
### NWADV_MoodieBases

*Not in the client's bundled docs.*

**Trigger:** server (ServerQuestLuaEvent by id)
- fired when the server sends `ServerQuestLuaEvent` (0x359) with LuaEvent id **69** (row of `LuaEvent.tbl`, argument types `i`). Scripted content (quests, adventures, battlegrounds) uses this to drive custom HUD events.

**Registered by:** [AdventureNorthernWilds](../addons/AdventureNorthernWilds.md)

<a id="ev-nwadv-showui"></a>
### NWADV_ShowUI

*Not in the client's bundled docs.*

**Trigger:** server (ServerQuestLuaEvent by id)
- fired when the server sends `ServerQuestLuaEvent` (0x359) with LuaEvent id **64** (row of `LuaEvent.tbl`, argument types `-`). Scripted content (quests, adventures, battlegrounds) uses this to drive custom HUD events.

**Registered by:** [AdventureNorthernWilds](../addons/AdventureNorthernWilds.md)

<a id="ev-nwadv-skeechbases"></a>
### NWADV_SkeechBases

*Not in the client's bundled docs.*

**Trigger:** server (ServerQuestLuaEvent by id)
- fired when the server sends `ServerQuestLuaEvent` (0x359) with LuaEvent id **68** (row of `LuaEvent.tbl`, argument types `i`). Scripted content (quests, adventures, battlegrounds) uses this to drive custom HUD events.

**Registered by:** [AdventureNorthernWilds](../addons/AdventureNorthernWilds.md)

<a id="ev-nwadv-updatelevel"></a>
### NWADV_UpdateLevel

*Not in the client's bundled docs.*

**Trigger:** server (ServerQuestLuaEvent by id)
- fired when the server sends `ServerQuestLuaEvent` (0x359) with LuaEvent id **67** (row of `LuaEvent.tbl`, argument types `i`). Scripted content (quests, adventures, battlegrounds) uses this to drive custom HUD events.

**Registered by:** [AdventureNorthernWilds](../addons/AdventureNorthernWilds.md)

<a id="ev-nwadv-updateprogress"></a>
### NWADV_UpdateProgress

*Not in the client's bundled docs.*

**Trigger:** server (ServerQuestLuaEvent by id)
- fired when the server sends `ServerQuestLuaEvent` (0x359) with LuaEvent id **66** (row of `LuaEvent.tbl`, argument types `i`). Scripted content (quests, adventures, battlegrounds) uses this to drive custom HUD events.

**Registered by:** [AdventureNorthernWilds](../addons/AdventureNorthernWilds.md)
