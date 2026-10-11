# MiniMap

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Minimap: units, quest/path/event objectives, group members, nav point, harvest nodes, ghost mode, clock and zone name.

*Files:* `MiniMap.lua`, `MiniMap.xml`, `toc.xml` · 1929 lines of Lua

## Server-driven state it needs

- UnitCreated/UnitDestroyed/UnitMiniMapMarkerChanged/UnitActivationTypeChanged; unit:GetMiniMapMarkers returns marker strings (for example Vendor, Trainer, QuestKill, ore and plant node names) that map to icons in a Lua table
- Group_UpdatePosition(arMembers) for party dots; PublicEvent*Location* and PlayerPathMission* events; QuestObjectiveUpdated
- Challenge* events, NavPointSet/Cleared, ZoneMapPing, SubZoneChanged

## Notable logic

- Units with IsVisibleOnCurrentZoneMinimap false are held in a hidden list until the subzone changes
- Harvest nodes are shown only when unit:CanBeHarvestedBy(player), which depends on known tradeskills

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [ChallengeAbandonConfirmed](../events/C.md#ev-challengeabandonconfirmed) | unknown |  |
| [ChallengeActivate](../events/C.md#ev-challengeactivate) | client-internal |  |
| [ChallengeFailArea](../events/C.md#ev-challengefailarea) | client-internal |  |
| [ChallengeFailTime](../events/C.md#ev-challengefailtime) | client-internal |  |
| [ChallengeFlashStartLocation](../events/C.md#ev-challengeflashstartlocation) | client-internal |  |
| [CharacterCreated](../events/C.md#ev-charactercreated) | traced (direct) | ServerPlayerCreate |
| [CityDirectionMarked](../events/C.md#ev-citydirectionmarked) | client-internal |  |
| [FriendshipAccountFriendRemoved](../events/F.md#ev-friendshipaccountfriendremoved) | traced (direct) | ServerFriendshipAccountRemoved |
| [FriendshipAccountFriendsRecieved](../events/F.md#ev-friendshipaccountfriendsrecieved) | client-internal |  |
| [FriendshipAdd](../events/F.md#ev-friendshipadd) | traced (direct) | ServerFriendshipAdd |
| [FriendshipRemove](../events/F.md#ev-friendshipremove) | traced (direct) | ServerFriendshipRemove |
| [GenericEvent_QuestTrackerRenumbered](../events/G.md#ev-genericevent-questtrackerrenumbered) | unknown |  |
| [Group_Add](../events/G.md#ev-group-add) | traced (direct) | ServerGroupMemberAdd |
| [Group_Join](../events/G.md#ev-group-join) | traced (direct) | ServerGroupJoin |
| [Group_Left](../events/G.md#ev-group-left) | traced (direct) | ServerGroupLeave, ServerGroupJoin |
| [Group_Remove](../events/G.md#ev-group-remove) | traced (direct) | ServerGroupRemove |
| [Group_UpdatePosition](../events/G.md#ev-group-updateposition) | inferred from naming | ServerGroupPositionUpdate |
| [HazardRemoveMinimapUnit](../events/H.md#ev-hazardremoveminimapunit) | traced (direct) | ServerHazardAction, ServerChangeWorld |
| [HazardShowMinimapUnit](../events/H.md#ev-hazardshowminimapunit) | traced (direct) | ServerHazardAction |
| [MapGhostMode](../events/M.md#ev-mapghostmode) | addon (Lua generic event) |  |
| [MatchingJoinQueue](../events/M.md#ev-matchingjoinqueue) | traced (direct) | ServerMatchingQueueJoin |
| [MatchingLeaveQueue](../events/M.md#ev-matchingleavequeue) | traced (indirect) | ServerMatchingQueueResultAnnounce, ServerMatchingQueueStatus |
| [NavPointCleared](../events/N.md#ev-navpointcleared) | client-internal |  |
| [NavPointSet](../events/N.md#ev-navpointset) | client-internal |  |
| [OptionsUpdated_HUDPreferences](../events/O.md#ev-optionsupdated-hudpreferences) | addon (Lua generic event) |  |
| [OptionsUpdated_QuestTracker](../events/O.md#ev-optionsupdated-questtracker) | addon (Lua generic event) |  |
| [PlayerLevelChange](../events/P.md#ev-playerlevelchange) | traced (direct) | ServerEntityStatUpdateFloat, ServerEntityStatUpdateInteger |
| [PlayerPathExplorerPowerMapFailed](../events/P.md#ev-playerpathexplorerpowermapfailed) | traced (direct) | ServerPathExplorerPowerMapFailed |
| [PlayerPathExplorerPowerMapStarted](../events/P.md#ev-playerpathexplorerpowermapstarted) | traced (direct) | ServerPathExplorerPowerMapStarted |
| [PlayerPathMissionActivate](../events/P.md#ev-playerpathmissionactivate) | inferred from naming | ServerPathMissionActivate |
| [PlayerPathMissionDeactivate](../events/P.md#ev-playerpathmissiondeactivate) | unknown |  |
| [PlayerPathMissionUpdate](../events/P.md#ev-playerpathmissionupdate) | traced (direct) | ServerQuestSpellShortcut, ServerPathSoldierHoldoutEnd, ServerPathMissionActivate |
| [PublicEventEnd](../events/P.md#ev-publiceventend) | inferred from naming | ServerPublicEventEnd |
| [PublicEventLeave](../events/P.md#ev-publiceventleave) | inferred from naming | ServerPublicEventLeave |
| [PublicEventLocationAdded](../events/P.md#ev-publiceventlocationadded) | client-internal |  |
| [PublicEventLocationRemoved](../events/P.md#ev-publiceventlocationremoved) | client-internal |  |
| [PublicEventObjectiveLocationAdded](../events/P.md#ev-publiceventobjectivelocationadded) | client-internal |  |
| [PublicEventObjectiveLocationRemoved](../events/P.md#ev-publiceventobjectivelocationremoved) | client-internal |  |
| [PublicEventObjectiveUpdate](../events/P.md#ev-publiceventobjectiveupdate) | inferred from naming | ServerPublicEventObjectiveUpdate |
| [PublicEventStart](../events/P.md#ev-publiceventstart) | inferred from naming | ServerPublicEventStart |
| [QuestObjectiveUpdated](../events/Q.md#ev-questobjectiveupdated) | traced (indirect) | ServerQuestSpellShortcut, ServerQuestObjectiveUpdate |
| [QuestStateChanged](../events/Q.md#ev-queststatechanged) | traced (indirect) | ServerQuestSpellShortcut, ServerQuestStateChange |
| [ReputationChanged](../events/R.md#ev-reputationchanged) | client-internal |  |
| [SubZoneChanged](../events/S.md#ev-subzonechanged) | client-internal |  |
| [ToggleGhostModeMap](../events/T.md#ev-toggleghostmodemap) | client-internal |  |
| [Tutorial_RequestUIAnchor](../events/T.md#ev-tutorial-requestuianchor) | addon (Lua generic event) |  |
| [UnitActivationTypeChanged](../events/U.md#ev-unitactivationtypechanged) | traced (indirect) | ServerEntityHealthUpdate |
| [UnitCreated](../events/U.md#ev-unitcreated) | client-internal |  |
| [UnitDestroyed](../events/U.md#ev-unitdestroyed) | traced (direct) | ServerLootGrant, ServerChangeWorld, ServerEntityDestroy |
| [UnitMiniMapMarkerChanged](../events/U.md#ev-unitminimapmarkerchanged) | traced (direct) | Msg_0x88A, Msg_0x8AC |
| [UnitPvpFlagsChanged](../events/U.md#ev-unitpvpflagschanged) | traced (direct) | ServerPvpCooldownClear, ServerPvpCooldownUpdate, ServerUnitPvpStateChange |
| [VarChange_ZoneName](../events/V.md#ev-varchange-zonename) | unknown |  |
| [WindowManagementReady](../events/W.md#ev-windowmanagementready) | addon (Lua generic event) |  |
| [ZoneMapPing](../events/Z.md#ev-zonemapping) | traced (direct) | Msg_0x45A |
| [ZoneMap_TimeOutCityDirectionEvent](../events/Z.md#ev-zonemap-timeoutcitydirectionevent) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[InvokeTaxiWindow](../events/I.md#ev-invoketaxiwindow), [OpenQueueWindow](../events/O.md#ev-openqueuewindow), [ToggleZoneMap](../events/T.md#ev-togglezonemap), [Tutorial_ShowCallout](../events/T.md#ev-tutorial-showcallout), [WindowManagementAdd](../events/W.md#ev-windowmanagementadd), [WindowManagementRegister](../events/W.md#ev-windowmanagementregister)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [CreateTimer](../libraries/Apollo.md#fn-createtimer) | 3 |  |
| [Apollo](../libraries/Apollo.md) | [GetConsoleVariable](../libraries/Apollo.md#fn-getconsolevariable) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 44 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 55 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterTimerHandler](../libraries/Apollo.md#fn-registertimerhandler) | 3 |  |
| [Apollo](../libraries/Apollo.md) | [StartTimer](../libraries/Apollo.md#fn-starttimer) | 4 |  |
| [Apollo](../libraries/Apollo.md) | [StopTimer](../libraries/Apollo.md#fn-stoptimer) | 3 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 4 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Create](../libraries/ApolloTimer.md#fn-create) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Start](../libraries/ApolloTimer.md#m-start) | 1 |  |
| [Button](../libraries/Button.md) | [AttachWindow](../libraries/Button.md#m-attachwindow) | 1 |  |
| [Button](../libraries/Button.md) | [IsChecked](../libraries/Button.md#m-ischecked) | 2 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 2 |  |
| [CColor](../libraries/CColor.md) | [new](../libraries/CColor.md#fn-new) | 24 |  |
| [CraftingLib](../libraries/CraftingLib.md) | [GetKnownTradeskills](../libraries/CraftingLib.md#fn-getknowntradeskills) | 1 |  |
| [CraftingLib](../libraries/CraftingLib.md) | [GetTradeskillInfo](../libraries/CraftingLib.md#fn-gettradeskillinfo) | 1 |  |
| [Episode](../libraries/Episode.md) | [GetTrackedQuests](../libraries/Episode.md#m-gettrackedquests) | 1 |  |
| [FriendshipLib](../libraries/FriendshipLib.md) | [GetUnitById](../libraries/FriendshipLib.md#fn-getunitbyid) | 3 |  |
| [GameLib](../libraries/GameLib.md) | [GetCurrentZoneMap](../libraries/GameLib.md#fn-getcurrentzonemap) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [GetCurrentZonePvpRules](../libraries/GameLib.md#fn-getcurrentzonepvprules) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetGameTime](../libraries/GameLib.md#fn-getgametime) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [GetInstanceSettings](../libraries/GameLib.md#fn-getinstancesettings) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetLocalTime](../libraries/GameLib.md#fn-getlocaltime) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetNavPoint](../libraries/GameLib.md#fn-getnavpoint) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerUnit](../libraries/GameLib.md#fn-getplayerunit) | 5 |  |
| [GameLib](../libraries/GameLib.md) | [GetServerTime](../libraries/GameLib.md#fn-getservertime) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetUnitById](../libraries/GameLib.md#fn-getunitbyid) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [GetWorldMaxPrimeLevel](../libraries/GameLib.md#fn-getworldmaxprimelevel) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [IsNavPointSet](../libraries/GameLib.md#fn-isnavpointset) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [IsPvpServer](../libraries/GameLib.md#fn-ispvpserver) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [IsTutorialZone](../libraries/GameLib.md#fn-istutorialzone) | 1 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 6 |  |
| [Global](../libraries/Global.md) | [GetCurrentZoneName](../libraries/Global.md#fn-getcurrentzonename) | 1 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 3 |  |
| [GroupLib](../libraries/GroupLib.md) | [GetGroupMember](../libraries/GroupLib.md#fn-getgroupmember) | 4 |  |
| [GroupLib](../libraries/GroupLib.md) | [GetMemberCount](../libraries/GroupLib.md#fn-getmembercount) | 5 |  |
| [GroupLib](../libraries/GroupLib.md) | [GetUnitForGroupMember](../libraries/GroupLib.md#fn-getunitforgroupmember) | 5 |  |
| [MatchMakingLib](../libraries/MatchMakingLib.md) | [IsQueuedForMatching](../libraries/MatchMakingLib.md#fn-isqueuedformatching) | 1 |  |
| [MiniMapWindow](../libraries/MiniMapWindow.md) | [AddPathIndicator](../libraries/MiniMapWindow.md#m-addpathindicator) | 1 |  |
| [MiniMapWindow](../libraries/MiniMapWindow.md) | [AddQuestIndicator](../libraries/MiniMapWindow.md#m-addquestindicator) | 2 |  |
| [MiniMapWindow](../libraries/MiniMapWindow.md) | [GetObjectsAtPoint](../libraries/MiniMapWindow.md#m-getobjectsatpoint) | 1 |  |
| [MiniMapWindow](../libraries/MiniMapWindow.md) | [GetZoomLevel](../libraries/MiniMapWindow.md#m-getzoomlevel) | 1 |  |
| [MiniMapWindow](../libraries/MiniMapWindow.md) | [SetMapOrientation](../libraries/MiniMapWindow.md#m-setmaporientation) | 3 |  |
| [MiniMapWindow](../libraries/MiniMapWindow.md) | [SetZoomLevel](../libraries/MiniMapWindow.md#m-setzoomlevel) | 1 |  |
| [MiniMapWindow](../libraries/MiniMapWindow.md) | [ZoomIn](../libraries/MiniMapWindow.md#m-zoomin) | 1 |  |
| [MiniMapWindow](../libraries/MiniMapWindow.md) | [ZoomOut](../libraries/MiniMapWindow.md#m-zoomout) | 1 |  |
| [PathEpisode](../libraries/PathEpisode.md) | [GetMissions](../libraries/PathEpisode.md#m-getmissions) | 1 |  |
| [PathMission](../libraries/PathMission.md) | [GetMapIcon](../libraries/PathMission.md#m-getmapicon) | 1 |  |
| [PlayerPathLib](../libraries/PlayerPathLib.md) | [GetCurrentEpisode](../libraries/PlayerPathLib.md#fn-getcurrentepisode) | 1 |  |
| [PublicEvent](../libraries/PublicEvent.md) | [GetActiveEvents](../libraries/PublicEvent.md#fn-getactiveevents) | 2 |  |
| [PublicEvent](../libraries/PublicEvent.md) | [GetObjectives](../libraries/PublicEvent.md#m-getobjectives) | 3 |  |
| [PublicEvent](../libraries/PublicEvent.md) | [ShouldShowOnMiniMapEdge](../libraries/PublicEvent.md#m-shouldshowonminimapedge) | 1 |  |
| [PublicEventObjective](../libraries/PublicEventObjective.md) | [GetShortDescription](../libraries/PublicEventObjective.md#m-getshortdescription) | 1 |  |
| [PublicEventObjective](../libraries/PublicEventObjective.md) | [GetStatus](../libraries/PublicEventObjective.md#m-getstatus) | 1 |  |
| [PublicEventObjective](../libraries/PublicEventObjective.md) | [ShouldShowOnMinimapEdge](../libraries/PublicEventObjective.md#m-shouldshowonminimapedge) | 1 |  |
| [Quest](../libraries/Quest.md) | [GetColoredDifficulty](../libraries/Quest.md#m-getcoloreddifficulty) | 1 |  |
| [Quest](../libraries/Quest.md) | [IsActiveQuest](../libraries/Quest.md#m-isactivequest) | 2 |  |
| [QuestLib](../libraries/QuestLib.md) | [GetTrackedEpisodes](../libraries/QuestLib.md#fn-gettrackedepisodes) | 1 |  |
| [Sound](../libraries/Sound.md) | [Play](../libraries/Sound.md#fn-play) | 3 |  |
| [Unit](../libraries/Unit.md) | [CanBeHarvestedBy](../libraries/Unit.md#m-canbeharvestedby) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetActivationState](../libraries/Unit.md#m-getactivationstate) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetDispositionTo](../libraries/Unit.md#m-getdispositionto) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetMiniMapMarkers](../libraries/Unit.md#m-getminimapmarkers) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetPlayerPathType](../libraries/Unit.md#m-getplayerpathtype) | 1 |  |
| [Unit](../libraries/Unit.md) | [IsInYourGroup](../libraries/Unit.md#m-isinyourgroup) | 1 |  |
| [Unit](../libraries/Unit.md) | [IsThePlayer](../libraries/Unit.md#m-istheplayer) | 1 |  |
| [Unit](../libraries/Unit.md) | [IsVisibleOnCurrentZoneMinimap](../libraries/Unit.md#m-isvisibleoncurrentzoneminimap) | 1 |  |
| [Window](../libraries/Window.md) | [ClearFocus](../libraries/Window.md#m-clearfocus) | 1 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 4 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 34 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 2 |  |
| [Window](../libraries/Window.md) | [GetId](../libraries/Window.md#m-getid) | 19 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 1 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 2 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 14 |  |
| [Window](../libraries/Window.md) | [IsVisible](../libraries/Window.md#m-isvisible) | 1 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 1 |  |
| [Window](../libraries/Window.md) | [SetSizingMaximum](../libraries/Window.md#m-setsizingmaximum) | 1 |  |
| [Window](../libraries/Window.md) | [SetSizingMinimum](../libraries/Window.md#m-setsizingminimum) | 1 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 6 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 5 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 25 |  |
| [Window](../libraries/Window.md) | [ToFront](../libraries/Window.md#m-tofront) | 2 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonCheck` (23), `ButtonUncheck` (23), `ButtonSignal` (6), `MouseExit` (2), `GenerateTooltip` (1), `MouseButtonDown` (1), `MouseEnter` (1)
