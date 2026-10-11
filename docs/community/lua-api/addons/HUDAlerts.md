# HUDAlerts

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

HUD alert icons (incoming datachron call, vacuum loot, durability warning, datacube playback, challenge unlocks) and the HUDInteract 'press F to interact' prompt.

*Files:* `HUDAlerts.lua`, `HUDAlerts.xml`, `HUDInteract.lua`, `HUDInteract.xml`, `toc.xml` · 722 lines of Lua

## Server-driven state it needs

- InteractiveUnitChanged(unit, strText) drives the interact prompt; empty text shows the default 'Interact'
- CanVacuumChange(bCanVacuum), ItemDurabilityUpdate, DatachronCallIncoming/Missed/Cleared, DatacubeUpdated, ChallengeUnlocked

## Notable logic

- The interact prompt is hidden for lootable units while vacuum looting is available
- The prompt can be drawn on the unit or as a HUD alert, depending on OptionsUpdated_HUDInteract

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [ActivateCCStateStun](../events/A.md#ev-activateccstatestun) | client-internal |  |
| [CanVacuumChange](../events/C.md#ev-canvacuumchange) | client-internal |  |
| [ChallengeUnlocked](../events/C.md#ev-challengeunlocked) | client-internal |  |
| [ChangeWorld](../events/C.md#ev-changeworld) | traced (direct) | ServerChangeWorld |
| [CharacterCreated](../events/C.md#ev-charactercreated) | traced (direct) | ServerPlayerCreate |
| [Communicator_ShowQuestMsg](../events/C.md#ev-communicator-showquestmsg) | client-internal |  |
| [DatachronCallCleared](../events/D.md#ev-datachroncallcleared) | addon (Lua generic event) |  |
| [DatachronCallIncoming](../events/D.md#ev-datachroncallincoming) | addon (Lua generic event) |  |
| [DatachronCallMissed](../events/D.md#ev-datachroncallmissed) | addon (Lua generic event) |  |
| [DatacubePlaybackEnded](../events/D.md#ev-datacubeplaybackended) | unknown |  |
| [DatacubeUpdated](../events/D.md#ev-datacubeupdated) | traced (direct) | Msg_0x0DF, ServerDatacubeUpdateList, ServerDatacubeUpdate |
| [Dialog_Close](../events/D.md#ev-dialog-close) | traced (direct) | NPC interaction: QuestReward close, QuestInstant close |
| [Dialog_ShowState](../events/D.md#ev-dialog-showstate) | client-internal |  |
| [GenericEvent_Collections_StopDatacube](../events/G.md#ev-genericevent-collections-stopdatacube) | addon (Lua generic event) |  |
| [GenericEvent_HUDAlerts_ToggleInteractPopoutText](../events/G.md#ev-genericevent-hudalerts-toggleinteractpopouttext) | addon (Lua generic event) |  |
| [GenericEvent_HideInteractPrompt](../events/G.md#ev-genericevent-hideinteractprompt) | addon (Lua generic event) |  |
| [InteractiveUnitChanged](../events/I.md#ev-interactiveunitchanged) | client-internal |  |
| [ItemDurabilityUpdate](../events/I.md#ev-itemdurabilityupdate) | traced (direct) | Msg_0x1A7 |
| [KeyBindingKeyChanged](../events/K.md#ev-keybindingkeychanged) | client-internal |  |
| [LogOut](../events/L.md#ev-logout) | traced (direct) | ServerLogout |
| [OptionsUpdated_HUDInteract](../events/O.md#ev-optionsupdated-hudinteract) | addon (Lua generic event) |  |
| [QuestObjectiveUpdated](../events/Q.md#ev-questobjectiveupdated) | traced (indirect) | ServerQuestSpellShortcut, ServerQuestObjectiveUpdate |
| [QuestStateChanged](../events/Q.md#ev-queststatechanged) | traced (indirect) | ServerQuestSpellShortcut, ServerQuestStateChange |
| [RemoveCCStateStun](../events/R.md#ev-removeccstatestun) | traced (indirect) | ServerEntityCCStateRemove |
| [TargetUnitChanged](../events/T.md#ev-targetunitchanged) | client-internal |  |
| [Tutorial_RequestUIAnchor](../events/T.md#ev-tutorial-requestuianchor) | addon (Lua generic event) |  |
| [UnitDestroyed](../events/U.md#ev-unitdestroyed) | traced (direct) | ServerLootGrant, ServerChangeWorld, ServerEntityDestroy |
| [UpdateInventory](../events/U.md#ev-updateinventory) | unknown |  |

## Events it fires (Event_FireGenericEvent)

[Datachron_HideCallPulse](../events/D.md#ev-datachron-hidecallpulse), [GenericEvent_HUDAlerts_ToggleInteractPopoutText](../events/G.md#ev-genericevent-hudalerts-toggleinteractpopouttext), [GenericEvent_StopPlayingDatacube](../events/G.md#ev-genericevent-stopplayingdatacube), [HudAlert_ToggleLoreWindow](../events/H.md#ev-hudalert-togglelorewindow), [ToggleChallengesWindow](../events/T.md#ev-togglechallengeswindow), [ToggleCharacterWindow](../events/T.md#ev-togglecharacterwindow), [Tutorial_ShowCallout](../events/T.md#ev-tutorial-showcallout)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [CreateTimer](../libraries/Apollo.md#fn-createtimer) | 8 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 15 |  |
| [Apollo](../libraries/Apollo.md) | [GetTextWidth](../libraries/Apollo.md#fn-gettextwidth) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 4 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 31 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterTimerHandler](../libraries/Apollo.md#fn-registertimerhandler) | 6 |  |
| [Apollo](../libraries/Apollo.md) | [StopTimer](../libraries/Apollo.md#fn-stoptimer) | 10 |  |
| [Apollo](../libraries/Apollo.md) | [StringLength](../libraries/Apollo.md#fn-stringlength) | 3 |  |
| [BagWindow](../libraries/BagWindow.md) | [GetTotalEmptyBagSlots](../libraries/BagWindow.md#m-gettotalemptybagslots) | 1 |  |
| [Button](../libraries/Button.md) | [AttachWindow](../libraries/Button.md#m-attachwindow) | 1 |  |
| [Challenges](../libraries/Challenges.md) | [IsActivated](../libraries/Challenges.md#m-isactivated) | 1 |  |
| [ChallengesLib](../libraries/ChallengesLib.md) | [GetActiveChallengeList](../libraries/ChallengesLib.md#fn-getactivechallengelist) | 1 |  |
| [CommunicatorLib](../libraries/CommunicatorLib.md) | [CallContact](../libraries/CommunicatorLib.md#fn-callcontact) | 2 |  |
| [CommunicatorLib](../libraries/CommunicatorLib.md) | [CallbackLastContact](../libraries/CommunicatorLib.md#fn-callbacklastcontact) | 1 |  |
| [DatacubeLib](../libraries/DatacubeLib.md) | [GetLastUpdatedDatacube](../libraries/DatacubeLib.md#fn-getlastupdateddatacube) | 1 |  |
| [DatacubeLib](../libraries/DatacubeLib.md) | [PlayDatacubeSound](../libraries/DatacubeLib.md#fn-playdatacubesound) | 1 |  |
| [DatacubeLib](../libraries/DatacubeLib.md) | [StopDatacubeSound](../libraries/DatacubeLib.md#fn-stopdatacubesound) | 1 |  |
| [DialogSys](../libraries/DialogSys.md) | [GetResponses](../libraries/DialogSys.md#fn-getresponses) | 1 |  |
| [Episode](../libraries/Episode.md) | [GetTrackedQuests](../libraries/Episode.md#m-gettrackedquests) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [CanVacuum](../libraries/GameLib.md#fn-canvacuum) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [GetKeyBinding](../libraries/GameLib.md#fn-getkeybinding) | 7 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerUnit](../libraries/GameLib.md#fn-getplayerunit) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetTargetUnit](../libraries/GameLib.md#fn-gettargetunit) | 1 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 9 |  |
| [Item](../libraries/Item.md) | [GetDurability](../libraries/Item.md#fn-getdurability) | 1 |  |
| [Item](../libraries/Item.md) | [GetMaxDurability](../libraries/Item.md#fn-getmaxdurability) | 2 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetAML](../libraries/MLWindow.md#m-setaml) | 1 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetHeightToContentHeight](../libraries/MLWindow.md#m-setheighttocontentheight) | 1 |  |
| [Quest](../libraries/Quest.md) | [GetContactInfo](../libraries/Quest.md#m-getcontactinfo) | 1 |  |
| [QuestLib](../libraries/QuestLib.md) | [GetTrackedEpisodes](../libraries/QuestLib.md#fn-gettrackedepisodes) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetEquippedItems](../libraries/Unit.md#m-getequippeditems) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetLoot](../libraries/Unit.md#m-getloot) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenHorz](../libraries/Window.md#m-arrangechildrenhorz) | 14 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 1 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 1 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 76 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 4 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 1 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 6 |  |
| [Window](../libraries/Window.md) | [GetId](../libraries/Window.md#m-getid) | 3 |  |
| [Window](../libraries/Window.md) | [GetParent](../libraries/Window.md#m-getparent) | 2 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 3 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 5 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 4 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 7 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 10 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 11 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 1 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 52 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 2 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [IsLoaded](../libraries/XmlDoc.md#m-isloaded) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 2 |  |

## Window events used in its forms

`MouseEnter` (7), `MouseExit` (7), `ButtonSignal` (6)
