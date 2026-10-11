# AdventureLevianBay

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Race/progress HUD for the Levian Bay adventure: team positions along legs, set-piece progress and team death.

*Files:* `AdventureLevianBay.lua`, `AdventureLevianBay.xml`, `toc.xml` · 215 lines of Lua

## Server-driven state it needs

- AdvLevianBayUpdatePosition(nTeam, nLeg, nPosition, bIsDead), AdvLevianBayUpdateProgress(nSetPiece), AdvLevianBayTeamDead(nTeam), AdvLevianBayHideUI; all are LuaEvent.tbl events sent with ServerQuestLuaEvent

## Notable logic

- Hidden on ChangeWorld; there is no explicit Show event, so the first update makes it visible

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [AdvLevianBayHideUI](../events/A.md#ev-advlevianbayhideui) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent |
| [AdvLevianBayTeamDead](../events/A.md#ev-advlevianbayteamdead) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent |
| [AdvLevianBayUpdatePosition](../events/A.md#ev-advlevianbayupdateposition) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent |
| [AdvLevianBayUpdateProgress](../events/A.md#ev-advlevianbayupdateprogress) | server (ServerQuestLuaEvent by id) | ServerQuestLuaEvent |
| [ChangeWorld](../events/C.md#ev-changeworld) | traced (direct) | ServerChangeWorld |

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 5 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 51 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 3 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 4 |  |
| [Window](../libraries/Window.md) | [GetWidth](../libraries/Window.md#m-getwidth) | 1 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 3 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 1 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 2 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 4 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 14 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 10 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |
