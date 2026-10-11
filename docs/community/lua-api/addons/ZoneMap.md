# ZoneMap

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

World, continent and zone map: quest and public-event regions, path missions, challenges, group members, nav point, city directions, hex-group overlays and level-up unlock highlights.

*Files:* `ZoneMap.lua`, `ZoneMapForms.xml`, `ZoneMapSprites.xml`, `toc.xml` · 4045 lines of Lua

## Server-driven state it needs

- Quest*, PublicEvent*, PlayerPathMission*, Challenge*, Group_* and Unit* events, as on the minimap
- CityDirectionsList(tDirections) from city guide NPCs; GameLib.MarkCityDirection; CityDirectionMarked
- LevelUpUnlock_WorldMap* events and GameLib.GetLevelUpUnlock highlight newly opened zones and dungeons
- SetNavPointFailed, MapTrackedUnitUpdate/Disable, ZoneMapUpdateHexGroup, RewardTrackUpdated

## Notable logic

- Nav points use GameLib.CanSetNavPoint, SetNavPoint and ClearNavPoint; SetNavPointFailed prints a local 'nav point blocked' system message
- Opened by ToggleZoneMap and also by ZoneMap_OpenMapToQuest, ZoneMap_OpenMapToPublicEvent and ShowLocOnWorldMap

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [ChallengeAbandon](../events/C.md#ev-challengeabandon) | client-internal |  |
| [ChallengeActivate](../events/C.md#ev-challengeactivate) | client-internal |  |
| [ChallengeCompleted](../events/C.md#ev-challengecompleted) | client-internal |  |
| [ChallengeFailArea](../events/C.md#ev-challengefailarea) | client-internal |  |
| [ChallengeFailTime](../events/C.md#ev-challengefailtime) | client-internal |  |
| [ChallengeFlashStartLocation](../events/C.md#ev-challengeflashstartlocation) | client-internal |  |
| [ChangeWorld](../events/C.md#ev-changeworld) | traced (direct) | ServerChangeWorld |
| [CharacterCreated](../events/C.md#ev-charactercreated) | traced (direct) | ServerPlayerCreate |
| [CityDirectionMarked](../events/C.md#ev-citydirectionmarked) | client-internal |  |
| [CityDirectionsClose](../events/C.md#ev-citydirectionsclose) | client (NPC interaction) | NPC interaction: CityDirections close |
| [CityDirectionsList](../events/C.md#ev-citydirectionslist) | client-internal |  |
| [ContentFinder_OpenMapToNavPoint](../events/C.md#ev-contentfinder-openmaptonavpoint) | addon (Lua generic event) |  |
| [GenericEvent_QuestTrackerRenumbered](../events/G.md#ev-genericevent-questtrackerrenumbered) | unknown |  |
| [Group_Add](../events/G.md#ev-group-add) | traced (direct) | ServerGroupMemberAdd |
| [Group_Join](../events/G.md#ev-group-join) | traced (direct) | ServerGroupJoin |
| [Group_Left](../events/G.md#ev-group-left) | traced (direct) | ServerGroupLeave, ServerGroupJoin |
| [Group_Remove](../events/G.md#ev-group-remove) | traced (direct) | ServerGroupRemove |
| [Group_UpdatePosition](../events/G.md#ev-group-updateposition) | inferred from naming | ServerGroupPositionUpdate |
| [Group_Updated](../events/G.md#ev-group-updated) | unknown |  |
| [HazardRemoveMinimapUnit](../events/H.md#ev-hazardremoveminimapunit) | traced (direct) | ServerHazardAction, ServerChangeWorld |
| [HazardShowMinimapUnit](../events/H.md#ev-hazardshowminimapunit) | traced (direct) | ServerHazardAction |
| [InterfaceMenuListHasLoaded](../events/I.md#ev-interfacemenulisthasloaded) | addon (Lua generic event) |  |
| [LevelUpUnlock_WorldMapAdventure_Astrovoid](../events/L.md#ev-levelupunlock-worldmapadventure-astrovoid) | unknown |  |
| [LevelUpUnlock_WorldMapAdventure_Galeras](../events/L.md#ev-levelupunlock-worldmapadventure-galeras) | unknown |  |
| [LevelUpUnlock_WorldMapAdventure_Hycrest](../events/L.md#ev-levelupunlock-worldmapadventure-hycrest) | unknown |  |
| [LevelUpUnlock_WorldMapAdventure_Malgrave](../events/L.md#ev-levelupunlock-worldmapadventure-malgrave) | unknown |  |
| [LevelUpUnlock_WorldMapAdventure_NorthernWilds](../events/L.md#ev-levelupunlock-worldmapadventure-northernwilds) | unknown |  |
| [LevelUpUnlock_WorldMapAdventure_Whitevale](../events/L.md#ev-levelupunlock-worldmapadventure-whitevale) | unknown |  |
| [LevelUpUnlock_WorldMapCapital_Illium](../events/L.md#ev-levelupunlock-worldmapcapital-illium) | unknown |  |
| [LevelUpUnlock_WorldMapCapital_Thayd](../events/L.md#ev-levelupunlock-worldmapcapital-thayd) | unknown |  |
| [LevelUpUnlock_WorldMapDungeon_KelVoreth](../events/L.md#ev-levelupunlock-worldmapdungeon-kelvoreth) | unknown |  |
| [LevelUpUnlock_WorldMapDungeon_ProtogamesAcademyDominion](../events/L.md#ev-levelupunlock-worldmapdungeon-protogamesacademydominion) | unknown |  |
| [LevelUpUnlock_WorldMapDungeon_ProtogamesAcademyExile](../events/L.md#ev-levelupunlock-worldmapdungeon-protogamesacademyexile) | unknown |  |
| [LevelUpUnlock_WorldMapDungeon_Skullcano](../events/L.md#ev-levelupunlock-worldmapdungeon-skullcano) | unknown |  |
| [LevelUpUnlock_WorldMapDungeon_Stormtalon](../events/L.md#ev-levelupunlock-worldmapdungeon-stormtalon) | unknown |  |
| [LevelUpUnlock_WorldMapDungeon_SwordMaiden](../events/L.md#ev-levelupunlock-worldmapdungeon-swordmaiden) | unknown |  |
| [LevelUpUnlock_WorldMapDungeon_UltimateProtogames](../events/L.md#ev-levelupunlock-worldmapdungeon-ultimateprotogames) | unknown |  |
| [LevelUpUnlock_WorldMapNewZone_Algoroc](../events/L.md#ev-levelupunlock-worldmapnewzone-algoroc) | unknown |  |
| [LevelUpUnlock_WorldMapNewZone_Auroria](../events/L.md#ev-levelupunlock-worldmapnewzone-auroria) | unknown |  |
| [LevelUpUnlock_WorldMapNewZone_Celestion](../events/L.md#ev-levelupunlock-worldmapnewzone-celestion) | unknown |  |
| [LevelUpUnlock_WorldMapNewZone_CrimsonIsle](../events/L.md#ev-levelupunlock-worldmapnewzone-crimsonisle) | unknown |  |
| [LevelUpUnlock_WorldMapNewZone_Deradune](../events/L.md#ev-levelupunlock-worldmapnewzone-deradune) | unknown |  |
| [LevelUpUnlock_WorldMapNewZone_Ellevar](../events/L.md#ev-levelupunlock-worldmapnewzone-ellevar) | unknown |  |
| [LevelUpUnlock_WorldMapNewZone_EverstarGrove](../events/L.md#ev-levelupunlock-worldmapnewzone-everstargrove) | unknown |  |
| [LevelUpUnlock_WorldMapNewZone_Farside](../events/L.md#ev-levelupunlock-worldmapnewzone-farside) | unknown |  |
| [LevelUpUnlock_WorldMapNewZone_Galeras](../events/L.md#ev-levelupunlock-worldmapnewzone-galeras) | unknown |  |
| [LevelUpUnlock_WorldMapNewZone_Grimvault](../events/L.md#ev-levelupunlock-worldmapnewzone-grimvault) | unknown |  |
| [LevelUpUnlock_WorldMapNewZone_LevianBay](../events/L.md#ev-levelupunlock-worldmapnewzone-levianbay) | unknown |  |
| [LevelUpUnlock_WorldMapNewZone_Malgrave](../events/L.md#ev-levelupunlock-worldmapnewzone-malgrave) | unknown |  |
| [LevelUpUnlock_WorldMapNewZone_NorthernWilds](../events/L.md#ev-levelupunlock-worldmapnewzone-northernwilds) | unknown |  |
| [LevelUpUnlock_WorldMapNewZone_Whitevale](../events/L.md#ev-levelupunlock-worldmapnewzone-whitevale) | unknown |  |
| [LevelUpUnlock_WorldMapNewZone_Wilderrun](../events/L.md#ev-levelupunlock-worldmapnewzone-wilderrun) | unknown |  |
| [MapPulseTimer](../events/M.md#ev-mappulsetimer) | unknown |  |
| [MapTrackedUnitDisable](../events/M.md#ev-maptrackedunitdisable) | traced (direct) | ServerMapTrackedUnitDisable |
| [MapTrackedUnitUpdate](../events/M.md#ev-maptrackedunitupdate) | traced (indirect) | ServerMapTrackedUnitUpdate |
| [NavPointCleared](../events/N.md#ev-navpointcleared) | client-internal |  |
| [NavPointSet](../events/N.md#ev-navpointset) | client-internal |  |
| [OptionsUpdated_QuestTracker](../events/O.md#ev-optionsupdated-questtracker) | addon (Lua generic event) |  |
| [PlayerLevelChange](../events/P.md#ev-playerlevelchange) | traced (direct) | ServerEntityStatUpdateFloat, ServerEntityStatUpdateInteger |
| [PlayerPathExplorerPowerMapFailed](../events/P.md#ev-playerpathexplorerpowermapfailed) | traced (direct) | ServerPathExplorerPowerMapFailed |
| [PlayerPathExplorerPowerMapStarted](../events/P.md#ev-playerpathexplorerpowermapstarted) | traced (direct) | ServerPathExplorerPowerMapStarted |
| [PlayerPathMissionActivate](../events/P.md#ev-playerpathmissionactivate) | inferred from naming | ServerPathMissionActivate |
| [PlayerPathMissionComplete](../events/P.md#ev-playerpathmissioncomplete) | client-internal |  |
| [PlayerPathMissionDeactivate](../events/P.md#ev-playerpathmissiondeactivate) | unknown |  |
| [PlayerPathMissionUpdate](../events/P.md#ev-playerpathmissionupdate) | traced (direct) | ServerQuestSpellShortcut, ServerPathSoldierHoldoutEnd, ServerPathMissionActivate |
| [PublicEventCleared](../events/P.md#ev-publiceventcleared) | client-internal |  |
| [PublicEventEnd](../events/P.md#ev-publiceventend) | inferred from naming | ServerPublicEventEnd |
| [PublicEventLeave](../events/P.md#ev-publiceventleave) | inferred from naming | ServerPublicEventLeave |
| [PublicEventLocationAdded](../events/P.md#ev-publiceventlocationadded) | client-internal |  |
| [PublicEventLocationRemoved](../events/P.md#ev-publiceventlocationremoved) | client-internal |  |
| [PublicEventObjectiveLocationAdded](../events/P.md#ev-publiceventobjectivelocationadded) | client-internal |  |
| [PublicEventObjectiveLocationRemoved](../events/P.md#ev-publiceventobjectivelocationremoved) | client-internal |  |
| [PublicEventObjectiveUpdate](../events/P.md#ev-publiceventobjectiveupdate) | inferred from naming | ServerPublicEventObjectiveUpdate |
| [PublicEventStart](../events/P.md#ev-publiceventstart) | inferred from naming | ServerPublicEventStart |
| [QuestHighlightChanged](../events/Q.md#ev-questhighlightchanged) | client-internal |  |
| [QuestObjectiveUpdated](../events/Q.md#ev-questobjectiveupdated) | traced (indirect) | ServerQuestSpellShortcut, ServerQuestObjectiveUpdate |
| [QuestStateChanged](../events/Q.md#ev-queststatechanged) | traced (indirect) | ServerQuestSpellShortcut, ServerQuestStateChange |
| [RewardTrackActive](../events/R.md#ev-rewardtrackactive) | traced (direct) | ServerRewardTrackUpdate |
| [RewardTrackUpdated](../events/R.md#ev-rewardtrackupdated) | traced (indirect) | ServerRewardTrackUpdate |
| [SetNavPointFailed](../events/S.md#ev-setnavpointfailed) | client-internal |  |
| [ShowLocOnWorldMap](../events/S.md#ev-showloconworldmap) | client-internal |  |
| [SubZoneChanged](../events/S.md#ev-subzonechanged) | client-internal |  |
| [ToggleGhostModeMap](../events/T.md#ev-toggleghostmodemap) | client-internal |  |
| [ToggleZoneMap](../events/T.md#ev-togglezonemap) | client-internal |  |
| [UI_LevelChanged](../events/U.md#ev-ui-levelchanged) | traced (indirect) | ServerEntityStatUpdateFloat, ServerEntityStatUpdateInteger |
| [UnitActivationTypeChanged](../events/U.md#ev-unitactivationtypechanged) | traced (indirect) | ServerEntityHealthUpdate |
| [UnitCreated](../events/U.md#ev-unitcreated) | client-internal |  |
| [UnitDestroyed](../events/U.md#ev-unitdestroyed) | traced (direct) | ServerLootGrant, ServerChangeWorld, ServerEntityDestroy |
| [UnitMiniMapMarkerChanged](../events/U.md#ev-unitminimapmarkerchanged) | traced (direct) | Msg_0x88A, Msg_0x8AC |
| [WindowManagementReady](../events/W.md#ev-windowmanagementready) | addon (Lua generic event) |  |
| [ZoneMapPlayerIndicatorUpdated](../events/Z.md#ev-zonemapplayerindicatorupdated) | client-internal |  |
| [ZoneMapUpdateHexGroup](../events/Z.md#ev-zonemapupdatehexgroup) | traced (direct) | ServerMapUpdateHexGroup |
| [ZoneMapWindowModeChange](../events/Z.md#ev-zonemapwindowmodechange) | client-internal |  |
| [ZoneMap_OpenMapToPublicEvent](../events/Z.md#ev-zonemap-openmaptopublicevent) | addon (Lua generic event) |  |
| [ZoneMap_OpenMapToQuest](../events/Z.md#ev-zonemap-openmaptoquest) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[GenericEvent_CloseZoneCompletion](../events/G.md#ev-genericevent-closezonecompletion), [GenericEvent_OpenZoneCompletion](../events/G.md#ev-genericevent-openzonecompletion), [GenericEvent_SystemChannelMessage](../events/G.md#ev-genericevent-systemchannelmessage), [GenericEvent_ZoneMap_SetMapCompletionShown](../events/G.md#ev-genericevent-zonemap-setmapcompletionshown), [GenericEvent_ZoneMap_ZoneChanged](../events/G.md#ev-genericevent-zonemap-zonechanged), [GenericEvent_ZoneMap_ZoomLevelChanged](../events/G.md#ev-genericevent-zonemap-zoomlevelchanged), [InterfaceMenuList_NewAddOn](../events/I.md#ev-interfacemenulist-newaddon), [InvokeTaxiWindow](../events/I.md#ev-invoketaxiwindow), [MapGhostMode](../events/M.md#ev-mapghostmode), [ToggleZoneMap](../events/T.md#ev-togglezonemap), [WindowManagementAdd](../events/W.md#ev-windowmanagementadd), [WindowManagementRegister](../events/W.md#ev-windowmanagementregister), [ZoneMap_TimeOutCityDirectionEvent](../events/Z.md#ev-zonemap-timeoutcitydirectionevent)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [CreateTimer](../libraries/Apollo.md#fn-createtimer) | 6 |  |
| [Apollo](../libraries/Apollo.md) | [GetConsoleVariable](../libraries/Apollo.md#fn-getconsolevariable) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 113 |  |
| [Apollo](../libraries/Apollo.md) | [IsShiftKeyDown](../libraries/Apollo.md#fn-isshiftkeydown) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 14 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 96 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterTimerHandler](../libraries/Apollo.md#fn-registertimerhandler) | 5 |  |
| [Apollo](../libraries/Apollo.md) | [RemoveEventHandler](../libraries/Apollo.md#fn-removeeventhandler) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [SetConsoleVariable](../libraries/Apollo.md#fn-setconsolevariable) | 10 |  |
| [Apollo](../libraries/Apollo.md) | [StartTimer](../libraries/Apollo.md#fn-starttimer) | 5 |  |
| [Apollo](../libraries/Apollo.md) | [StopTimer](../libraries/Apollo.md#fn-stoptimer) | 13 |  |
| [Apollo](../libraries/Apollo.md) | [StringLength](../libraries/Apollo.md#fn-stringlength) | 1 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 12 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Create](../libraries/ApolloTimer.md#fn-create) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Start](../libraries/ApolloTimer.md#m-start) | 5 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Stop](../libraries/ApolloTimer.md#m-stop) | 2 |  |
| [Button](../libraries/Button.md) | [AttachWindow](../libraries/Button.md#m-attachwindow) | 4 |  |
| [Button](../libraries/Button.md) | [IsChecked](../libraries/Button.md#m-ischecked) | 4 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 12 |  |
| [CColor](../libraries/CColor.md) | [new](../libraries/CColor.md#fn-new) | 50 |  |
| [Challenges](../libraries/Challenges.md) | [IsActivated](../libraries/Challenges.md#m-isactivated) | 1 |  |
| [Challenges](../libraries/Challenges.md) | [is](../libraries/Challenges.md#fn-is) | 1 |  |
| [ChallengesLib](../libraries/ChallengesLib.md) | [GetActiveChallengeList](../libraries/ChallengesLib.md#fn-getactivechallengelist) | 1 |  |
| [ChatSystemLib](../libraries/ChatSystemLib.md) | [PostOnChannel](../libraries/ChatSystemLib.md#fn-postonchannel) | 1 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [SetItem](../libraries/CostumeWindow.md#m-setitem) | 1 |  |
| [Episode](../libraries/Episode.md) | [GetTrackedQuests](../libraries/Episode.md#m-gettrackedquests) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [CanSetNavPoint](../libraries/GameLib.md#fn-cansetnavpoint) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [ClearNavPoint](../libraries/GameLib.md#fn-clearnavpoint) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetCurrentZoneMap](../libraries/GameLib.md#fn-getcurrentzonemap) | 11 |  |
| [GameLib](../libraries/GameLib.md) | [GetLevelUpUnlock](../libraries/GameLib.md#fn-getlevelupunlock) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetNavPoint](../libraries/GameLib.md#fn-getnavpoint) | 3 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerLevel](../libraries/GameLib.md#fn-getplayerlevel) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerUnit](../libraries/GameLib.md#fn-getplayerunit) | 4 |  |
| [GameLib](../libraries/GameLib.md) | [GetZoneMap](../libraries/GameLib.md#fn-getzonemap) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [IsNavPointSet](../libraries/GameLib.md#fn-isnavpointset) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [IsTutorialZone](../libraries/GameLib.md#fn-istutorialzone) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [MarkCityDirection](../libraries/GameLib.md#fn-markcitydirection) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [SetNavPoint](../libraries/GameLib.md#fn-setnavpoint) | 1 |  |
| [Global](../libraries/Global.md) | [Event_CancelCityDirections](../libraries/Global.md#fn-event-cancelcitydirections) | 1 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 17 |  |
| [Global](../libraries/Global.md) | [GetMapTrackedUnitData](../libraries/Global.md#fn-getmaptrackedunitdata) | 1 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 26 |  |
| [GroupLib](../libraries/GroupLib.md) | [GetGroupMember](../libraries/GroupLib.md#fn-getgroupmember) | 6 |  |
| [GroupLib](../libraries/GroupLib.md) | [GetMemberCount](../libraries/GroupLib.md#fn-getmembercount) | 7 |  |
| [GroupLib](../libraries/GroupLib.md) | [GetUnitForGroupMember](../libraries/GroupLib.md#fn-getunitforgroupmember) | 7 |  |
| [HexGroups](../libraries/HexGroups.md) | [GetHexes](../libraries/HexGroups.md#m-gethexes) | 1 |  |
| [HexGroups](../libraries/HexGroups.md) | [is](../libraries/HexGroups.md#fn-is) | 1 |  |
| [Item](../libraries/Item.md) | [GetEquippedItemForItemType](../libraries/Item.md#fn-getequippeditemforitemtype) | 1 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetAML](../libraries/MLWindow.md#m-setaml) | 4 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetHeightToContentHeight](../libraries/MLWindow.md#m-setheighttocontentheight) | 4 |  |
| [PathEpisode](../libraries/PathEpisode.md) | [GetMissions](../libraries/PathEpisode.md#m-getmissions) | 2 |  |
| [PathMission](../libraries/PathMission.md) | [GetMissionState](../libraries/PathMission.md#m-getmissionstate) | 1 |  |
| [PlayerPathLib](../libraries/PlayerPathLib.md) | [GetCurrentEpisode](../libraries/PlayerPathLib.md#fn-getcurrentepisode) | 2 |  |
| [PlayerPathLib](../libraries/PlayerPathLib.md) | [GetPlayerPathType](../libraries/PlayerPathLib.md#fn-getplayerpathtype) | 2 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetMax](../libraries/ProgressBar.md#m-setmax) | 1 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetProgress](../libraries/ProgressBar.md#m-setprogress) | 1 |  |
| [PublicEvent](../libraries/PublicEvent.md) | [GetObjectives](../libraries/PublicEvent.md#m-getobjectives) | 3 |  |
| [PublicEvent](../libraries/PublicEvent.md) | [is](../libraries/PublicEvent.md#fn-is) | 3 |  |
| [PublicEventObjective](../libraries/PublicEventObjective.md) | [GetStatus](../libraries/PublicEventObjective.md#m-getstatus) | 1 |  |
| [PublicEventObjective](../libraries/PublicEventObjective.md) | [is](../libraries/PublicEventObjective.md#fn-is) | 4 |  |
| [PublicEventsLib](../libraries/PublicEventsLib.md) | [GetActivePublicEventList](../libraries/PublicEventsLib.md#fn-getactivepubliceventlist) | 2 |  |
| [Quest](../libraries/Quest.md) | [CanCompleteObjective](../libraries/Quest.md#m-cancompleteobjective) | 1 |  |
| [Quest](../libraries/Quest.md) | [GetColoredDifficulty](../libraries/Quest.md#m-getcoloreddifficulty) | 1 |  |
| [Quest](../libraries/Quest.md) | [GetVisibleObjectiveData](../libraries/Quest.md#m-getvisibleobjectivedata) | 1 |  |
| [Quest](../libraries/Quest.md) | [IsActiveQuest](../libraries/Quest.md#m-isactivequest) | 1 |  |
| [Quest](../libraries/Quest.md) | [IsObjectiveTimed](../libraries/Quest.md#m-isobjectivetimed) | 1 |  |
| [Quest](../libraries/Quest.md) | [SetActiveQuest](../libraries/Quest.md#m-setactivequest) | 1 |  |
| [Quest](../libraries/Quest.md) | [ToggleActiveQuest](../libraries/Quest.md#m-toggleactivequest) | 2 |  |
| [QuestLib](../libraries/QuestLib.md) | [GetTrackedEpisodes](../libraries/QuestLib.md#fn-gettrackedepisodes) | 2 |  |
| [RewardTrack](../libraries/RewardTrack.md) | [ClaimRewardPoint](../libraries/RewardTrack.md#m-claimrewardpoint) | 1 | ClientRewardTrackClaimRewardPoint |
| [RewardTrack](../libraries/RewardTrack.md) | [GetAllRewards](../libraries/RewardTrack.md#m-getallrewards) | 2 |  |
| [RewardTrack](../libraries/RewardTrack.md) | [GetRewardPointsEarned](../libraries/RewardTrack.md#m-getrewardpointsearned) | 1 |  |
| [Sound](../libraries/Sound.md) | [Play](../libraries/Sound.md#fn-play) | 1 |  |
| [Tooltip](../libraries/Tooltip.md) | [GetItemTooltipForm](../libraries/Tooltip.md#fn-getitemtooltipform) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetActivationState](../libraries/Unit.md#m-getactivationstate) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetDispositionTo](../libraries/Unit.md#m-getdispositionto) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetMiniMapMarkers](../libraries/Unit.md#m-getminimapmarkers) | 1 |  |
| [Unit](../libraries/Unit.md) | [IsInYourGroup](../libraries/Unit.md#m-isinyourgroup) | 1 |  |
| [Unit](../libraries/Unit.md) | [IsVisibleOnCurrentZoneMinimap](../libraries/Unit.md#m-isvisibleoncurrentzoneminimap) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 9 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 5 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 4 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 6 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 12 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 176 |  |
| [Window](../libraries/Window.md) | [FindChildByUserData](../libraries/Window.md#m-findchildbyuserdata) | 2 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 10 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 1 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 26 |  |
| [Window](../libraries/Window.md) | [GetHeight](../libraries/Window.md#m-getheight) | 3 |  |
| [Window](../libraries/Window.md) | [GetId](../libraries/Window.md#m-getid) | 38 |  |
| [Window](../libraries/Window.md) | [GetMouse](../libraries/Window.md#m-getmouse) | 1 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 12 |  |
| [Window](../libraries/Window.md) | [GetOriginalLocation](../libraries/Window.md#m-getoriginallocation) | 3 |  |
| [Window](../libraries/Window.md) | [GetParent](../libraries/Window.md#m-getparent) | 2 |  |
| [Window](../libraries/Window.md) | [GetWidth](../libraries/Window.md#m-getwidth) | 1 |  |
| [Window](../libraries/Window.md) | [GetWindowSubclass](../libraries/Window.md#m-getwindowsubclass) | 1 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 2 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 2 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 20 |  |
| [Window](../libraries/Window.md) | [IsVisible](../libraries/Window.md#m-isvisible) | 7 |  |
| [Window](../libraries/Window.md) | [Move](../libraries/Window.md#m-move) | 1 |  |
| [Window](../libraries/Window.md) | [RecalculateContentExtents](../libraries/Window.md#m-recalculatecontentextents) | 1 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 11 |  |
| [Window](../libraries/Window.md) | [SetBGColor](../libraries/Window.md#m-setbgcolor) | 12 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 28 |  |
| [Window](../libraries/Window.md) | [SetSizingMinimum](../libraries/Window.md#m-setsizingminimum) | 1 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 4 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 21 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 16 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 4 |  |
| [Window](../libraries/Window.md) | [SetTooltipType](../libraries/Window.md#m-settooltiptype) | 1 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 32 |  |
| [Window](../libraries/Window.md) | [ToFront](../libraries/Window.md#m-tofront) | 3 |  |
| [Window](../libraries/Window.md) | [WindowPointToClientPoint](../libraries/Window.md#m-windowpointtoclientpoint) | 2 |  |
| [WindowLocation](../libraries/WindowLocation.md) | [GetOffsets](../libraries/WindowLocation.md#m-getoffsets) | 3 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |
| [ZoneMapWindow](../libraries/ZoneMapWindow.md) | [AddObjectByWorldLocId](../libraries/ZoneMapWindow.md#m-addobjectbyworldlocid) | 1 |  |
| [ZoneMapWindow](../libraries/ZoneMapWindow.md) | [AddRegion](../libraries/ZoneMapWindow.md#m-addregion) | 9 |  |
| [ZoneMapWindow](../libraries/ZoneMapWindow.md) | [CanZoomZone](../libraries/ZoneMapWindow.md#m-canzoomzone) | 3 |  |
| [ZoneMapWindow](../libraries/ZoneMapWindow.md) | [CenterOnPlayer](../libraries/ZoneMapWindow.md#m-centeronplayer) | 1 |  |
| [ZoneMapWindow](../libraries/ZoneMapWindow.md) | [GetAllNemesisRegionInfo](../libraries/ZoneMapWindow.md#m-getallnemesisregioninfo) | 1 |  |
| [ZoneMapWindow](../libraries/ZoneMapWindow.md) | [GetAllSubZoneInfo](../libraries/ZoneMapWindow.md#m-getallsubzoneinfo) | 1 |  |
| [ZoneMapWindow](../libraries/ZoneMapWindow.md) | [GetContinentInfo](../libraries/ZoneMapWindow.md#m-getcontinentinfo) | 3 |  |
| [ZoneMapWindow](../libraries/ZoneMapWindow.md) | [GetContinentZoneInfo](../libraries/ZoneMapWindow.md#m-getcontinentzoneinfo) | 2 |  |
| [ZoneMapWindow](../libraries/ZoneMapWindow.md) | [GetDisplayMode](../libraries/ZoneMapWindow.md#m-getdisplaymode) | 12 |  |
| [ZoneMapWindow](../libraries/ZoneMapWindow.md) | [GetHexAtPoint](../libraries/ZoneMapWindow.md#m-gethexatpoint) | 1 |  |
| [ZoneMapWindow](../libraries/ZoneMapWindow.md) | [GetHexGroupHexes](../libraries/ZoneMapWindow.md#m-gethexgrouphexes) | 2 |  |
| [ZoneMapWindow](../libraries/ZoneMapWindow.md) | [GetLevelBandRegionInfo](../libraries/ZoneMapWindow.md#m-getlevelbandregioninfo) | 1 |  |
| [ZoneMapWindow](../libraries/ZoneMapWindow.md) | [GetNemesisRegionInfo](../libraries/ZoneMapWindow.md#m-getnemesisregioninfo) | 3 |  |
| [ZoneMapWindow](../libraries/ZoneMapWindow.md) | [GetObjectRadius](../libraries/ZoneMapWindow.md#m-getobjectradius) | 1 |  |
| [ZoneMapWindow](../libraries/ZoneMapWindow.md) | [GetObjectsAt](../libraries/ZoneMapWindow.md#m-getobjectsat) | 2 |  |
| [ZoneMapWindow](../libraries/ZoneMapWindow.md) | [GetRegionsAt](../libraries/ZoneMapWindow.md#m-getregionsat) | 1 |  |
| [ZoneMapWindow](../libraries/ZoneMapWindow.md) | [GetWorldLocAtPoint](../libraries/ZoneMapWindow.md#m-getworldlocatpoint) | 2 |  |
| [ZoneMapWindow](../libraries/ZoneMapWindow.md) | [HideRegionsByType](../libraries/ZoneMapWindow.md#m-hideregionsbytype) | 5 |  |
| [ZoneMapWindow](../libraries/ZoneMapWindow.md) | [HighlightRegionsByType](../libraries/ZoneMapWindow.md#m-highlightregionsbytype) | 2 |  |
| [ZoneMapWindow](../libraries/ZoneMapWindow.md) | [HighlightRegionsByUserData](../libraries/ZoneMapWindow.md#m-highlightregionsbyuserdata) | 7 |  |
| [ZoneMapWindow](../libraries/ZoneMapWindow.md) | [IsShowPlayerOn](../libraries/ZoneMapWindow.md#m-isshowplayeron) | 1 |  |
| [ZoneMapWindow](../libraries/ZoneMapWindow.md) | [IsShowingGhostWindow](../libraries/ZoneMapWindow.md#m-isshowingghostwindow) | 1 |  |
| [ZoneMapWindow](../libraries/ZoneMapWindow.md) | [RemoveRegionByType](../libraries/ZoneMapWindow.md#m-removeregionbytype) | 6 |  |
| [ZoneMapWindow](../libraries/ZoneMapWindow.md) | [RemoveRegionByUserData](../libraries/ZoneMapWindow.md#m-removeregionbyuserdata) | 7 |  |
| [ZoneMapWindow](../libraries/ZoneMapWindow.md) | [SetActiveHexEdgeSprite](../libraries/ZoneMapWindow.md#m-setactivehexedgesprite) | 1 |  |
| [ZoneMapWindow](../libraries/ZoneMapWindow.md) | [SetActiveHexSprite](../libraries/ZoneMapWindow.md#m-setactivehexsprite) | 1 |  |
| [ZoneMapWindow](../libraries/ZoneMapWindow.md) | [SetDisplayMode](../libraries/ZoneMapWindow.md#m-setdisplaymode) | 18 |  |
| [ZoneMapWindow](../libraries/ZoneMapWindow.md) | [SetGhostWindow](../libraries/ZoneMapWindow.md#m-setghostwindow) | 5 |  |
| [ZoneMapWindow](../libraries/ZoneMapWindow.md) | [SetInactiveHexEdgeSprite](../libraries/ZoneMapWindow.md#m-setinactivehexedgesprite) | 1 |  |
| [ZoneMapWindow](../libraries/ZoneMapWindow.md) | [SetInactiveHexSprite](../libraries/ZoneMapWindow.md#m-setinactivehexsprite) | 1 |  |
| [ZoneMapWindow](../libraries/ZoneMapWindow.md) | [SetLabelTextColor](../libraries/ZoneMapWindow.md#m-setlabeltextcolor) | 1 |  |
| [ZoneMapWindow](../libraries/ZoneMapWindow.md) | [SetMinDisplayMode](../libraries/ZoneMapWindow.md#m-setmindisplaymode) | 10 |  |
| [ZoneMapWindow](../libraries/ZoneMapWindow.md) | [SetObjectRadius](../libraries/ZoneMapWindow.md#m-setobjectradius) | 1 |  |
| [ZoneMapWindow](../libraries/ZoneMapWindow.md) | [SetObjectsVisibility](../libraries/ZoneMapWindow.md#m-setobjectsvisibility) | 5 |  |
| [ZoneMapWindow](../libraries/ZoneMapWindow.md) | [SetOverlayTypeInfo](../libraries/ZoneMapWindow.md#m-setoverlaytypeinfo) | 4 |  |
| [ZoneMapWindow](../libraries/ZoneMapWindow.md) | [SetPlayerArrowSprite](../libraries/ZoneMapWindow.md#m-setplayerarrowsprite) | 1 |  |
| [ZoneMapWindow](../libraries/ZoneMapWindow.md) | [ShowLevelBandLabels](../libraries/ZoneMapWindow.md#m-showlevelbandlabels) | 2 |  |
| [ZoneMapWindow](../libraries/ZoneMapWindow.md) | [ShowRegionsByType](../libraries/ZoneMapWindow.md#m-showregionsbytype) | 5 |  |
| [ZoneMapWindow](../libraries/ZoneMapWindow.md) | [UnhighlightRegionsByUserData](../libraries/ZoneMapWindow.md#m-unhighlightregionsbyuserdata) | 5 |  |

## Window events used in its forms

`ButtonSignal` (21), `MouseEnter` (12), `MouseExit` (12), `ButtonCheck` (7), `ButtonUncheck` (7), `MouseButtonDown` (5), `GenerateTooltip` (2), `WindowClosed` (2), `ZoneMapWindowChange` (1), `MouseMove` (1), `SliderBarChanged` (1), `WindowMove` (1), `WindowKeyEscape` (1)
