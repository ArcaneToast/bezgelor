# AdventureMalgrave

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Resource HUD for the Malgrave Trail adventure (fatigue, food, water, fodder, caravan members).

*Files:* `AdventureMalgrave.lua`, `AdventureMalgrave.xml`, `toc.xml` · 203 lines of Lua

## Server-driven state it needs

- AdvMalgraveShowResource, AdvMalgraveResourceSet(nMax, nFatigue), AdvMalgraveUpdateResource(nFatigue, nFood, nWater, nFodder, nMembers), AdvMalgraveHideResource; all are LuaEvent.tbl events

## Notable logic

- The server must send ResourceSet for the bar maximums before sending updates

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [AdvMalgraveHideResource](../events/A.md#ev-advmalgravehideresource) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent |
| [AdvMalgraveResourceSet](../events/A.md#ev-advmalgraveresourceset) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent |
| [AdvMalgraveShowResource](../events/A.md#ev-advmalgraveshowresource) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent |
| [AdvMalgraveUpdateResource](../events/A.md#ev-advmalgraveupdateresource) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent |
| [ChangeWorld](../events/C.md#ev-changeworld) | traced (direct) | ServerChangeWorld |
| [WindowManagementReady](../events/W.md#ev-windowmanagementready) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[WindowManagementAdd](../events/W.md#ev-windowmanagementadd), [WindowManagementRegister](../events/W.md#ev-windowmanagementregister)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 7 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 6 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Create](../libraries/ApolloTimer.md#fn-create) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Start](../libraries/ApolloTimer.md#m-start) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Stop](../libraries/ApolloTimer.md#m-stop) | 2 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [SetCostumeToCreatureId](../libraries/CostumeWindow.md#m-setcostumetocreatureid) | 1 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [SetModelSequence](../libraries/CostumeWindow.md#m-setmodelsequence) | 1 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 2 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 5 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetMax](../libraries/ProgressBar.md#m-setmax) | 1 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetProgress](../libraries/ProgressBar.md#m-setprogress) | 1 |  |
| [PublicEvent](../libraries/PublicEvent.md) | [GetActiveEvents](../libraries/PublicEvent.md#fn-getactiveevents) | 1 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 1 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 30 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 2 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 2 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 3 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 2 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 6 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 3 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |
