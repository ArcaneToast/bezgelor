# AdventureNorthernWilds

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

HUD for the Northern Wilds adventure: level, progress, Skeech/Moodie base counts, three shrine states and the kill/death ratio.

*Files:* `AdventureNorthernWilds.lua`, `AdventureNorthernWilds.xml`, `toc.xml` · 327 lines of Lua

## Server-driven state it needs

- NWADV_ShowUI/HideUI/UpdateLevel/UpdateProgress/SkeechBases/MoodieBases/MeleeShrine/MagicShrine/HunterShrine/KillDeathRatio; all are LuaEvent.tbl events
- OnInstanceResetResult; MatchingGameLib.IsInGameInstance and GroupLib.IsMemberInGroupInstance gate visibility

## Notable logic

- Each shrine event carries (nPlayerUp, nEnemyUp) to show which side holds the shrine

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [ChangeWorld](../events/C.md#ev-changeworld) | traced (direct) | ServerChangeWorld |
| [NWADV_HideUI](../events/N.md#ev-nwadv-hideui) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent |
| [NWADV_HunterShrine](../events/N.md#ev-nwadv-huntershrine) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent |
| [NWADV_KillDeathRatio](../events/N.md#ev-nwadv-killdeathratio) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent |
| [NWADV_MagicShrine](../events/N.md#ev-nwadv-magicshrine) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent |
| [NWADV_MeleeShrine](../events/N.md#ev-nwadv-meleeshrine) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent |
| [NWADV_MoodieBases](../events/N.md#ev-nwadv-moodiebases) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent |
| [NWADV_ShowUI](../events/N.md#ev-nwadv-showui) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent |
| [NWADV_SkeechBases](../events/N.md#ev-nwadv-skeechbases) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent |
| [NWADV_UpdateLevel](../events/N.md#ev-nwadv-updatelevel) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent |
| [NWADV_UpdateProgress](../events/N.md#ev-nwadv-updateprogress) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent |
| [OnInstanceResetResult](../events/O.md#ev-oninstanceresetresult) | traced (direct) | ServerInstanceResetFailed, ServerInstanceResetResult |
| [WindowManagementReady](../events/W.md#ev-windowmanagementready) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[WindowManagementAdd](../events/W.md#ev-windowmanagementadd), [WindowManagementRegister](../events/W.md#ev-windowmanagementregister)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 8 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 13 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [SetCostumeToCreatureId](../libraries/CostumeWindow.md#m-setcostumetocreatureid) | 2 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [SetModelSequence](../libraries/CostumeWindow.md#m-setmodelsequence) | 2 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 2 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 3 |  |
| [GroupLib](../libraries/GroupLib.md) | [IsMemberInGroupInstance](../libraries/GroupLib.md#fn-ismemberingroupinstance) | 1 |  |
| [MatchingGameLib](../libraries/MatchingGameLib.md) | [IsInGameInstance](../libraries/MatchingGameLib.md#fn-isingameinstance) | 1 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetMax](../libraries/ProgressBar.md#m-setmax) | 1 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetProgress](../libraries/ProgressBar.md#m-setprogress) | 1 |  |
| [PublicEvent](../libraries/PublicEvent.md) | [GetActiveEvents](../libraries/PublicEvent.md#fn-getactiveevents) | 1 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 1 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 49 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 1 |  |
| [Window](../libraries/Window.md) | [GetLocation](../libraries/Window.md#m-getlocation) | 1 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 10 |  |
| [Window](../libraries/Window.md) | [MoveToLocation](../libraries/Window.md#m-movetolocation) | 1 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 2 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 7 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 37 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |
