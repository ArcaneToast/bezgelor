# Who

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Who window with two tabs: /who search results and nearby players (from the units the client knows about).

*Files:* `Who.lua`, `Who.xml`, `toc.xml` · 519 lines of Lua

## Server-driven state it needs

- WhoResponse(arResponse, eWhoResult, strResponse) is expected from ServerWhoResponse (inferred; no event traced). eWhoResult is GameLib.CodeEnumWhoResult; results are kept only when it is OK or Partial.
- Result rows: strName, nLevel, eClassId, ePlayerPathType, strZone, strSubZone

## Notable logic

- The search is triggered by the /who slash command; this addon makes no Lua call to send it. The client presumably sends ClientWhoRequest (inferred from the NF name).
- When a response arrives, the window is invoked automatically and the results tab updates in place: rows are matched by name and stale rows are deleted.
- The nearby tab is built purely from UnitCreated, UnitDestroyed and UnitLevelChanged plus friendship and group events, with debounce timers. It needs no server request.
- Clicking a nearby row targets the unit and shows a hint arrow.

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [ChangeWorld](../events/C.md#ev-changeworld) | traced (direct) | ServerChangeWorld |
| [CharacterCreated](../events/C.md#ev-charactercreated) | traced (direct) | ServerPlayerCreate |
| [FriendshipRemove](../events/F.md#ev-friendshipremove) | traced (direct) | ServerFriendshipRemove |
| [FriendshipUpdate](../events/F.md#ev-friendshipupdate) | traced (direct) | ServerFriendshipLevelUpdate, ServerFriendshipTypeUpdate |
| [Group_FlagsChanged](../events/G.md#ev-group-flagschanged) | traced (direct) | ServerGroupFlagsChanged |
| [Group_Join](../events/G.md#ev-group-join) | traced (direct) | ServerGroupJoin |
| [Group_Left](../events/G.md#ev-group-left) | traced (direct) | ServerGroupLeave, ServerGroupJoin |
| [InterfaceMenuListHasLoaded](../events/I.md#ev-interfacemenulisthasloaded) | addon (Lua generic event) |  |
| [PlayerCreated](../events/P.md#ev-playercreated) | inferred from naming | ServerPlayerCreate |
| [SubZoneChanged](../events/S.md#ev-subzonechanged) | client-internal |  |
| [ToggleWhoWindow](../events/T.md#ev-togglewhowindow) | client-internal |  |
| [UnitCreated](../events/U.md#ev-unitcreated) | client-internal |  |
| [UnitDestroyed](../events/U.md#ev-unitdestroyed) | traced (direct) | ServerLootGrant, ServerChangeWorld, ServerEntityDestroy |
| [UnitLevelChanged](../events/U.md#ev-unitlevelchanged) | client-internal |  |
| [WhoResponse](../events/W.md#ev-whoresponse) | inferred from naming | ServerWhoResponse |
| [WindowManagementReady](../events/W.md#ev-windowmanagementready) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[GenericEvent_NewContextMenuPlayerDetailed](../events/G.md#ev-genericevent-newcontextmenuplayerdetailed), [InterfaceMenuList_NewAddOn](../events/I.md#ev-interfacemenulist-newaddon), [WindowManagementAdd](../events/W.md#ev-windowmanagementadd), [WindowManagementRegister](../events/W.md#ev-windowmanagementregister)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 7 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 17 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 2 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Create](../libraries/ApolloTimer.md#fn-create) | 2 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Start](../libraries/ApolloTimer.md#m-start) | 2 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Stop](../libraries/ApolloTimer.md#m-stop) | 2 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerUnit](../libraries/GameLib.md#fn-getplayerunit) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [SetInteractHintArrowObject](../libraries/GameLib.md#fn-setinteracthintarrowobject) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [SetTargetUnit](../libraries/GameLib.md#fn-settargetunit) | 1 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 4 |  |
| [GridWindow](../libraries/GridWindow.md) | [AddRow](../libraries/GridWindow.md#m-addrow) | 2 |  |
| [GridWindow](../libraries/GridWindow.md) | [DeleteRow](../libraries/GridWindow.md#m-deleterow) | 1 |  |
| [GridWindow](../libraries/GridWindow.md) | [DeleteRowsByData](../libraries/GridWindow.md#m-deleterowsbydata) | 1 |  |
| [GridWindow](../libraries/GridWindow.md) | [GetCellLuaData](../libraries/GridWindow.md#m-getcellluadata) | 2 |  |
| [GridWindow](../libraries/GridWindow.md) | [GetCurrentRow](../libraries/GridWindow.md#m-getcurrentrow) | 1 |  |
| [GridWindow](../libraries/GridWindow.md) | [GetSortColumn](../libraries/GridWindow.md#m-getsortcolumn) | 4 |  |
| [GridWindow](../libraries/GridWindow.md) | [IsSortAscending](../libraries/GridWindow.md#m-issortascending) | 4 |  |
| [GridWindow](../libraries/GridWindow.md) | [SetCellImage](../libraries/GridWindow.md#m-setcellimage) | 4 |  |
| [GridWindow](../libraries/GridWindow.md) | [SetCellLuaData](../libraries/GridWindow.md#m-setcellluadata) | 1 |  |
| [GridWindow](../libraries/GridWindow.md) | [SetCellSortText](../libraries/GridWindow.md#m-setcellsorttext) | 4 |  |
| [GridWindow](../libraries/GridWindow.md) | [SetCellText](../libraries/GridWindow.md#m-setcelltext) | 4 |  |
| [GridWindow](../libraries/GridWindow.md) | [SetSortColumn](../libraries/GridWindow.md#m-setsortcolumn) | 4 |  |
| [Unit](../libraries/Unit.md) | [GetClassId](../libraries/Unit.md#m-getclassid) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetDispositionTo](../libraries/Unit.md#m-getdispositionto) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetLevel](../libraries/Unit.md#m-getlevel) | 2 |  |
| [Unit](../libraries/Unit.md) | [GetPlayerPathType](../libraries/Unit.md#m-getplayerpathtype) | 1 |  |
| [Unit](../libraries/Unit.md) | [IsInYourGroup](../libraries/Unit.md#m-isinyourgroup) | 1 |  |
| [Unit](../libraries/Unit.md) | [IsThePlayer](../libraries/Unit.md#m-istheplayer) | 1 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 2 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 8 |  |
| [Window](../libraries/Window.md) | [GetId](../libraries/Window.md#m-getid) | 5 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 2 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 2 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 3 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 6 |  |
| [Window](../libraries/Window.md) | [SetSizingMinimum](../libraries/Window.md#m-setsizingminimum) | 1 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 2 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 5 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonCheck` (2), `MouseButtonDown` (1), `ButtonSignal` (1), `WindowClosed` (1), `WindowShow` (1)
