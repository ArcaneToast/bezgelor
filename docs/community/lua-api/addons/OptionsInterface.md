# OptionsInterface

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

The 'Interface' options panel (HUD preferences, callouts, duel and challenge-sharing prefs) and the window-management system that saves HUD window positions.

*Files:* `OptionsInterface.lua`, `OptionsInterface.xml`, `toc.xml` · 816 lines of Lua

## Server-driven state it needs

- CharacterFlagsUpdated; GameLib.SetIgnoreDuelRequests and SetSharedChallengePreference send preferences to the server

## Notable logic

- Other addons call WindowManagementRegister and WindowManagementAdd({wnd, strName, nSaveVersion}); this addon stores and restores the positions and fires WindowManagementReady
- Fires OptionsUpdated_HUDPreferences, OptionsUpdated_QuestTracker and similar events that many HUD addons listen to

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [ApplicationWindowSizeChanged](../events/A.md#ev-applicationwindowsizechanged) | unknown |  |
| [ChallengeLog_UpdateShareChallengePreference](../events/C.md#ev-challengelog-updatesharechallengepreference) | addon (Lua generic event) |  |
| [CharacterFlagsUpdated](../events/C.md#ev-characterflagsupdated) | traced (direct) | ServerCharacterFlagsUpdated |
| [Dialog_ShowPvpFlagWarningChanged](../events/D.md#ev-dialog-showpvpflagwarningchanged) | addon (Lua generic event) |  |
| [OptionsUpdated_HUDPreferences](../events/O.md#ev-optionsupdated-hudpreferences) | addon (Lua generic event) |  |
| [OptionsUpdated_HUDTriggerTutorial](../events/O.md#ev-optionsupdated-hudtriggertutorial) | addon (Lua generic event) |  |
| [ResolutionChanged](../events/R.md#ev-resolutionchanged) | client-internal |  |
| [TopLevelWindowMove](../events/T.md#ev-toplevelwindowmove) | unknown |  |
| [WindowManagementAdd](../events/W.md#ev-windowmanagementadd) | addon (Lua generic event) |  |
| [WindowManagementRegister](../events/W.md#ev-windowmanagementregister) | addon (Lua generic event) |  |
| [WindowManagementRemove](../events/W.md#ev-windowmanagementremove) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[GenericEvent_SystemChannelMessage](../events/G.md#ev-genericevent-systemchannelmessage), [GenericEvent_ToggleNameplate_bDrawToT](../events/G.md#ev-genericevent-togglenameplate-bdrawtot), [OptionsInterface_ShowPvpFlagWarningChanged](../events/O.md#ev-optionsinterface-showpvpflagwarningchanged), [OptionsUpdated_Floaters](../events/O.md#ev-optionsupdated-floaters), [OptionsUpdated_HUDInteract](../events/O.md#ev-optionsupdated-hudinteract), [OptionsUpdated_HUDPreferences](../events/O.md#ev-optionsupdated-hudpreferences), [OptionsUpdated_QuestTracker](../events/O.md#ev-optionsupdated-questtracker), [OptionsUpdated_UnitFramesUpdated](../events/O.md#ev-optionsupdated-unitframesupdated), [Options_UpdateActionBarTooltipLocation](../events/O.md#ev-options-updateactionbartooltiplocation), [RequestShowPvpFlagWarningState](../events/R.md#ev-requestshowpvpflagwarningstate), [WindowManagementReady](../events/W.md#ev-windowmanagementready), [WindowManagementUpdate](../events/W.md#ev-windowmanagementupdate)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [CreateTimer](../libraries/Apollo.md#fn-createtimer) | 3 |  |
| [Apollo](../libraries/Apollo.md) | [GetConsoleVariable](../libraries/Apollo.md#fn-getconsolevariable) | 5 |  |
| [Apollo](../libraries/Apollo.md) | [GetDisplaySize](../libraries/Apollo.md#fn-getdisplaysize) | 3 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 29 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 11 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterTimerHandler](../libraries/Apollo.md#fn-registertimerhandler) | 3 |  |
| [Apollo](../libraries/Apollo.md) | [SetConsoleVariable](../libraries/Apollo.md#fn-setconsolevariable) | 5 |  |
| [Apollo](../libraries/Apollo.md) | [StartTimer](../libraries/Apollo.md#fn-starttimer) | 5 |  |
| [Apollo](../libraries/Apollo.md) | [StopTimer](../libraries/Apollo.md#fn-stoptimer) | 8 |  |
| [Apollo](../libraries/Apollo.md) | [StringLength](../libraries/Apollo.md#fn-stringlength) | 3 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 4 |  |
| [Button](../libraries/Button.md) | [AttachWindow](../libraries/Button.md#m-attachwindow) | 1 |  |
| [Button](../libraries/Button.md) | [IsChecked](../libraries/Button.md#m-ischecked) | 13 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 16 |  |
| [GameLib](../libraries/GameLib.md) | [AreQuestUnitCalloutsVisible](../libraries/GameLib.md#fn-arequestunitcalloutsvisible) | 3 |  |
| [GameLib](../libraries/GameLib.md) | [AreSettlerStructureCalloutsVisible](../libraries/GameLib.md#fn-aresettlerstructurecalloutsvisible) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [IsIgnoringDuelRequests](../libraries/GameLib.md#fn-isignoringduelrequests) | 3 |  |
| [GameLib](../libraries/GameLib.md) | [SetIgnoreDuelRequests](../libraries/GameLib.md#fn-setignoreduelrequests) | 3 | ClientSetIgnoreDuelRequests |
| [GameLib](../libraries/GameLib.md) | [SetSharedChallengePreference](../libraries/GameLib.md#fn-setsharedchallengepreference) | 3 | ClientOptions |
| [GameLib](../libraries/GameLib.md) | [ToggleQuestUnitCallouts](../libraries/GameLib.md#fn-togglequestunitcallouts) | 3 |  |
| [GameLib](../libraries/GameLib.md) | [ToggleSettlerStructureCallouts](../libraries/GameLib.md#fn-togglesettlerstructurecallouts) | 2 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 21 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 14 |  |
| [PlayerPathLib](../libraries/PlayerPathLib.md) | [GetPlayerPathType](../libraries/PlayerPathLib.md#fn-getplayerpathtype) | 2 |  |
| [TabWindow](../libraries/TabWindow.md) | [IsLocked](../libraries/TabWindow.md#m-islocked) | 1 |  |
| [TabWindow](../libraries/TabWindow.md) | [Lock](../libraries/TabWindow.md#m-lock) | 2 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 1 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 1 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 1 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 1 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 9 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 85 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 1 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 1 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 4 |  |
| [Window](../libraries/Window.md) | [GetHeight](../libraries/Window.md#m-getheight) | 1 |  |
| [Window](../libraries/Window.md) | [GetId](../libraries/Window.md#m-getid) | 3 |  |
| [Window](../libraries/Window.md) | [GetLocation](../libraries/Window.md#m-getlocation) | 2 |  |
| [Window](../libraries/Window.md) | [GetOriginalLocation](../libraries/Window.md#m-getoriginallocation) | 1 |  |
| [Window](../libraries/Window.md) | [GetParent](../libraries/Window.md#m-getparent) | 6 |  |
| [Window](../libraries/Window.md) | [GetPos](../libraries/Window.md#m-getpos) | 2 |  |
| [Window](../libraries/Window.md) | [GetRadioSel](../libraries/Window.md#m-getradiosel) | 4 |  |
| [Window](../libraries/Window.md) | [GetRect](../libraries/Window.md#m-getrect) | 1 |  |
| [Window](../libraries/Window.md) | [GetSizingMaximum](../libraries/Window.md#m-getsizingmaximum) | 1 |  |
| [Window](../libraries/Window.md) | [GetText](../libraries/Window.md#m-gettext) | 6 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 1 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 2 |  |
| [Window](../libraries/Window.md) | [IsStyleOn](../libraries/Window.md#m-isstyleon) | 2 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 8 |  |
| [Window](../libraries/Window.md) | [MoveToLocation](../libraries/Window.md#m-movetolocation) | 4 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 1 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 6 |  |
| [Window](../libraries/Window.md) | [SetRadioSel](../libraries/Window.md#m-setradiosel) | 4 |  |
| [Window](../libraries/Window.md) | [SetSizingMaximum](../libraries/Window.md#m-setsizingmaximum) | 1 |  |
| [Window](../libraries/Window.md) | [SetStyle](../libraries/Window.md#m-setstyle) | 8 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 11 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 2 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 2 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 13 |  |
| [WindowLocation](../libraries/WindowLocation.md) | [new](../libraries/WindowLocation.md#fn-new) | 3 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonCheck` (79), `ButtonUncheck` (31), `SliderBarChanged` (3), `ButtonSignal` (3), `EditBoxChanged` (2), `WindowClosed` (1)
