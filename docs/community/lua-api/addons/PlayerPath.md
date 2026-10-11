# PlayerPath

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Path window: path level and XP, episodes and missions, path rewards, and switching or unlocking paths.

*Files:* `PlayerPath.lua`, `PlayerPath.xml`, `toc.xml` · 1177 lines of Lua

## Server-driven state it needs

- PlayerPathLib.GetPlayerPathType, GetPathStatuses, IsPathUnlocked, GetPathLevel/GetPathXP/GetPathXPAtLevel/GetPathLevelData, GetEpisodes, GetCurrentEpisode, GetPathChangeCooldown, GetPathChangeCooldownBypassCost, GetPathUnlockCost
- Events: SetPlayerPath, PlayerPathRefresh, PlayerPathMissionUpdate, UpdatePathXp, PathLevelUp, PathChangeResult, PathUnlockResult

## Notable logic

- Change path uses confirm action ChangePath(ePath). While on cooldown it routes through ServiceTokenConfirmation with the bypass cost.
- Unlock path uses confirm action UnlockPath(ePath) through ServiceTokenConfirmation with GetPathUnlockCost().
- PathChangeResult(nResult) uses GameLib.CodeEnumGenericError. Ok closes the overlay; PathChange_Requested is ignored (pending); other values show an error string.
- The path type is cached at load. A code comment says swapping paths requires a /reloadui for this window.

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [DatachronPanel_PlayerPathShow](../events/D.md#ev-datachronpanel-playerpathshow) | addon (Lua generic event) |  |
| [InterfaceMenuListHasLoaded](../events/I.md#ev-interfacemenulisthasloaded) | addon (Lua generic event) |  |
| [PL_TogglePlayerPath](../events/P.md#ev-pl-toggleplayerpath) | addon (Lua generic event) |  |
| [PathChangeResult](../events/P.md#ev-pathchangeresult) | traced (direct) | ServerPathChangeResult |
| [PathLevelUp](../events/P.md#ev-pathlevelup) | traced (direct) | ServerPathUpdateXP |
| [PathUnlockResult](../events/P.md#ev-pathunlockresult) | inferred from naming | ServerPathUnlockResult |
| [PlayerPathMissionUpdate](../events/P.md#ev-playerpathmissionupdate) | traced (direct) | ServerQuestSpellShortcut, ServerPathSoldierHoldoutEnd, ServerPathMissionActivate |
| [PlayerPathRefresh](../events/P.md#ev-playerpathrefresh) | traced (direct) | ServerPathRefresh, ServerPathSetCurrentEpisode, ServerChangeWorld |
| [ServiceTokenClosed_PlayerPath](../events/S.md#ev-servicetokenclosed-playerpath) | unknown |  |
| [SetPlayerPath](../events/S.md#ev-setplayerpath) | traced (direct) | ServerPathInitialise |
| [UnitEnteredCombat](../events/U.md#ev-unitenteredcombat) | inferred from naming | ServerUnitEnteredCombat |
| [UpdatePathXp](../events/U.md#ev-updatepathxp) | traced (direct) | ServerPathUpdateXP |

## Events it fires (Event_FireGenericEvent)

[GenericEvent_ServiceTokenPrompt](../events/G.md#ev-genericevent-servicetokenprompt), [InterfaceMenuList_NewAddOn](../events/I.md#ev-interfacemenulist-newaddon), [PlayerPathShow_NoHide](../events/P.md#ev-playerpathshow-nohide), [PlayerPath_EpisodeRewardsLootedLog](../events/P.md#ev-playerpath-episoderewardslootedlog), [ToggleCodex](../events/T.md#ev-togglecodex)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [ActionConfirmButton](../libraries/ActionConfirmButton.md) | [SetActionData](../libraries/ActionConfirmButton.md#m-setactiondata) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [CreateTimer](../libraries/Apollo.md#fn-createtimer) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 42 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 7 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 12 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterTimerHandler](../libraries/Apollo.md#fn-registertimerhandler) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [StopTimer](../libraries/Apollo.md#fn-stoptimer) | 1 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 7 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Create](../libraries/ApolloTimer.md#fn-create) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Stop](../libraries/ApolloTimer.md#m-stop) | 1 |  |
| [Button](../libraries/Button.md) | [IsChecked](../libraries/Button.md#m-ischecked) | 4 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 8 |  |
| [CColor](../libraries/CColor.md) | [new](../libraries/CColor.md#fn-new) | 3 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerUnit](../libraries/GameLib.md#fn-getplayerunit) | 1 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 6 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 27 |  |
| [IconButton](../libraries/IconButton.md) | [SetItemInfo](../libraries/IconButton.md#m-setiteminfo) | 1 |  |
| [IconButton](../libraries/IconButton.md) | [SetSpellInfo](../libraries/IconButton.md#m-setspellinfo) | 1 |  |
| [Item](../libraries/Item.md) | [GetEquippedItemForItemType](../libraries/Item.md#fn-getequippeditemforitemtype) | 1 |  |
| [Item](../libraries/Item.md) | [GetItemQuality](../libraries/Item.md#fn-getitemquality) | 1 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetHeightToContentHeight](../libraries/MLWindow.md#m-setheighttocontentheight) | 3 |  |
| [Money](../libraries/Money.md) | [GetMoneyString](../libraries/Money.md#m-getmoneystring) | 1 |  |
| [PathEpisode](../libraries/PathEpisode.md) | [GetMissions](../libraries/PathEpisode.md#m-getmissions) | 2 |  |
| [PathEpisode](../libraries/PathEpisode.md) | [is](../libraries/PathEpisode.md#fn-is) | 1 |  |
| [PathMission](../libraries/PathMission.md) | [GetCompletedString](../libraries/PathMission.md#m-getcompletedstring) | 2 |  |
| [PathMission](../libraries/PathMission.md) | [GetMissionState](../libraries/PathMission.md#m-getmissionstate) | 1 |  |
| [PathMission](../libraries/PathMission.md) | [GetSettlerMayorInfo](../libraries/PathMission.md#m-getsettlermayorinfo) | 1 |  |
| [PathMission](../libraries/PathMission.md) | [GetSettlerSheriffInfo](../libraries/PathMission.md#m-getsettlersheriffinfo) | 1 |  |
| [PathMission](../libraries/PathMission.md) | [GetSoldierHoldout](../libraries/PathMission.md#m-getsoldierholdout) | 2 |  |
| [PathMission](../libraries/PathMission.md) | [GetUnlockString](../libraries/PathMission.md#m-getunlockstring) | 1 |  |
| [PlayerPathLib](../libraries/PlayerPathLib.md) | [GetCurrentEpisode](../libraries/PlayerPathLib.md#fn-getcurrentepisode) | 1 |  |
| [PlayerPathLib](../libraries/PlayerPathLib.md) | [GetEpisodes](../libraries/PlayerPathLib.md#fn-getepisodes) | 1 |  |
| [PlayerPathLib](../libraries/PlayerPathLib.md) | [GetPathChangeCooldown](../libraries/PlayerPathLib.md#fn-getpathchangecooldown) | 3 |  |
| [PlayerPathLib](../libraries/PlayerPathLib.md) | [GetPathChangeCooldownBypassCost](../libraries/PlayerPathLib.md#fn-getpathchangecooldownbypasscost) | 2 |  |
| [PlayerPathLib](../libraries/PlayerPathLib.md) | [GetPathEpisodeForZone](../libraries/PlayerPathLib.md#fn-getpathepisodeforzone) | 1 |  |
| [PlayerPathLib](../libraries/PlayerPathLib.md) | [GetPathLevel](../libraries/PlayerPathLib.md#fn-getpathlevel) | 1 |  |
| [PlayerPathLib](../libraries/PlayerPathLib.md) | [GetPathLevelData](../libraries/PlayerPathLib.md#fn-getpathleveldata) | 1 |  |
| [PlayerPathLib](../libraries/PlayerPathLib.md) | [GetPathStatuses](../libraries/PlayerPathLib.md#fn-getpathstatuses) | 2 |  |
| [PlayerPathLib](../libraries/PlayerPathLib.md) | [GetPathUnlockCost](../libraries/PlayerPathLib.md#fn-getpathunlockcost) | 1 |  |
| [PlayerPathLib](../libraries/PlayerPathLib.md) | [GetPathXP](../libraries/PlayerPathLib.md#fn-getpathxp) | 1 |  |
| [PlayerPathLib](../libraries/PlayerPathLib.md) | [GetPathXPAtLevel](../libraries/PlayerPathLib.md#fn-getpathxpatlevel) | 2 |  |
| [PlayerPathLib](../libraries/PlayerPathLib.md) | [GetPlayerPathType](../libraries/PlayerPathLib.md#fn-getplayerpathtype) | 2 |  |
| [PlayerPathLib](../libraries/PlayerPathLib.md) | [IsPathUnlocked](../libraries/PlayerPathLib.md#fn-ispathunlocked) | 1 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetMax](../libraries/ProgressBar.md#m-setmax) | 1 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetProgress](../libraries/ProgressBar.md#m-setprogress) | 2 |  |
| [SoldierEvent](../libraries/SoldierEvent.md) | [GetMaxTime](../libraries/SoldierEvent.md#m-getmaxtime) | 1 |  |
| [SoldierEvent](../libraries/SoldierEvent.md) | [GetWaveCount](../libraries/SoldierEvent.md#m-getwavecount) | 1 |  |
| [Tooltip](../libraries/Tooltip.md) | [GetItemTooltipForm](../libraries/Tooltip.md#fn-getitemtooltipform) | 1 |  |
| [Tooltip](../libraries/Tooltip.md) | [GetSpellTooltipForm](../libraries/Tooltip.md#fn-getspelltooltipform) | 1 |  |
| [Unit](../libraries/Unit.md) | [IsInCombat](../libraries/Unit.md#m-isincombat) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenTiles](../libraries/Window.md#m-arrangechildrentiles) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 9 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 2 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 6 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 3 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 165 |  |
| [Window](../libraries/Window.md) | [FindChildByUserData](../libraries/Window.md#m-findchildbyuserdata) | 2 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 7 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 7 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 5 |  |
| [Window](../libraries/Window.md) | [GetHeight](../libraries/Window.md#m-getheight) | 3 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 6 |  |
| [Window](../libraries/Window.md) | [GetOriginalLocation](../libraries/Window.md#m-getoriginallocation) | 1 |  |
| [Window](../libraries/Window.md) | [GetParent](../libraries/Window.md#m-getparent) | 1 |  |
| [Window](../libraries/Window.md) | [GetText](../libraries/Window.md#m-gettext) | 2 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 2 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 2 |  |
| [Window](../libraries/Window.md) | [RecalculateContentExtents](../libraries/Window.md#m-recalculatecontentextents) | 1 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 6 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 5 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 9 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 28 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 6 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 10 |  |
| [Window](../libraries/Window.md) | [SetTooltipDoc](../libraries/Window.md#m-settooltipdoc) | 1 |  |
| [Window](../libraries/Window.md) | [SetVScrollPos](../libraries/Window.md#m-setvscrollpos) | 2 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 58 |  |
| [WindowLocation](../libraries/WindowLocation.md) | [GetOffsets](../libraries/WindowLocation.md#m-getoffsets) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [StartTooltip](../libraries/XmlDoc.md#m-starttooltip) | 2 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [new](../libraries/XmlDoc.md#fn-new) | 2 |  |

## Window events used in its forms

`ButtonSignal` (8), `ButtonCheck` (5), `GenerateTooltip` (2), `ButtonUncheck` (1), `MouseButtonDown` (1), `ButtonUp` (1)
