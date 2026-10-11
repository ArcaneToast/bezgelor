# QuestTracker

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Quest section of the objective tracker: tracked episodes and quests with objectives, timers, call-backs and distance sorting.

*Files:* `QuestTracker.lua`, `QuestTracker.xml`, `toc.xml` · 1825 lines of Lua

## Server-driven state it needs

- QuestStateChanged(quest, eState), QuestObjectiveUpdated(quest, nIndex), QuestTrackedChanged(quest, bTracked), QuestInit, EpisodeStateChanged
- QuestLib.GetTrackedEpisodes(bByDistance) and episode:GetTrackedQuests

## Notable logic

- Waits for QuestLib.IsInitialized before drawing
- Can call a quest-giver contact (CommunicatorLib.CallContact) and set the interact hint arrow on a quest objective

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [ChangeWorld](../events/C.md#ev-changeworld) | traced (direct) | ServerChangeWorld |
| [Communicator_ShowQuestMsg](../events/C.md#ev-communicator-showquestmsg) | client-internal |  |
| [EpisodeStateChanged](../events/E.md#ev-episodestatechanged) | client-internal |  |
| [GenericEvent_QuestLog_TrackBtnClicked](../events/G.md#ev-genericevent-questlog-trackbtnclicked) | addon (Lua generic event) |  |
| [Group_FlagsChanged](../events/G.md#ev-group-flagschanged) | traced (direct) | ServerGroupFlagsChanged |
| [Group_Join](../events/G.md#ev-group-join) | traced (direct) | ServerGroupJoin |
| [Group_Left](../events/G.md#ev-group-left) | traced (direct) | ServerGroupLeave, ServerGroupJoin |
| [KeyBindingKeyChanged](../events/K.md#ev-keybindingkeychanged) | client-internal |  |
| [ObjectiveTrackerLoaded](../events/O.md#ev-objectivetrackerloaded) | addon (Lua generic event) |  |
| [OptionsUpdated_QuestTracker](../events/O.md#ev-optionsupdated-questtracker) | addon (Lua generic event) |  |
| [PlayerLevelChange](../events/P.md#ev-playerlevelchange) | traced (direct) | ServerEntityStatUpdateFloat, ServerEntityStatUpdateInteger |
| [PlayerResurrected](../events/P.md#ev-playerresurrected) | addon (Lua generic event) |  |
| [QuestInit](../events/Q.md#ev-questinit) | traced (direct) | ServerQuestInit |
| [QuestLog_ToggleLongQuestText](../events/Q.md#ev-questlog-togglelongquesttext) | unknown |  |
| [QuestObjectiveUpdated](../events/Q.md#ev-questobjectiveupdated) | traced (indirect) | ServerQuestSpellShortcut, ServerQuestObjectiveUpdate |
| [QuestStateChanged](../events/Q.md#ev-queststatechanged) | traced (indirect) | ServerQuestSpellShortcut, ServerQuestStateChange |
| [QuestTrackedChanged](../events/Q.md#ev-questtrackedchanged) | client-internal |  |
| [ShowResurrectDialog](../events/S.md#ev-showresurrectdialog) | traced (indirect) | ServerResurrectionShow |
| [SubZoneChanged](../events/S.md#ev-subzonechanged) | client-internal |  |
| [ToggleQuestOptions](../events/T.md#ev-togglequestoptions) | unknown |  |
| [ToggleShowQuests](../events/T.md#ev-toggleshowquests) | unknown |  |
| [Tutorial_RequestUIAnchor](../events/T.md#ev-tutorial-requestuianchor) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[GenericEvent_QuestLink](../events/G.md#ev-genericevent-questlink), [GenericEvent_ShowQuestLog](../events/G.md#ev-genericevent-showquestlog), [ObjectiveTracker_NewAddOn](../events/O.md#ev-objectivetracker-newaddon), [ObjectiveTracker_RequestParent](../events/O.md#ev-objectivetracker-requestparent), [ObjectiveTracker_UpdateAddOn](../events/O.md#ev-objectivetracker-updateaddon), [ShowQuestLog](../events/S.md#ev-showquestlog), [Tutorial_ShowCallout](../events/T.md#ev-tutorial-showcallout), [ZoneMap_OpenMapToQuest](../events/Z.md#ev-zonemap-openmaptoquest)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [AddAddonErrorText](../libraries/Apollo.md#fn-addaddonerrortext) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [FormatNumber](../libraries/Apollo.md#fn-formatnumber) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [GetConsoleVariable](../libraries/Apollo.md#fn-getconsolevariable) | 3 |  |
| [Apollo](../libraries/Apollo.md) | [GetMouse](../libraries/Apollo.md#fn-getmouse) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 36 |  |
| [Apollo](../libraries/Apollo.md) | [IsShiftKeyDown](../libraries/Apollo.md#fn-isshiftkeydown) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 19 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 22 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterTimerHandler](../libraries/Apollo.md#fn-registertimerhandler) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RemoveEventHandler](../libraries/Apollo.md#fn-removeeventhandler) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [SetConsoleVariable](../libraries/Apollo.md#fn-setconsolevariable) | 3 |  |
| [Apollo](../libraries/Apollo.md) | [StringLength](../libraries/Apollo.md#fn-stringlength) | 3 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 3 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Create](../libraries/ApolloTimer.md#fn-create) | 3 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Start](../libraries/ApolloTimer.md#m-start) | 23 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Stop](../libraries/ApolloTimer.md#m-stop) | 9 |  |
| [Button](../libraries/Button.md) | [ChangeArt](../libraries/Button.md#m-changeart) | 1 |  |
| [Button](../libraries/Button.md) | [IsChecked](../libraries/Button.md#m-ischecked) | 9 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 8 |  |
| [CColor](../libraries/CColor.md) | [new](../libraries/CColor.md#fn-new) | 3 |  |
| [CommunicatorLib](../libraries/CommunicatorLib.md) | [CallContact](../libraries/CommunicatorLib.md#fn-callcontact) | 1 |  |
| [Episode](../libraries/Episode.md) | [GetTrackedQuests](../libraries/Episode.md#m-gettrackedquests) | 4 |  |
| [Episode](../libraries/Episode.md) | [IsRegionalStory](../libraries/Episode.md#m-isregionalstory) | 3 |  |
| [Episode](../libraries/Episode.md) | [IsWorldStory](../libraries/Episode.md#m-isworldstory) | 3 |  |
| [Episode](../libraries/Episode.md) | [IsZoneStory](../libraries/Episode.md#m-iszonestory) | 3 |  |
| [GameLib](../libraries/GameLib.md) | [GetCurrentZoneMap](../libraries/GameLib.md#fn-getcurrentzonemap) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetInteractHintArrowObject](../libraries/GameLib.md#fn-getinteracthintarrowobject) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [GetKeyBinding](../libraries/GameLib.md#fn-getkeybinding) | 4 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerUnit](../libraries/GameLib.md#fn-getplayerunit) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [IsTutorialZone](../libraries/GameLib.md#fn-istutorialzone) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [SetInteractHintArrowObject](../libraries/GameLib.md#fn-setinteracthintarrowobject) | 4 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 9 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 12 |  |
| [GroupLib](../libraries/GroupLib.md) | [InRaid](../libraries/GroupLib.md#fn-inraid) | 1 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetAML](../libraries/MLWindow.md#m-setaml) | 6 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetHeightToContentHeight](../libraries/MLWindow.md#m-setheighttocontentheight) | 4 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [EnableGlow](../libraries/ProgressBar.md#m-enableglow) | 1 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetMax](../libraries/ProgressBar.md#m-setmax) | 1 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetProgress](../libraries/ProgressBar.md#m-setprogress) | 1 |  |
| [Quest](../libraries/Quest.md) | [Abandon](../libraries/Quest.md#m-abandon) | 2 | ClientQuestAbandon |
| [Quest](../libraries/Quest.md) | [CanAbandon](../libraries/Quest.md#m-canabandon) | 2 |  |
| [Quest](../libraries/Quest.md) | [CanShare](../libraries/Quest.md#m-canshare) | 1 |  |
| [Quest](../libraries/Quest.md) | [DisplayObjectiveProgressBar](../libraries/Quest.md#m-displayobjectiveprogressbar) | 2 |  |
| [Quest](../libraries/Quest.md) | [GetColoredDifficulty](../libraries/Quest.md#m-getcoloreddifficulty) | 1 |  |
| [Quest](../libraries/Quest.md) | [GetCompletionObjectiveShortText](../libraries/Quest.md#m-getcompletionobjectiveshorttext) | 1 |  |
| [Quest](../libraries/Quest.md) | [GetCompletionObjectiveText](../libraries/Quest.md#m-getcompletionobjectivetext) | 1 |  |
| [Quest](../libraries/Quest.md) | [GetContactInfo](../libraries/Quest.md#m-getcontactinfo) | 1 |  |
| [Quest](../libraries/Quest.md) | [GetObjectiveShortDescription](../libraries/Quest.md#m-getobjectiveshortdescription) | 1 |  |
| [Quest](../libraries/Quest.md) | [GetObjectiveTimeRemaining](../libraries/Quest.md#m-getobjectivetimeremaining) | 1 |  |
| [Quest](../libraries/Quest.md) | [GetQuestTimeRemaining](../libraries/Quest.md#m-getquesttimeremaining) | 1 |  |
| [Quest](../libraries/Quest.md) | [GetVisibleObjectiveData](../libraries/Quest.md#m-getvisibleobjectivedata) | 3 |  |
| [Quest](../libraries/Quest.md) | [IsBreadcrumb](../libraries/Quest.md#m-isbreadcrumb) | 1 |  |
| [Quest](../libraries/Quest.md) | [IsCommunicatorReceived](../libraries/Quest.md#m-iscommunicatorreceived) | 1 |  |
| [Quest](../libraries/Quest.md) | [IsCommunicatorReceivedFromRec](../libraries/Quest.md#m-iscommunicatorreceivedfromrec) | 1 |  |
| [Quest](../libraries/Quest.md) | [IsImbuementQuest](../libraries/Quest.md#m-isimbuementquest) | 4 |  |
| [Quest](../libraries/Quest.md) | [IsObjectiveTimed](../libraries/Quest.md#m-isobjectivetimed) | 2 |  |
| [Quest](../libraries/Quest.md) | [IsQuestTimed](../libraries/Quest.md#m-isquesttimed) | 1 |  |
| [Quest](../libraries/Quest.md) | [IsTracked](../libraries/Quest.md#m-istracked) | 2 |  |
| [Quest](../libraries/Quest.md) | [SetActiveQuest](../libraries/Quest.md#m-setactivequest) | 6 |  |
| [Quest](../libraries/Quest.md) | [Share](../libraries/Quest.md#m-share) | 1 | ClientQuestShare |
| [Quest](../libraries/Quest.md) | [ToggleActiveQuest](../libraries/Quest.md#m-toggleactivequest) | 3 |  |
| [Quest](../libraries/Quest.md) | [ToggleTracked](../libraries/Quest.md#m-toggletracked) | 1 | ClientQuestSetTracked |
| [Quest](../libraries/Quest.md) | [is](../libraries/Quest.md#fn-is) | 2 |  |
| [QuestLib](../libraries/QuestLib.md) | [GetEpisode](../libraries/QuestLib.md#fn-getepisode) | 1 |  |
| [QuestLib](../libraries/QuestLib.md) | [GetTrackedEpisodes](../libraries/QuestLib.md#fn-gettrackedepisodes) | 2 |  |
| [QuestLib](../libraries/QuestLib.md) | [IsInitialized](../libraries/QuestLib.md#fn-isinitialized) | 1 |  |
| [Tooltip](../libraries/Tooltip.md) | [GetItemTooltipForm](../libraries/Tooltip.md#fn-getitemtooltipform) | 2 |  |
| [Tooltip](../libraries/Tooltip.md) | [GetSpellTooltipForm](../libraries/Tooltip.md#fn-getspelltooltipform) | 1 |  |
| [Unit](../libraries/Unit.md) | [IsDead](../libraries/Unit.md#m-isdead) | 2 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 5 |  |
| [Window](../libraries/Window.md) | [ContainsMouse](../libraries/Window.md#m-containsmouse) | 1 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 21 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 7 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 106 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 9 |  |
| [Window](../libraries/Window.md) | [GetBGColor](../libraries/Window.md#m-getbgcolor) | 1 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 4 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 30 |  |
| [Window](../libraries/Window.md) | [GetHeight](../libraries/Window.md#m-getheight) | 13 |  |
| [Window](../libraries/Window.md) | [GetId](../libraries/Window.md#m-getid) | 41 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 2 |  |
| [Window](../libraries/Window.md) | [GetOriginalLocation](../libraries/Window.md#m-getoriginallocation) | 3 |  |
| [Window](../libraries/Window.md) | [GetText](../libraries/Window.md#m-gettext) | 1 |  |
| [Window](../libraries/Window.md) | [GetTextColor](../libraries/Window.md#m-gettextcolor) | 2 |  |
| [Window](../libraries/Window.md) | [GetWidth](../libraries/Window.md#m-getwidth) | 2 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 1 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 40 |  |
| [Window](../libraries/Window.md) | [Move](../libraries/Window.md#m-move) | 2 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 12 |  |
| [Window](../libraries/Window.md) | [SetBGColor](../libraries/Window.md#m-setbgcolor) | 3 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 24 |  |
| [Window](../libraries/Window.md) | [SetName](../libraries/Window.md#m-setname) | 1 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 5 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 11 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 5 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 1 |  |
| [Window](../libraries/Window.md) | [SetTooltipDoc](../libraries/Window.md#m-settooltipdoc) | 3 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 30 |  |
| [WindowLocation](../libraries/WindowLocation.md) | [GetOffsets](../libraries/WindowLocation.md#m-getoffsets) | 3 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [IsLoaded](../libraries/XmlDoc.md#m-isloaded) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [new](../libraries/XmlDoc.md#fn-new) | 3 |  |

## Window events used in its forms

`ButtonSignal` (12), `ButtonCheck` (10), `ButtonUncheck` (8), `MouseEnter` (6), `MouseExit` (6), `GenerateTooltip` (2), `WindowClosed` (2), `EditBoxChanged` (1), `EditBoxReturn` (1)
