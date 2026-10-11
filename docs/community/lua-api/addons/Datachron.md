# Datachron

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Datachron HUD panel: incoming and missed communicator calls, NPC dialog state and quest call-backs.

*Files:* `Datachron.lua`, `Datachron.xml`, `DatachronSprites.xml`, `toc.xml` · 661 lines of Lua

## Server-driven state it needs

- Communicator_ShowQuestMsg(idMsg, idCreature, queSource, strText), Communicator_ShowSpamMsg(idMsg, idCreature, strText, bPriority), Communicator_EndIncoming, Communicator_SpamVOEnded
- Dialog_ShowState(eState, quest) and Dialog_Close, using DialogSys.GetResponses and GetCommCreatureId
- QuestStateChanged, SetPlayerPath, ShowResurrectDialog, PlayerResurrected

## Notable logic

- Quest messages are ignored during an ongoing dialog and for quests already in the Achieved state
- Call-back actions: CommunicatorLib.CallContact, CallbackLastContact, IgnoreCallback and QueueNextCall

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [ChangeWorld](../events/C.md#ev-changeworld) | traced (direct) | ServerChangeWorld |
| [CommDisplay_Closed](../events/C.md#ev-commdisplay-closed) | addon (Lua generic event) |  |
| [Communicator_EndIncoming](../events/C.md#ev-communicator-endincoming) | client-internal |  |
| [Communicator_ShowQuestMsg](../events/C.md#ev-communicator-showquestmsg) | client-internal |  |
| [Communicator_ShowSpamMsg](../events/C.md#ev-communicator-showspammsg) | traced (indirect) | ServerCommunicatorMessage, ServerStoryTextCommunicator |
| [Communicator_SpamVOEnded](../events/C.md#ev-communicator-spamvoended) | client-internal |  |
| [Datachron_HideCallPulse](../events/D.md#ev-datachron-hidecallpulse) | addon (Lua generic event) |  |
| [Dialog_Close](../events/D.md#ev-dialog-close) | traced (direct) | NPC interaction: QuestReward close, QuestInstant close |
| [Dialog_ShowState](../events/D.md#ev-dialog-showstate) | client-internal |  |
| [GenericEvent_RestoreDatachron](../events/G.md#ev-genericevent-restoredatachron) | addon (Lua generic event) |  |
| [PlayerResurrected](../events/P.md#ev-playerresurrected) | addon (Lua generic event) |  |
| [QuestStateChanged](../events/Q.md#ev-queststatechanged) | traced (indirect) | ServerQuestSpellShortcut, ServerQuestStateChange |
| [SetPlayerPath](../events/S.md#ev-setplayerpath) | traced (direct) | ServerPathInitialise |
| [ShowResurrectDialog](../events/S.md#ev-showresurrectdialog) | traced (indirect) | ServerResurrectionShow |
| [Tutorial_RequestUIAnchor](../events/T.md#ev-tutorial-requestuianchor) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[CloseCommDisplay](../events/C.md#ev-closecommdisplay), [CommDisplayQuestText](../events/C.md#ev-commdisplayquesttext), [CommDisplayRegularText](../events/C.md#ev-commdisplayregulartext), [DatachronCallCleared](../events/D.md#ev-datachroncallcleared), [DatachronCallIncoming](../events/D.md#ev-datachroncallincoming), [DatachronCallMissed](../events/D.md#ev-datachroncallmissed), [DatachronMinimized](../events/D.md#ev-datachronminimized), [DatachronRestored](../events/D.md#ev-datachronrestored), [Datachron_LoadPathExplorerContent](../events/D.md#ev-datachron-loadpathexplorercontent), [Datachron_LoadPathScientistContent](../events/D.md#ev-datachron-loadpathscientistcontent), [Datachron_LoadPathSettlerContent](../events/D.md#ev-datachron-loadpathsettlercontent), [Datachron_LoadPathSoldierContent](../events/D.md#ev-datachron-loadpathsoldiercontent), [Datachron_LoadQuestHoldoutContent](../events/D.md#ev-datachron-loadquestholdoutcontent), [Datachron_ToggleHoldoutContent](../events/D.md#ev-datachron-toggleholdoutcontent), [Datachron_TogglePathContent](../events/D.md#ev-datachron-togglepathcontent), [HideCommDisplay](../events/H.md#ev-hidecommdisplay), [StopTalkingCommDisplay](../events/S.md#ev-stoptalkingcommdisplay), [Tutorial_ShowCallout](../events/T.md#ev-tutorial-showcallout)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 9 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 3 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 15 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Create](../libraries/ApolloTimer.md#fn-create) | 4 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Start](../libraries/ApolloTimer.md#m-start) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Stop](../libraries/ApolloTimer.md#m-stop) | 8 |  |
| [Button](../libraries/Button.md) | [ChangeArt](../libraries/Button.md#m-changeart) | 1 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 2 |  |
| [CColor](../libraries/CColor.md) | [new](../libraries/CColor.md#fn-new) | 4 |  |
| [CommunicatorLib](../libraries/CommunicatorLib.md) | [CallContact](../libraries/CommunicatorLib.md#fn-callcontact) | 1 |  |
| [CommunicatorLib](../libraries/CommunicatorLib.md) | [CallbackLastContact](../libraries/CommunicatorLib.md#fn-callbacklastcontact) | 1 |  |
| [CommunicatorLib](../libraries/CommunicatorLib.md) | [GetMessageLayoutForQuest](../libraries/CommunicatorLib.md#fn-getmessagelayoutforquest) | 1 |  |
| [CommunicatorLib](../libraries/CommunicatorLib.md) | [GetMessageLayoutForSpam](../libraries/CommunicatorLib.md#fn-getmessagelayoutforspam) | 1 |  |
| [CommunicatorLib](../libraries/CommunicatorLib.md) | [GetPathMissionDelivered](../libraries/CommunicatorLib.md#fn-getpathmissiondelivered) | 1 |  |
| [CommunicatorLib](../libraries/CommunicatorLib.md) | [IgnoreCallback](../libraries/CommunicatorLib.md#fn-ignorecallback) | 1 |  |
| [CommunicatorLib](../libraries/CommunicatorLib.md) | [QueueNextCall](../libraries/CommunicatorLib.md#fn-queuenextcall) | 2 |  |
| [DialogSys](../libraries/DialogSys.md) | [GetCommCreatureId](../libraries/DialogSys.md#fn-getcommcreatureid) | 4 |  |
| [DialogSys](../libraries/DialogSys.md) | [GetResponses](../libraries/DialogSys.md#fn-getresponses) | 1 |  |
| [Global](../libraries/Global.md) | [Chat_PostDatachronMsg](../libraries/Global.md#fn-chat-postdatachronmsg) | 1 |  |
| [Global](../libraries/Global.md) | [Creature_GetName](../libraries/Global.md#fn-creature-getname) | 3 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 23 |  |
| [Global](../libraries/Global.md) | [Event_HideQuestLog](../libraries/Global.md#fn-event-hidequestlog) | 1 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 2 |  |
| [Quest](../libraries/Quest.md) | [GetCallbackList](../libraries/Quest.md#fn-getcallbacklist) | 1 |  |
| [Quest](../libraries/Quest.md) | [ToggleIgnored](../libraries/Quest.md#m-toggleignored) | 1 | ClientQuestSetIgnore |
| [Sound](../libraries/Sound.md) | [Play](../libraries/Sound.md#fn-play) | 4 |  |
| [Unit](../libraries/Unit.md) | [GetPlayerPathType](../libraries/Unit.md#m-getplayerpathtype) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 1 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 1 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 1 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 27 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 7 |  |
| [Window](../libraries/Window.md) | [GetId](../libraries/Window.md#m-getid) | 5 |  |
| [Window](../libraries/Window.md) | [GetParent](../libraries/Window.md#m-getparent) | 6 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 2 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 1 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 2 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 8 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 2 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 10 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonSignal` (4), `ButtonCheck` (1), `ButtonUncheck` (1), `WindowClosed` (1)
