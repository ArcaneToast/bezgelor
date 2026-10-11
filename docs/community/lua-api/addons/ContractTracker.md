# ContractTracker

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Objective-tracker section listing active contracts and their objectives, with quest links and hint arrows.

*Files:* `ContractTracker.lua`, `ContractTracker.xml`, `toc.xml` · 870 lines of Lua

## Server-driven state it needs

- ContractsLib.GetActiveContracts(); quest objective data for each contract's Quest
- Events: QuestInit, PlayerLevelChange, CharacterCreated, ContractStateChanged, ContractObjectiveUpdated

## Notable logic

- Hidden entirely unless GameLib.GetPlayerLevel(true) >= 50. This is hard-coded, unlike Contracts, which uses the LevelUpUnlock level. It re-checks on QuestInit, PlayerLevelChange and CharacterCreated.
- Contract events are registered only after setup succeeds (level gate passed).
- On ContractStateChanged Accepted it calls GameLib.SetInteractHintArrowObject(quest). It draws on Accepted or Achieved.
- Timers: 0.1s resize delay, 1s real-time update, 4s arrow blinker.

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [CharacterCreated](../events/C.md#ev-charactercreated) | traced (direct) | ServerPlayerCreate |
| [ContractObjectiveUpdated](../events/C.md#ev-contractobjectiveupdated) | traced (direct) | ServerQuestSpellShortcut, ServerQuestObjectiveUpdate |
| [ContractStateChanged](../events/C.md#ev-contractstatechanged) | traced (direct) | ServerQuestSpellShortcut, ServerQuestStateChange |
| [ObjectiveTrackerLoaded](../events/O.md#ev-objectivetrackerloaded) | addon (Lua generic event) |  |
| [PlayerLevelChange](../events/P.md#ev-playerlevelchange) | traced (direct) | ServerEntityStatUpdateFloat, ServerEntityStatUpdateInteger |
| [QuestInit](../events/Q.md#ev-questinit) | traced (direct) | ServerQuestInit |
| [ToggleShowContracts](../events/T.md#ev-toggleshowcontracts) | unknown |  |

## Events it fires (Event_FireGenericEvent)

[GenericEvent_QuestLink](../events/G.md#ev-genericevent-questlink), [ObjectiveTracker_NewAddOn](../events/O.md#ev-objectivetracker-newaddon), [ObjectiveTracker_RequestParent](../events/O.md#ev-objectivetracker-requestparent), [ObjectiveTracker_UpdateAddOn](../events/O.md#ev-objectivetracker-updateaddon)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [AddAddonErrorText](../libraries/Apollo.md#fn-addaddonerrortext) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [FormatNumber](../libraries/Apollo.md#fn-formatnumber) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 17 |  |
| [Apollo](../libraries/Apollo.md) | [IsShiftKeyDown](../libraries/Apollo.md#fn-isshiftkeydown) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 10 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 7 |  |
| [Apollo](../libraries/Apollo.md) | [RemoveEventHandler](../libraries/Apollo.md#fn-removeeventhandler) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Create](../libraries/ApolloTimer.md#fn-create) | 3 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Start](../libraries/ApolloTimer.md#m-start) | 7 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Stop](../libraries/ApolloTimer.md#m-stop) | 7 |  |
| [Button](../libraries/Button.md) | [IsChecked](../libraries/Button.md#m-ischecked) | 2 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 1 |  |
| [ContractsLib](../libraries/ContractsLib.md) | [GetActiveContracts](../libraries/ContractsLib.md#fn-getactivecontracts) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [GetInteractHintArrowObject](../libraries/GameLib.md#fn-getinteracthintarrowobject) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [GetKeyBinding](../libraries/GameLib.md#fn-getkeybinding) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerLevel](../libraries/GameLib.md#fn-getplayerlevel) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerUnit](../libraries/GameLib.md#fn-getplayerunit) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [SetInteractHintArrowObject](../libraries/GameLib.md#fn-setinteracthintarrowobject) | 4 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 4 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 10 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetAML](../libraries/MLWindow.md#m-setaml) | 5 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetHeightToContentHeight](../libraries/MLWindow.md#m-setheighttocontentheight) | 3 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [EnableGlow](../libraries/ProgressBar.md#m-enableglow) | 1 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetMax](../libraries/ProgressBar.md#m-setmax) | 1 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetProgress](../libraries/ProgressBar.md#m-setprogress) | 1 |  |
| [Quest](../libraries/Quest.md) | [DisplayObjectiveProgressBar](../libraries/Quest.md#m-displayobjectiveprogressbar) | 2 |  |
| [Quest](../libraries/Quest.md) | [GetColoredDifficulty](../libraries/Quest.md#m-getcoloreddifficulty) | 1 |  |
| [Quest](../libraries/Quest.md) | [GetCompletionObjectiveShortText](../libraries/Quest.md#m-getcompletionobjectiveshorttext) | 1 |  |
| [Quest](../libraries/Quest.md) | [GetCompletionObjectiveText](../libraries/Quest.md#m-getcompletionobjectivetext) | 1 |  |
| [Quest](../libraries/Quest.md) | [GetObjectiveShortDescription](../libraries/Quest.md#m-getobjectiveshortdescription) | 1 |  |
| [Quest](../libraries/Quest.md) | [GetObjectiveTimeRemaining](../libraries/Quest.md#m-getobjectivetimeremaining) | 1 |  |
| [Quest](../libraries/Quest.md) | [GetQuestTimeRemaining](../libraries/Quest.md#m-getquesttimeremaining) | 1 |  |
| [Quest](../libraries/Quest.md) | [GetVisibleObjectiveData](../libraries/Quest.md#m-getvisibleobjectivedata) | 3 |  |
| [Quest](../libraries/Quest.md) | [IsObjectiveTimed](../libraries/Quest.md#m-isobjectivetimed) | 2 |  |
| [Quest](../libraries/Quest.md) | [IsQuestTimed](../libraries/Quest.md#m-isquesttimed) | 1 |  |
| [Quest](../libraries/Quest.md) | [SetActiveQuest](../libraries/Quest.md#m-setactivequest) | 5 |  |
| [Quest](../libraries/Quest.md) | [ToggleActiveQuest](../libraries/Quest.md#m-toggleactivequest) | 3 |  |
| [Quest](../libraries/Quest.md) | [is](../libraries/Quest.md#fn-is) | 2 |  |
| [Tooltip](../libraries/Tooltip.md) | [GetItemTooltipForm](../libraries/Tooltip.md#fn-getitemtooltipform) | 2 |  |
| [Tooltip](../libraries/Tooltip.md) | [GetSpellTooltipForm](../libraries/Tooltip.md#fn-getspelltooltipform) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 2 |  |
| [Window](../libraries/Window.md) | [ContainsMouse](../libraries/Window.md#m-containsmouse) | 1 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 11 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 1 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 42 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 6 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 2 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 7 |  |
| [Window](../libraries/Window.md) | [GetHeight](../libraries/Window.md#m-getheight) | 8 |  |
| [Window](../libraries/Window.md) | [GetId](../libraries/Window.md#m-getid) | 16 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 1 |  |
| [Window](../libraries/Window.md) | [GetOriginalLocation](../libraries/Window.md#m-getoriginallocation) | 1 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 1 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 17 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 7 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 4 |  |
| [Window](../libraries/Window.md) | [SetName](../libraries/Window.md#m-setname) | 1 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 2 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 2 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 3 |  |
| [Window](../libraries/Window.md) | [SetTooltipDoc](../libraries/Window.md#m-settooltipdoc) | 3 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 9 |  |
| [WindowLocation](../libraries/WindowLocation.md) | [GetOffsets](../libraries/WindowLocation.md#m-getoffsets) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [IsLoaded](../libraries/XmlDoc.md#m-isloaded) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [new](../libraries/XmlDoc.md#fn-new) | 3 |  |

## Window events used in its forms

`MouseEnter` (3), `MouseExit` (3), `ButtonCheck` (2), `GenerateTooltip` (2), `ButtonUncheck` (1), `ButtonDown` (1)
