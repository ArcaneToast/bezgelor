# Challenges

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Three windows. ChallengeLog is the per-zone challenge list with start/abandon/locate and the zone's Challenge reward track. ChallengeTracker shows challenges in the objective tracker. ChallengeDisplay is the HUD timer/medal pop-up with retry.

*Files:* `ChallengeDisplay.lua`, `ChallengeLog.lua`, `ChallengeLog.xml`, `ChallengeTracker.lua`, `ChallengeTracker.xml`, `toc.xml` · 3431 lines of Lua

## Server-driven state it needs

- ChallengesLib.GetActiveChallengeList(): Challenge objects with GetId, GetType, IsActivated, IsInCooldown, GetTimer, GetDuration, GetCurrentCount/GetTotalCount, GetCurrentTier/GetDisplayTier, GetAllTierCounts, GetCompletionCount/GetCompletionTotal, GetZoneInfo/GetZoneRestrictionInfo
- ChallengesLib.GetTimeRemaining(id, ChallengeTimerFlags_LeftArea), GetRewardTrackInfo() (tFinal.nBronze/nSilver/nGold, tBonuses.fSignature/fLoyalty), GetRewardTrackByZone(zoneId), GetRewardTrackPoints(tier)
- Challenge reward tracks (RewardTrackLib.GetActiveRewardTracks, type Challenge); premium tier and LoyaltyChallengeBonus entitlement
- Events: ChallengeActivate, ChallengeUpdated, ChallengeCompleted, ChallengeAbandon, ChallengeFailTime/FailArea/FailGeneric, ChallengeLeftArea, ChallengeTierAchieved, ChallengeRewardListReady, ChallengeRewardReady, ChallengeTimeUpdated, ChallengeUnlocked, ChallengeShared, ChallengeAreaRestriction, ChallengeCooldownActive, RewardTrackUpdated/Active

## Notable logic

- Start (Log, Display retry, or Tracker right-click) calls ChallengesLib.ShowHintArrow(id) then ActivateChallenge(id) (ClientChallengeChoice per trace). Abandon calls AbandonChallenge(id), also ClientChallengeChoice.
- Startable check is client-side: GetCompletionCount() < GetCompletionTotal() or total == -1, and not IsActivated() and not IsInCooldown(). A 1s timer re-evaluates whether the player is in the start zone.
- ChallengeAreaRestriction(id, header, desc, fDuration) shows a warning for fDuration seconds, using one timer per challenge type ('can only have one active challenge per type').
- ChallengeFail* with GetDisplayTier() > 0 is not treated as a failure (at least one tier was earned).
- ChallengeDisplay shows only challenges with GetTimer() and IsActivated(), and updates every 1s. The success/fail pop-up auto-closes 15s after the last active challenge ends. The whole HUD is hidden while a Soldier holdout path mission is Started.
- Success pop-up shows medal points from GetRewardTrackInfo().tFinal indexed by GetCurrentTier() (1 = Bronze, 2 = Silver, 3 = Gold).
- ChallengeShared opens an accept/reject notice (ignored if one is already open). The 'always reject' checkbox fires ChallengeLog_UpdateShareChallengePreference(AutoReject).
- ChallengeTracker registers ChallengeAreaRestriction to OnChallengeAreaRestriction but defines ChallengeTracker:ChallengeAreaRestriction (name mismatch, handler never runs).

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [AccountEntitlementUpdate](../events/A.md#ev-accountentitlementupdate) | traced (direct) | ServerAccountEntitlements, ServerAccountEntitlement, ServerEntitlement |
| [ChallengeAbandon](../events/C.md#ev-challengeabandon) | client-internal |  |
| [ChallengeActivate](../events/C.md#ev-challengeactivate) | client-internal |  |
| [ChallengeAreaRestriction](../events/C.md#ev-challengearearestriction) | client-internal |  |
| [ChallengeCompleted](../events/C.md#ev-challengecompleted) | client-internal |  |
| [ChallengeCompletedSound](../events/C.md#ev-challengecompletedsound) | client-internal |  |
| [ChallengeCooldownActive](../events/C.md#ev-challengecooldownactive) | client-internal |  |
| [ChallengeFailArea](../events/C.md#ev-challengefailarea) | client-internal |  |
| [ChallengeFailGeneric](../events/C.md#ev-challengefailgeneric) | client-internal |  |
| [ChallengeFailSound](../events/C.md#ev-challengefailsound) | client-internal |  |
| [ChallengeFailTime](../events/C.md#ev-challengefailtime) | client-internal |  |
| [ChallengeLeftArea](../events/C.md#ev-challengeleftarea) | client-internal |  |
| [ChallengeRewardListReady](../events/C.md#ev-challengerewardlistready) | unknown |  |
| [ChallengeRewardReady](../events/C.md#ev-challengerewardready) | unknown |  |
| [ChallengeShared](../events/C.md#ev-challengeshared) | traced (direct) | ServerChallengeShared |
| [ChallengeTierAchieved](../events/C.md#ev-challengetierachieved) | client-internal |  |
| [ChallengeTimeUpdated](../events/C.md#ev-challengetimeupdated) | unknown |  |
| [ChallengeUnlocked](../events/C.md#ev-challengeunlocked) | client-internal |  |
| [ChallengeUpdated](../events/C.md#ev-challengeupdated) | traced (direct) | ServerChallengeUpdate |
| [CharacterEntitlementUpdate](../events/C.md#ev-characterentitlementupdate) | traced (indirect) | ServerEntitlement, ServerPlayerCreate |
| [CodexWindowHasBeenClosed](../events/C.md#ev-codexwindowhasbeenclosed) | addon (Lua generic event) |  |
| [InterfaceMenuListHasLoaded](../events/I.md#ev-interfacemenulisthasloaded) | addon (Lua generic event) |  |
| [ObjectiveTrackerLoaded](../events/O.md#ev-objectivetrackerloaded) | addon (Lua generic event) |  |
| [ObjectiveTrackerUpdated](../events/O.md#ev-objectivetrackerupdated) | addon (Lua generic event) |  |
| [PL_TabChanged](../events/P.md#ev-pl-tabchanged) | addon (Lua generic event) |  |
| [PL_ToggleChallengesWindow](../events/P.md#ev-pl-togglechallengeswindow) | addon (Lua generic event) |  |
| [PremiumTierChanged](../events/P.md#ev-premiumtierchanged) | client-internal |  |
| [RewardTrackActive](../events/R.md#ev-rewardtrackactive) | traced (direct) | ServerRewardTrackUpdate |
| [RewardTrackUpdated](../events/R.md#ev-rewardtrackupdated) | traced (indirect) | ServerRewardTrackUpdate |
| [SoldierHoldoutStatus](../events/S.md#ev-soldierholdoutstatus) | traced (direct) | ServerPathSoldierHoldoutStatus |
| [StoreLinksRefresh](../events/S.md#ev-storelinksrefresh) | traced (direct) | ServerStoreFinalise |
| [SubZoneChanged](../events/S.md#ev-subzonechanged) | client-internal |  |
| [ToggleChallengeOptions](../events/T.md#ev-togglechallengeoptions) | unknown |  |
| [ToggleShowChallenges](../events/T.md#ev-toggleshowchallenges) | unknown |  |
| [Tutorial_RequestUIAnchor](../events/T.md#ev-tutorial-requestuianchor) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[ChallengeLogStartBtn](../events/C.md#ev-challengelogstartbtn), [ChallengeLog_UpdateShareChallengePreference](../events/C.md#ev-challengelog-updatesharechallengepreference), [ChallengesShow_NoHide](../events/C.md#ev-challengesshow-nohide), [InterfaceMenuList_AlertAddOn](../events/I.md#ev-interfacemenulist-alertaddon), [InterfaceMenuList_NewAddOn](../events/I.md#ev-interfacemenulist-newaddon), [ObjectiveTracker_NewAddOn](../events/O.md#ev-objectivetracker-newaddon), [ObjectiveTracker_RequestParent](../events/O.md#ev-objectivetracker-requestparent), [ObjectiveTracker_UpdateAddOn](../events/O.md#ev-objectivetracker-updateaddon), [ShowQuestLog](../events/S.md#ev-showquestlog), [ToggleChallengesWindow](../events/T.md#ev-togglechallengeswindow), [Tutorial_ShowCallout](../events/T.md#ev-tutorial-showcallout)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetEntitlementCount](../libraries/AccountItemLib.md#fn-getentitlementcount) | 1 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetPremiumSystem](../libraries/AccountItemLib.md#fn-getpremiumsystem) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [FormatNumber](../libraries/Apollo.md#fn-formatnumber) | 3 |  |
| [Apollo](../libraries/Apollo.md) | [GetMouse](../libraries/Apollo.md#fn-getmouse) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 58 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 23 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 3 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 53 |  |
| [Apollo](../libraries/Apollo.md) | [RemoveEventHandler](../libraries/Apollo.md#fn-removeeventhandler) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [StringLength](../libraries/Apollo.md#fn-stringlength) | 1 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 10 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Create](../libraries/ApolloTimer.md#fn-create) | 11 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Set](../libraries/ApolloTimer.md#m-set) | 2 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Start](../libraries/ApolloTimer.md#m-start) | 18 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Stop](../libraries/ApolloTimer.md#m-stop) | 18 |  |
| [Button](../libraries/Button.md) | [AttachWindow](../libraries/Button.md#m-attachwindow) | 1 |  |
| [Button](../libraries/Button.md) | [IsChecked](../libraries/Button.md#m-ischecked) | 25 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 23 |  |
| [Challenges](../libraries/Challenges.md) | [GetAllTierCounts](../libraries/Challenges.md#m-getalltiercounts) | 8 |  |
| [Challenges](../libraries/Challenges.md) | [GetCompletionCount](../libraries/Challenges.md#m-getcompletioncount) | 4 |  |
| [Challenges](../libraries/Challenges.md) | [GetCompletionTotal](../libraries/Challenges.md#m-getcompletiontotal) | 2 |  |
| [Challenges](../libraries/Challenges.md) | [GetCurrentCount](../libraries/Challenges.md#m-getcurrentcount) | 2 |  |
| [Challenges](../libraries/Challenges.md) | [GetDisplayTier](../libraries/Challenges.md#m-getdisplaytier) | 2 |  |
| [Challenges](../libraries/Challenges.md) | [GetDuration](../libraries/Challenges.md#m-getduration) | 2 |  |
| [Challenges](../libraries/Challenges.md) | [GetRewardTrack](../libraries/Challenges.md#m-getrewardtrack) | 1 |  |
| [Challenges](../libraries/Challenges.md) | [GetStartLocationRestrictionId](../libraries/Challenges.md#m-getstartlocationrestrictionid) | 1 |  |
| [Challenges](../libraries/Challenges.md) | [GetTimer](../libraries/Challenges.md#m-gettimer) | 15 |  |
| [Challenges](../libraries/Challenges.md) | [GetTotalCount](../libraries/Challenges.md#m-gettotalcount) | 2 |  |
| [Challenges](../libraries/Challenges.md) | [GetZoneRestrictionInfo](../libraries/Challenges.md#m-getzonerestrictioninfo) | 7 |  |
| [Challenges](../libraries/Challenges.md) | [IsActivated](../libraries/Challenges.md#m-isactivated) | 18 |  |
| [Challenges](../libraries/Challenges.md) | [IsInCooldown](../libraries/Challenges.md#m-isincooldown) | 9 |  |
| [Challenges](../libraries/Challenges.md) | [IsTimeTiered](../libraries/Challenges.md#m-istimetiered) | 3 |  |
| [ChallengesLib](../libraries/ChallengesLib.md) | [AbandonChallenge](../libraries/ChallengesLib.md#fn-abandonchallenge) | 3 | ClientChallengeChoice |
| [ChallengesLib](../libraries/ChallengesLib.md) | [AcceptSharedChallenge](../libraries/ChallengesLib.md#fn-acceptsharedchallenge) | 1 | ClientChallengeChoice |
| [ChallengesLib](../libraries/ChallengesLib.md) | [ActivateChallenge](../libraries/ChallengesLib.md#fn-activatechallenge) | 3 | ClientChallengeChoice |
| [ChallengesLib](../libraries/ChallengesLib.md) | [GetActiveChallengeList](../libraries/ChallengesLib.md#fn-getactivechallengelist) | 7 |  |
| [ChallengesLib](../libraries/ChallengesLib.md) | [GetRewardTrackByZone](../libraries/ChallengesLib.md#fn-getrewardtrackbyzone) | 1 |  |
| [ChallengesLib](../libraries/ChallengesLib.md) | [GetRewardTrackInfo](../libraries/ChallengesLib.md#fn-getrewardtrackinfo) | 2 |  |
| [ChallengesLib](../libraries/ChallengesLib.md) | [GetRewardTrackPoints](../libraries/ChallengesLib.md#fn-getrewardtrackpoints) | 3 |  |
| [ChallengesLib](../libraries/ChallengesLib.md) | [GetTimeRemaining](../libraries/ChallengesLib.md#fn-gettimeremaining) | 1 |  |
| [ChallengesLib](../libraries/ChallengesLib.md) | [RejectSharedChallenge](../libraries/ChallengesLib.md#fn-rejectsharedchallenge) | 1 | ClientChallengeChoice |
| [ChallengesLib](../libraries/ChallengesLib.md) | [ShowHintArrow](../libraries/ChallengesLib.md#fn-showhintarrow) | 5 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [SetItem](../libraries/CostumeWindow.md#m-setitem) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [GetCurrentZoneId](../libraries/GameLib.md#fn-getcurrentzoneid) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [GetInteractHintArrowObject](../libraries/GameLib.md#fn-getinteracthintarrowobject) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetKeyBinding](../libraries/GameLib.md#fn-getkeybinding) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerUnit](../libraries/GameLib.md#fn-getplayerunit) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [IsInLocation](../libraries/GameLib.md#fn-isinlocation) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [IsInWorldZone](../libraries/GameLib.md#fn-isinworldzone) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [IsZoneInZone](../libraries/GameLib.md#fn-iszoneinzone) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [SetInteractHintArrowObject](../libraries/GameLib.md#fn-setinteracthintarrowobject) | 1 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 12 |  |
| [Global](../libraries/Global.md) | [Event_ShowTutorial](../libraries/Global.md#fn-event-showtutorial) | 1 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 22 |  |
| [Item](../libraries/Item.md) | [CanEquip](../libraries/Item.md#fn-canequip) | 2 |  |
| [Item](../libraries/Item.md) | [GetEquippedItemForItemType](../libraries/Item.md#fn-getequippeditemforitemtype) | 1 |  |
| [Item](../libraries/Item.md) | [IsEquippable](../libraries/Item.md#fn-isequippable) | 2 |  |
| [MLWindow](../libraries/MLWindow.md) | [GetContentSize](../libraries/MLWindow.md#m-getcontentsize) | 3 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetAML](../libraries/MLWindow.md#m-setaml) | 7 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetHeightToContentHeight](../libraries/MLWindow.md#m-setheighttocontentheight) | 4 |  |
| [Money](../libraries/Money.md) | [GetMoneyString](../libraries/Money.md#m-getmoneystring) | 2 |  |
| [PathEpisode](../libraries/PathEpisode.md) | [GetMissions](../libraries/PathEpisode.md#m-getmissions) | 1 |  |
| [PathMission](../libraries/PathMission.md) | [GetMissionState](../libraries/PathMission.md#m-getmissionstate) | 1 |  |
| [PathMission](../libraries/PathMission.md) | [GetSoldierHoldout](../libraries/PathMission.md#m-getsoldierholdout) | 1 |  |
| [PlayerPathLib](../libraries/PlayerPathLib.md) | [GetCurrentEpisode](../libraries/PlayerPathLib.md#fn-getcurrentepisode) | 1 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetEmptySprite](../libraries/ProgressBar.md#m-setemptysprite) | 2 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetFillSprite](../libraries/ProgressBar.md#m-setfillsprite) | 1 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetFullSprite](../libraries/ProgressBar.md#m-setfullsprite) | 2 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetMax](../libraries/ProgressBar.md#m-setmax) | 3 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetProgress](../libraries/ProgressBar.md#m-setprogress) | 4 |  |
| [RewardTrack](../libraries/RewardTrack.md) | [ClaimRewardPoint](../libraries/RewardTrack.md#m-claimrewardpoint) | 1 | ClientRewardTrackClaimRewardPoint |
| [RewardTrack](../libraries/RewardTrack.md) | [GetAllRewards](../libraries/RewardTrack.md#m-getallrewards) | 2 |  |
| [RewardTrack](../libraries/RewardTrack.md) | [GetNumRewards](../libraries/RewardTrack.md#m-getnumrewards) | 1 |  |
| [RewardTrack](../libraries/RewardTrack.md) | [GetRewardPointsEarned](../libraries/RewardTrack.md#m-getrewardpointsearned) | 3 |  |
| [RewardTrackLib](../libraries/RewardTrackLib.md) | [GetActiveRewardTracks](../libraries/RewardTrackLib.md#fn-getactiverewardtracks) | 1 |  |
| [Sound](../libraries/Sound.md) | [Play](../libraries/Sound.md#fn-play) | 12 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [IsLinkValid](../libraries/StorefrontLib.md#fn-islinkvalid) | 1 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [OpenLink](../libraries/StorefrontLib.md#fn-openlink) | 1 |  |
| [Tooltip](../libraries/Tooltip.md) | [GetItemTooltipForm](../libraries/Tooltip.md#fn-getitemtooltipform) | 1 |  |
| [Tooltip](../libraries/Tooltip.md) | [GetSignatureTooltipForm](../libraries/Tooltip.md#fn-getsignaturetooltipform) | 1 |  |
| [Tooltip](../libraries/Tooltip.md) | [GetSpellTooltipForm](../libraries/Tooltip.md#fn-getspelltooltipform) | 1 |  |
| [Window](../libraries/Window.md) | [AddEventHandler](../libraries/Window.md#m-addeventhandler) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenHorz](../libraries/Window.md#m-arrangechildrenhorz) | 4 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 10 |  |
| [Window](../libraries/Window.md) | [ClearFocus](../libraries/Window.md#m-clearfocus) | 1 |  |
| [Window](../libraries/Window.md) | [ContainsMouse](../libraries/Window.md#m-containsmouse) | 5 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 13 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 6 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 14 |  |
| [Window](../libraries/Window.md) | [EnsureChildVisible](../libraries/Window.md#m-ensurechildvisible) | 1 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 247 |  |
| [Window](../libraries/Window.md) | [FindChildByUserData](../libraries/Window.md#m-findchildbyuserdata) | 3 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 11 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 11 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 44 |  |
| [Window](../libraries/Window.md) | [GetHeight](../libraries/Window.md#m-getheight) | 18 |  |
| [Window](../libraries/Window.md) | [GetId](../libraries/Window.md#m-getid) | 36 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 6 |  |
| [Window](../libraries/Window.md) | [GetOriginalLocation](../libraries/Window.md#m-getoriginallocation) | 3 |  |
| [Window](../libraries/Window.md) | [GetParent](../libraries/Window.md#m-getparent) | 6 |  |
| [Window](../libraries/Window.md) | [GetText](../libraries/Window.md#m-gettext) | 8 |  |
| [Window](../libraries/Window.md) | [GetVScrollPos](../libraries/Window.md#m-getvscrollpos) | 2 |  |
| [Window](../libraries/Window.md) | [GetWidth](../libraries/Window.md#m-getwidth) | 4 |  |
| [Window](../libraries/Window.md) | [GetWindowSubclass](../libraries/Window.md#m-getwindowsubclass) | 2 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 1 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 13 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 35 |  |
| [Window](../libraries/Window.md) | [Move](../libraries/Window.md#m-move) | 2 |  |
| [Window](../libraries/Window.md) | [RecalculateContentExtents](../libraries/Window.md#m-recalculatecontentextents) | 1 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 14 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 34 |  |
| [Window](../libraries/Window.md) | [SetName](../libraries/Window.md#m-setname) | 2 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 7 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 39 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 8 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 6 |  |
| [Window](../libraries/Window.md) | [SetTooltipDoc](../libraries/Window.md#m-settooltipdoc) | 1 |  |
| [Window](../libraries/Window.md) | [SetVScrollPos](../libraries/Window.md#m-setvscrollpos) | 3 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 71 |  |
| [WindowLocation](../libraries/WindowLocation.md) | [GetOffsets](../libraries/WindowLocation.md#m-getoffsets) | 3 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 3 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 3 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [new](../libraries/XmlDoc.md#fn-new) | 2 |  |

## Window events used in its forms

`ButtonSignal` (23), `ButtonCheck` (15), `ButtonUncheck` (9), `MouseEnter` (8), `MouseExit` (7), `WindowClosed` (5), `GenerateTooltip` (4), `EditBoxChanged` (3), `ButtonUp` (2), `EditBoxReturn` (1)
