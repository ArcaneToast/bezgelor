# PubliceventTracker

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Objective-tracker section that lists active public events (except LiveEvent) with timers and objective progress. Completed events stay listed with a stats callback button.

*Files:* `PublicEventTracker.lua`, `PublicEventTracker.xml`, `toc.xml` · 1089 lines of Lua

## Server-driven state it needs

- PublicEvent.GetActiveEvents with GetName, GetTotalTime, GetElapsedTime, IsActive, HasLiveStats, ShouldUseCustomTracker and GetObjectives
- Objectives: GetStatus (PublicEventObjective.PublicEventStatus_Active), IsHidden, GetObjectiveType (ContestedArea, TimedWin, HardMode, DefendObjectiveUnits), GetCategory (PlayerPath, Optional, Challenge), GetCount/GetRequiredCount, GetContestedAreaRatio/GetContestedAreaOwningTeam, GetTotalTime/GetElapsedTime, IsBusy, GetSpell, ShowPercent, ShowHealthBar
- Events: PublicEventStart, PublicEventEnd(peEvent, eReason, tStats), PublicEventLeave, PublicEventUpdate, PublicEventObjectiveUpdate(peo), PublicEventLiveStatsUpdate, AddSpellShortcut

## Notable logic

- Windows are cached by event name, so two active events with the same name would collide.
- An objective is drawn only while its status is Active and it is not hidden. Every PublicEventObjectiveUpdate re-evaluates this.
- Timers are computed client-side every second as (GetTotalTime - GetElapsedTime) / 1000.
- Ending with CompleteSuccess/CompleteFailure (not SubEvent) leaves a completed entry. For PublicEventType_WorldEvent its button opens the stats summary (GenericEvent_OpenEventStatsZombie). LeftArea and Logout remove the entry.
- Objectives with a spell get a spell button through SetContentId(peoObjective).
- The tracker registers its events only after ObjectiveTrackerLoaded.

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [AddSpellShortcut](../events/A.md#ev-addspellshortcut) | traced (direct) | ServerQuestSpellShortcut |
| [ObjectiveTrackerLoaded](../events/O.md#ev-objectivetrackerloaded) | addon (Lua generic event) |  |
| [PublicEventEnd](../events/P.md#ev-publiceventend) | inferred from naming | ServerPublicEventEnd |
| [PublicEventLeave](../events/P.md#ev-publiceventleave) | inferred from naming | ServerPublicEventLeave |
| [PublicEventLiveStatsUpdate](../events/P.md#ev-publiceventlivestatsupdate) | client-internal |  |
| [PublicEventObjectiveUpdate](../events/P.md#ev-publiceventobjectiveupdate) | inferred from naming | ServerPublicEventObjectiveUpdate |
| [PublicEventStart](../events/P.md#ev-publiceventstart) | inferred from naming | ServerPublicEventStart |
| [PublicEventUpdate](../events/P.md#ev-publiceventupdate) | client-internal |  |
| [ToggleShowPublicEvents](../events/T.md#ev-toggleshowpublicevents) | unknown |  |
| [Tutorial_RequestUIAnchor](../events/T.md#ev-tutorial-requestuianchor) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[GenericEvent_OpenEventStats](../events/G.md#ev-genericevent-openeventstats), [GenericEvent_OpenEventStatsZombie](../events/G.md#ev-genericevent-openeventstatszombie), [ObjectiveTracker_NewAddOn](../events/O.md#ev-objectivetracker-newaddon), [ObjectiveTracker_RequestParent](../events/O.md#ev-objectivetracker-requestparent), [ObjectiveTracker_UpdateAddOn](../events/O.md#ev-objectivetracker-updateaddon), [Tutorial_ShowCallout](../events/T.md#ev-tutorial-showcallout)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [AddAddonErrorText](../libraries/Apollo.md#fn-addaddonerrortext) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [FormatNumber](../libraries/Apollo.md#fn-formatnumber) | 6 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 48 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 12 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 10 |  |
| [Apollo](../libraries/Apollo.md) | [RemoveEventHandler](../libraries/Apollo.md#fn-removeeventhandler) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [StringLength](../libraries/Apollo.md#fn-stringlength) | 1 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 2 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Create](../libraries/ApolloTimer.md#fn-create) | 2 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Start](../libraries/ApolloTimer.md#m-start) | 8 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Stop](../libraries/ApolloTimer.md#m-stop) | 4 |  |
| [Button](../libraries/Button.md) | [ChangeArt](../libraries/Button.md#m-changeart) | 2 |  |
| [Button](../libraries/Button.md) | [IsChecked](../libraries/Button.md#m-ischecked) | 4 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [GetInteractHintArrowObject](../libraries/GameLib.md#fn-getinteracthintarrowobject) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [SetInteractHintArrowObject](../libraries/GameLib.md#fn-setinteracthintarrowobject) | 2 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 6 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 15 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetAML](../libraries/MLWindow.md#m-setaml) | 6 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetHeightToContentHeight](../libraries/MLWindow.md#m-setheighttocontentheight) | 3 |  |
| [PlayerPathLib](../libraries/PlayerPathLib.md) | [GetPlayerPathType](../libraries/PlayerPathLib.md#fn-getplayerpathtype) | 1 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [EnableGlow](../libraries/ProgressBar.md#m-enableglow) | 2 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetFloor](../libraries/ProgressBar.md#m-setfloor) | 1 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetMax](../libraries/ProgressBar.md#m-setmax) | 3 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetProgress](../libraries/ProgressBar.md#m-setprogress) | 3 |  |
| [PublicEvent](../libraries/PublicEvent.md) | [GetActiveEvents](../libraries/PublicEvent.md#fn-getactiveevents) | 2 |  |
| [PublicEvent](../libraries/PublicEvent.md) | [GetLiveStats](../libraries/PublicEvent.md#m-getlivestats) | 1 |  |
| [PublicEvent](../libraries/PublicEvent.md) | [GetMyStats](../libraries/PublicEvent.md#m-getmystats) | 1 |  |
| [PublicEvent](../libraries/PublicEvent.md) | [GetObjectives](../libraries/PublicEvent.md#m-getobjectives) | 3 |  |
| [PublicEvent](../libraries/PublicEvent.md) | [HasLiveStats](../libraries/PublicEvent.md#m-haslivestats) | 2 |  |
| [PublicEventObjective](../libraries/PublicEventObjective.md) | [GetContestedAreaOwningTeam](../libraries/PublicEventObjective.md#m-getcontestedareaowningteam) | 1 |  |
| [PublicEventObjective](../libraries/PublicEventObjective.md) | [GetContestedAreaRatio](../libraries/PublicEventObjective.md#m-getcontestedarearatio) | 1 |  |
| [PublicEventObjective](../libraries/PublicEventObjective.md) | [GetObjectiveId](../libraries/PublicEventObjective.md#m-getobjectiveid) | 11 |  |
| [PublicEventObjective](../libraries/PublicEventObjective.md) | [GetObjectiveType](../libraries/PublicEventObjective.md#m-getobjectivetype) | 5 |  |
| [PublicEventObjective](../libraries/PublicEventObjective.md) | [GetRequiredCount](../libraries/PublicEventObjective.md#m-getrequiredcount) | 2 |  |
| [PublicEventObjective](../libraries/PublicEventObjective.md) | [GetShortDescription](../libraries/PublicEventObjective.md#m-getshortdescription) | 2 |  |
| [PublicEventObjective](../libraries/PublicEventObjective.md) | [GetStatus](../libraries/PublicEventObjective.md#m-getstatus) | 3 |  |
| [PublicEventObjective](../libraries/PublicEventObjective.md) | [IsBusy](../libraries/PublicEventObjective.md#m-isbusy) | 1 |  |
| [PublicEventObjective](../libraries/PublicEventObjective.md) | [IsHidden](../libraries/PublicEventObjective.md#m-ishidden) | 2 |  |
| [PublicEventObjective](../libraries/PublicEventObjective.md) | [ShowHealthBar](../libraries/PublicEventObjective.md#m-showhealthbar) | 3 |  |
| [PublicEventObjective](../libraries/PublicEventObjective.md) | [ShowPercent](../libraries/PublicEventObjective.md#m-showpercent) | 3 |  |
| [Tooltip](../libraries/Tooltip.md) | [GetItemTooltipForm](../libraries/Tooltip.md#fn-getitemtooltipform) | 2 |  |
| [Tooltip](../libraries/Tooltip.md) | [GetSpellTooltipForm](../libraries/Tooltip.md#fn-getspelltooltipform) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 2 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 8 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 50 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 5 |  |
| [Window](../libraries/Window.md) | [GetBGColor](../libraries/Window.md#m-getbgcolor) | 1 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 2 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 10 |  |
| [Window](../libraries/Window.md) | [GetHeight](../libraries/Window.md#m-getheight) | 12 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 13 |  |
| [Window](../libraries/Window.md) | [GetTextColor](../libraries/Window.md#m-gettextcolor) | 1 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 2 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 23 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 5 |  |
| [Window](../libraries/Window.md) | [SetBGColor](../libraries/Window.md#m-setbgcolor) | 1 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 10 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 3 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 6 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 4 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 4 |  |
| [Window](../libraries/Window.md) | [SetTooltipDoc](../libraries/Window.md#m-settooltipdoc) | 3 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 8 |  |
| [Window](../libraries/Window.md) | [is](../libraries/Window.md#fn-is) | 2 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [IsLoaded](../libraries/XmlDoc.md#m-isloaded) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [new](../libraries/XmlDoc.md#fn-new) | 3 |  |

## Window events used in its forms

`ButtonSignal` (8), `ButtonCheck` (4), `ButtonUncheck` (2), `GenerateTooltip` (1), `MouseEnter` (1), `MouseExit` (1), `WindowClosed` (1)
