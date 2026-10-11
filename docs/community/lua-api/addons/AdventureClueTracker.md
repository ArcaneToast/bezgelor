# AdventureClueTracker

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Small clue list panel for adventures that use a clue mechanic.

*Files:* `AdventureClueTracker.lua`, `AdventureClueTracker.xml`, `toc.xml` · 123 lines of Lua

## Server-driven state it needs

- ShowClueUI, HideClueUI and PopulateClueUI(nWhich, strText); these names are rows in LuaEvent.tbl, fired by ServerQuestLuaEvent (0x0359)

## Notable logic

- Entirely script-driven: nothing appears unless the server's adventure script fires these Lua events

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [HideClueUI](../events/H.md#ev-hideclueui) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent |
| [PopulateClueUI](../events/P.md#ev-populateclueui) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent |
| [ShowClueUI](../events/S.md#ev-showclueui) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent |
| [WindowManagementReady](../events/W.md#ev-windowmanagementready) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[WindowManagementAdd](../events/W.md#ev-windowmanagementadd), [WindowManagementRegister](../events/W.md#ev-windowmanagementregister)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 4 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 4 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 2 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetAML](../libraries/MLWindow.md#m-setaml) | 1 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetHeightToContentHeight](../libraries/MLWindow.md#m-setheighttocontentheight) | 1 |  |
| [PublicEvent](../libraries/PublicEvent.md) | [GetActiveEvents](../libraries/PublicEvent.md#fn-getactiveevents) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 1 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 1 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 5 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 1 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 2 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 1 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 1 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |
