# ObjectiveTracker

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Container for the right-side tracker; other trackers (quests, paths, events, contracts) register into it.

*Files:* `ObjectiveTracker.lua`, `ObjectiveTracker.xml`, `navpoints.lua`, `navpoints.xml`, `toc.xml` · 597 lines of Lua

## Server-driven state it needs

- NavPointSet/NavPointCleared to show the current nav point

## Notable logic

- Hosts register through ObjectiveTracker_NewAddOn, ObjectiveTracker_UpdateAddOn and ObjectiveTracker_RemoveAddOn with a settings table; it fires ObjectiveTrackerLoaded(wndForm) for children
- The navpoints script handles GameLib.SetNavPoint, ShowNavPointHintArrow and ClearNavPoint

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [NavPointCleared](../events/N.md#ev-navpointcleared) | client-internal |  |
| [NavPointSet](../events/N.md#ev-navpointset) | client-internal |  |
| [ObjectiveTrackerLoaded](../events/O.md#ev-objectivetrackerloaded) | addon (Lua generic event) |  |
| [ObjectiveTracker_ExternalRequestRedraw](../events/O.md#ev-objectivetracker-externalrequestredraw) | unknown |  |
| [ObjectiveTracker_NewAddOn](../events/O.md#ev-objectivetracker-newaddon) | addon (Lua generic event) |  |
| [ObjectiveTracker_RemoveAddOn](../events/O.md#ev-objectivetracker-removeaddon) | addon (Lua generic event) |  |
| [ObjectiveTracker_RequestParent](../events/O.md#ev-objectivetracker-requestparent) | addon (Lua generic event) |  |
| [ObjectiveTracker_UpdateAddOn](../events/O.md#ev-objectivetracker-updateaddon) | addon (Lua generic event) |  |
| [OptionsUpdated_QuestTracker](../events/O.md#ev-optionsupdated-questtracker) | addon (Lua generic event) |  |
| [Tutorial_RequestUIAnchor](../events/T.md#ev-tutorial-requestuianchor) | addon (Lua generic event) |  |
| [WindowManagementReady](../events/W.md#ev-windowmanagementready) | addon (Lua generic event) |  |
| [WindowManagementUpdate](../events/W.md#ev-windowmanagementupdate) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[ObjectiveTrackerLoaded](../events/O.md#ev-objectivetrackerloaded), [ObjectiveTrackerUpdated](../events/O.md#ev-objectivetrackerupdated), [ObjectiveTracker_ButtonAdded](../events/O.md#ev-objectivetracker-buttonadded), [ObjectiveTracker_NewAddOn](../events/O.md#ev-objectivetracker-newaddon), [ObjectiveTracker_RequestParent](../events/O.md#ev-objectivetracker-requestparent), [ObjectiveTracker_UpdateAddOn](../events/O.md#ev-objectivetracker-updateaddon), [OptionsUpdated_QuestTracker](../events/O.md#ev-optionsupdated-questtracker), [Tutorial_ShowCallout](../events/T.md#ev-tutorial-showcallout), [WindowManagementAdd](../events/W.md#ev-windowmanagementadd), [WindowManagementRegister](../events/W.md#ev-windowmanagementregister)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [GetMouse](../libraries/Apollo.md#fn-getmouse) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 9 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 6 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 12 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Create](../libraries/ApolloTimer.md#fn-create) | 2 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Start](../libraries/ApolloTimer.md#m-start) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Stop](../libraries/ApolloTimer.md#m-stop) | 2 |  |
| [Button](../libraries/Button.md) | [AttachWindow](../libraries/Button.md#m-attachwindow) | 1 |  |
| [Button](../libraries/Button.md) | [IsChecked](../libraries/Button.md#m-ischecked) | 6 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 6 |  |
| [GameLib](../libraries/GameLib.md) | [ClearNavPoint](../libraries/GameLib.md#fn-clearnavpoint) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetNavPoint](../libraries/GameLib.md#fn-getnavpoint) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [IsNavPointSet](../libraries/GameLib.md#fn-isnavpointset) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [SetInteractHintArrowObject](../libraries/GameLib.md#fn-setinteracthintarrowobject) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [ShowNavPointHintArrow](../libraries/GameLib.md#fn-shownavpointhintarrow) | 1 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 14 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 5 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenHorz](../libraries/Window.md#m-arrangechildrenhorz) | 2 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 1 |  |
| [Window](../libraries/Window.md) | [ContainsMouse](../libraries/Window.md#m-containsmouse) | 1 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 3 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 47 |  |
| [Window](../libraries/Window.md) | [FindChildByUserData](../libraries/Window.md#m-findchildbyuserdata) | 3 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 4 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 3 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 9 |  |
| [Window](../libraries/Window.md) | [GetHeight](../libraries/Window.md#m-getheight) | 9 |  |
| [Window](../libraries/Window.md) | [GetOriginalLocation](../libraries/Window.md#m-getoriginallocation) | 1 |  |
| [Window](../libraries/Window.md) | [GetParent](../libraries/Window.md#m-getparent) | 3 |  |
| [Window](../libraries/Window.md) | [GetRect](../libraries/Window.md#m-getrect) | 4 |  |
| [Window](../libraries/Window.md) | [GetWidth](../libraries/Window.md#m-getwidth) | 4 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 2 |  |
| [Window](../libraries/Window.md) | [IsStyleOn](../libraries/Window.md#m-isstyleon) | 2 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 8 |  |
| [Window](../libraries/Window.md) | [Move](../libraries/Window.md#m-move) | 1 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 3 |  |
| [Window](../libraries/Window.md) | [SetBGOpacity](../libraries/Window.md#m-setbgopacity) | 8 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 4 |  |
| [Window](../libraries/Window.md) | [SetOpacity](../libraries/Window.md#m-setopacity) | 2 |  |
| [Window](../libraries/Window.md) | [SetSizingMinimum](../libraries/Window.md#m-setsizingminimum) | 1 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 2 |  |
| [Window](../libraries/Window.md) | [SetStyle](../libraries/Window.md#m-setstyle) | 2 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 7 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 1 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 14 |  |
| [WindowLocation](../libraries/WindowLocation.md) | [GetOffsets](../libraries/WindowLocation.md#m-getoffsets) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 2 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [IsLoaded](../libraries/XmlDoc.md#m-isloaded) | 2 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 2 |  |

## Window events used in its forms

`ButtonCheck` (12), `ButtonSignal` (8), `ButtonUncheck` (7), `MouseEnter` (4), `MouseExit` (4), `WindowClosed` (4), `SliderBarChanged` (4), `MouseButtonUp` (1)
