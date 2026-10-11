# MatchMaker

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Three scripts in one addon. MatchMaker.lua is the Content Finder (group finder) window: queue selection, the queue-status window, the 'match found' popup, in-match options and the vote-kick/surrender popups. ConfirmRole.lua is the role-check popup and Duel.lua handles the duel request, countdown and out-of-area warning.

*Files:* `ConfirmRole.lua`, `ConfirmRole.xml`, `Duel.lua`, `Duel.xml`, `MatchMaker.lua`, `MatchMaker.xml`, `toc.xml` · 4648 lines of Lua

## Server-driven state it needs

- Queue state queried through MatchMakingLib.IsQueuedForMatching, MatchMakingLib.GetQueuedEntries([eMatchType]), entry:IsQueued/IsQueuedAsGroup/GetTimeInQueue/GetAverageWaitTime/GetMatchHash
- Pending-match state: MatchingGameLib.IsPendingGame and MatchingGameLib.GetPendingInfo (eMatchType, nAcceptedAllies, nTotalAllies, nAcceptedEnemies, nTotalEnemies)
- Current matching game: MatchingGameLib.GetQueueEntry, IsFinished, IsInGameInstance, IsInPvpGame, CanVoteSurrender, CanLookForReplacements, IsLookingForReplacements, entry:GetRotationRewards().bRewardsLocked
- Queue penalties: MatchMakingLib.GetPenalizedPartyMembers(eMatchType) returns fPenaltyDuration in seconds, arPenalized names and bSelfPenalized
- Role eligibility (MatchMakingLib.GetEligibleRoles), PvP season (GetPvpSeason), ratings (GetPvpRatingByType), and arena/warparty guilds (GuildLib.GetGuilds: GetPvpRatings, GetRanks()[GetMyRank()].bCanQueueTheWarparty)
- Reward rotations: GameLib.GetRewardRotations / GetRewardRotation, filled by GameLib.RequestRewardUpdate
- Duel events: DuelStateChanged, DuelAccepted, DuelLeftArea, DuelCancelWarning

## Notable logic

- OnDocumentReady calls GameLib.RequestRewardUpdate once for every GameLib.CodeEnumRewardRotationContentType (traced: ClientRewardRotationsRequestUpdate). Opening the Featured tab requests again, then reads GameLib.GetRewardRotations straight away and registers no update event. The rotations must therefore already be cached from the load-time requests, or the tab comes up empty.
- On load, if IsQueuedForMatching() or IsPendingGame() is true, it rebuilds the queue window (OnJoinQueue). This lets the queue state survive a UI reload, provided the client still holds it.
- The match list is built client-side from MatchMakingLib.GetMatchMakingEntries(eMatchType, bVeteran, true) and filtered by nMinLevel/nMaxLevel. Arenas and warplots are keyed by nTeamSize. The Lua makes no server request for the list.
- Client-side queue validation: a role is required unless every selected match is solo-only (nTeamSize 1 and not random) or the type is Arena. Rated arena needs an arena-team guild. Warplot needs a warparty whose rank has bCanQueueTheWarparty, unless queuing as mercenary. Each match must also return MatchQueueResult.Success from match:CanQueue / CanQueueAsGroup.
- Both queue buttons are disabled while in an unfinished matching game (GetQueueEntry and not IsFinished). Solo queue is disabled while queued as a group. The group 'leave all' button is enabled only for the leader. Leaving a single group queue needs MatchMakingLib.CanLeaveQueueAsGroup(eMatchType).
- The queue-status window ticks once a second from client-held values (GetTimeInQueue, GetAverageWaitTime). PrimeLevelDungeon and PrimeLevelExpedition show 'Reserving instance' instead of a wait time.
- The match-found popup (JoinGame) uses action-confirm buttons with GameLib.CodeEnumConfirmButtonType.MatchingGameRespondToPending true/false. OnGameReady ignores repeats while the popup is open. The allies/enemies waiting window is shown only after the popup is closed, and it reads GetPendingInfo without a nil check.
- MatchEntered and MatchExited destroy every MatchMaker window (CleanUpAll). ChangeWorld closes the main window. ConfirmRole saves the selected roles at character level, and Duel.lua posts the countdown to ChatChannel_ZonePvP from a local 1-second timer.

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [AchievementGranted](../events/A.md#ev-achievementgranted) | traced (direct) | ServerAchievementInit, ServerAchievementUpdate |
| [ChangeWorld](../events/C.md#ev-changeworld) | traced (direct) | ServerChangeWorld |
| [CharacterCreated](../events/C.md#ev-charactercreated) | traced (direct) | ServerPlayerCreate |
| [DuelAccepted](../events/D.md#ev-duelaccepted) | traced (direct) | ServerDuelCountdown |
| [DuelCancelWarning](../events/D.md#ev-duelcancelwarning) | traced (direct) | ServerDuelCancelWarning |
| [DuelLeftArea](../events/D.md#ev-duelleftarea) | traced (direct) | ServerDuelLeftArea |
| [DuelStateChanged](../events/D.md#ev-duelstatechanged) | traced (direct) | ServerDuelCountdown, ServerDuelStart, ServerDuelResult |
| [Generic_MatchMaker_ToggleCombatRole](../events/G.md#ev-generic-matchmaker-togglecombatrole) | addon (Lua generic event) |  |
| [Group_Add](../events/G.md#ev-group-add) | traced (direct) | ServerGroupMemberAdd |
| [Group_Join](../events/G.md#ev-group-join) | traced (direct) | ServerGroupJoin |
| [Group_Left](../events/G.md#ev-group-left) | traced (direct) | ServerGroupLeave, ServerGroupJoin |
| [Group_Remove](../events/G.md#ev-group-remove) | traced (direct) | ServerGroupRemove |
| [GuildChange](../events/G.md#ev-guildchange) | traced (direct) | ServerGuildRemove, ServerGuildJoin, ServerGuildInit |
| [InterfaceMenuListHasLoaded](../events/I.md#ev-interfacemenulisthasloaded) | addon (Lua generic event) |  |
| [LevelUpUnlock_GroupFinder_General](../events/L.md#ev-levelupunlock-groupfinder-general) | unknown |  |
| [MatchEntered](../events/M.md#ev-matchentered) | traced (direct) | ServerMatchingMatchEntered |
| [MatchExited](../events/M.md#ev-matchexited) | traced (direct) | ServerMatchingMatchExited |
| [MatchLeft](../events/M.md#ev-matchleft) | traced (direct) | ServerMatchingMatchLeft, ServerMatchingQueueResultAnnounce, ServerMatchingQueueStatus |
| [MatchLookingForReplacements](../events/M.md#ev-matchlookingforreplacements) | traced (direct) | ServerMatchingGroupIsQueued |
| [MatchStoppedLookingForReplacements](../events/M.md#ev-matchstoppedlookingforreplacements) | traced (direct) | ServerMatchingLeftQueue |
| [MatchVoteKickBegin](../events/M.md#ev-matchvotekickbegin) | traced (direct) | ServerMatchingMatchVoteKickBegin |
| [MatchVoteKickEnd](../events/M.md#ev-matchvotekickend) | traced (direct) | ServerMatchingMatchVoteKickCancelled, ServerMatchingMatchVoteKickFailed, ServerMatchingMatchVoteKickSucceeded |
| [MatchVoteSurrenderBegin](../events/M.md#ev-matchvotesurrenderbegin) | traced (direct) | ServerMatchingMatchVoteSurrenderBegin |
| [MatchVoteSurrenderEnd](../events/M.md#ev-matchvotesurrenderend) | traced (direct) | ServerMatchingMatchVoteSurrenderFailed |
| [MatchingCancelPendingGame](../events/M.md#ev-matchingcancelpendinggame) | traced (direct) | ServerMatchingMatchReadyCancel, ServerMatchingQueueResultAnnounce |
| [MatchingEligibilityChanged](../events/M.md#ev-matchingeligibilitychanged) | inferred from naming | ServerMatchingEligibilityChanged |
| [MatchingGamePendingUpdate](../events/M.md#ev-matchinggamependingupdate) | traced (direct) | ServerMatchingMatchInProgressReady, ServerMatchingMatchParticipantCountUpdate |
| [MatchingGameReady](../events/M.md#ev-matchinggameready) | traced (direct) | ServerMatchingMatchInProgressReady, ServerMatchingMatchReady |
| [MatchingJoinQueue](../events/M.md#ev-matchingjoinqueue) | traced (direct) | ServerMatchingQueueJoin |
| [MatchingLeaveQueue](../events/M.md#ev-matchingleavequeue) | traced (indirect) | ServerMatchingQueueResultAnnounce, ServerMatchingQueueStatus |
| [MatchingPenaltyUpdated](../events/M.md#ev-matchingpenaltyupdated) | traced (direct) | Msg_0x436, ServerMatchingPenaltyUpdated |
| [MatchingRoleCheckCanceled](../events/M.md#ev-matchingrolecheckcanceled) | traced (direct) | ServerMatchingQueueResultAnnounce |
| [MatchingRoleCheckStarted](../events/M.md#ev-matchingrolecheckstarted) | traced (direct) | ServerMatchingRoleCheckStarted |
| [OpenContentFinderToUnlock](../events/O.md#ev-opencontentfindertounlock) | unknown |  |
| [OpenQueueWindow](../events/O.md#ev-openqueuewindow) | addon (Lua generic event) |  |
| [PlayerLevelChange](../events/P.md#ev-playerlevelchange) | traced (direct) | ServerEntityStatUpdateFloat, ServerEntityStatUpdateInteger |
| [PremiumTierChanged](../events/P.md#ev-premiumtierchanged) | client-internal |  |
| [StoreLinksRefresh](../events/S.md#ev-storelinksrefresh) | traced (direct) | ServerStoreFinalise |
| [SuggestedContent_ShowMatch](../events/S.md#ev-suggestedcontent-showmatch) | addon (Lua generic event) |  |
| [ToggleGroupFinder](../events/T.md#ev-togglegroupfinder) | client-internal |  |
| [Tutorial_RequestUIAnchor](../events/T.md#ev-tutorial-requestuianchor) | addon (Lua generic event) |  |
| [UnitLevelChanged](../events/U.md#ev-unitlevelchanged) | client-internal |  |
| [WindowManagementReady](../events/W.md#ev-windowmanagementready) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[ContentFinder_OpenMapToNavPoint](../events/C.md#ev-contentfinder-openmaptonavpoint), [Event_ShowArenaInfo](../events/E.md#ev-event-showarenainfo), [Event_ShowWarpartyInfo](../events/E.md#ev-event-showwarpartyinfo), [GenericEvent_RegisterArenaTeam](../events/G.md#ev-genericevent-registerarenateam), [GenericEvent_RegisterWarparty](../events/G.md#ev-genericevent-registerwarparty), [Generic_MatchMaker_ToggleCombatRole](../events/G.md#ev-generic-matchmaker-togglecombatrole), [InterfaceMenuList_NewAddOn](../events/I.md#ev-interfacemenulist-newaddon), [LFGWindowHasBeenClosed](../events/L.md#ev-lfgwindowhasbeenclosed), [Tutorial_ShowCallout](../events/T.md#ev-tutorial-showcallout), [WindowManagementAdd](../events/W.md#ev-windowmanagementadd), [WindowManagementRegister](../events/W.md#ev-windowmanagementregister), [WindowManagementRemove](../events/W.md#ev-windowmanagementremove), [ZoneMap_OpenMapToPublicEvent](../events/Z.md#ev-zonemap-openmaptopublicevent)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetPremiumSystem](../libraries/AccountItemLib.md#fn-getpremiumsystem) | 1 |  |
| [AchievementsLib](../libraries/AchievementsLib.md) | [GetAchievementsForCategory](../libraries/AchievementsLib.md#fn-getachievementsforcategory) | 1 |  |
| [AchievementsLib](../libraries/AchievementsLib.md) | [GetCategoryForMatchingGame](../libraries/AchievementsLib.md#fn-getcategoryformatchinggame) | 1 |  |
| [ActionConfirmButton](../libraries/ActionConfirmButton.md) | [SetActionData](../libraries/ActionConfirmButton.md#m-setactiondata) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [FormatNumber](../libraries/Apollo.md#fn-formatnumber) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [GetDisplaySize](../libraries/Apollo.md#fn-getdisplaysize) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 183 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 36 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 3 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 47 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 2 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Create](../libraries/ApolloTimer.md#fn-create) | 4 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Set](../libraries/ApolloTimer.md#m-set) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Start](../libraries/ApolloTimer.md#m-start) | 4 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Stop](../libraries/ApolloTimer.md#m-stop) | 10 |  |
| [Button](../libraries/Button.md) | [AttachWindow](../libraries/Button.md#m-attachwindow) | 4 |  |
| [Button](../libraries/Button.md) | [ChangeArt](../libraries/Button.md#m-changeart) | 2 |  |
| [Button](../libraries/Button.md) | [IsChecked](../libraries/Button.md#m-ischecked) | 26 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 57 |  |
| [Button](../libraries/Button.md) | [SetDisabledTextColor](../libraries/Button.md#m-setdisabledtextcolor) | 1 |  |
| [Button](../libraries/Button.md) | [SetFlybyTextColor](../libraries/Button.md#m-setflybytextcolor) | 1 |  |
| [Button](../libraries/Button.md) | [SetNormalTextColor](../libraries/Button.md#m-setnormaltextcolor) | 1 |  |
| [Button](../libraries/Button.md) | [SetPressedFlybyTextColor](../libraries/Button.md#m-setpressedflybytextcolor) | 1 |  |
| [Button](../libraries/Button.md) | [SetPressedTextColor](../libraries/Button.md#m-setpressedtextcolor) | 1 |  |
| [CashWindow](../libraries/CashWindow.md) | [SetMoneySystem](../libraries/CashWindow.md#m-setmoneysystem) | 1 |  |
| [ChatSystemLib](../libraries/ChatSystemLib.md) | [PostOnChannel](../libraries/ChatSystemLib.md#fn-postonchannel) | 3 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [SetItem](../libraries/CostumeWindow.md#m-setitem) | 3 |  |
| [Episode](../libraries/Episode.md) | [GetDesc](../libraries/Episode.md#m-getdesc) | 1 |  |
| [Episode](../libraries/Episode.md) | [GetHub](../libraries/Episode.md#m-gethub) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [AcceptDuel](../libraries/GameLib.md#fn-acceptduel) | 1 | ClientDuelAccept |
| [GameLib](../libraries/GameLib.md) | [DeclineDuel](../libraries/GameLib.md#fn-declineduel) | 1 | ClientDuelDecline |
| [GameLib](../libraries/GameLib.md) | [GetLevelCap](../libraries/GameLib.md#fn-getlevelcap) | 4 |  |
| [GameLib](../libraries/GameLib.md) | [GetNavPoint](../libraries/GameLib.md#fn-getnavpoint) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerLevel](../libraries/GameLib.md#fn-getplayerlevel) | 5 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerUnit](../libraries/GameLib.md#fn-getplayerunit) | 12 |  |
| [GameLib](../libraries/GameLib.md) | [GetPrimeLevelAchieved](../libraries/GameLib.md#fn-getprimelevelachieved) | 3 |  |
| [GameLib](../libraries/GameLib.md) | [GetRewardRotation](../libraries/GameLib.md#fn-getrewardrotation) | 3 | ClientRewardRotationsRequestUpdate |
| [GameLib](../libraries/GameLib.md) | [GetRewardRotations](../libraries/GameLib.md#fn-getrewardrotations) | 1 | ClientRewardRotationsRequestUpdate |
| [GameLib](../libraries/GameLib.md) | [RequestRewardUpdate](../libraries/GameLib.md#fn-requestrewardupdate) | 2 | ClientRewardRotationsRequestUpdate |
| [GameLib](../libraries/GameLib.md) | [SetNavPoint](../libraries/GameLib.md#fn-setnavpoint) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [ShowNavPointHintArrow](../libraries/GameLib.md#fn-shownavpointhintarrow) | 1 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 16 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 64 |  |
| [GroupLib](../libraries/GroupLib.md) | [AmILeader](../libraries/GroupLib.md#fn-amileader) | 2 |  |
| [GroupLib](../libraries/GroupLib.md) | [GetPrimeLevelAchieved](../libraries/GroupLib.md#fn-getprimelevelachieved) | 2 |  |
| [GroupLib](../libraries/GroupLib.md) | [InGroup](../libraries/GroupLib.md#fn-ingroup) | 3 |  |
| [GuildLib](../libraries/GuildLib.md) | [CanCreate](../libraries/GuildLib.md#fn-cancreate) | 1 |  |
| [GuildLib](../libraries/GuildLib.md) | [GetGuilds](../libraries/GuildLib.md#fn-getguilds) | 1 |  |
| [Item](../libraries/Item.md) | [GetEquippedItemForItemType](../libraries/Item.md#fn-getequippeditemforitemtype) | 1 |  |
| [Item](../libraries/Item.md) | [GetItemQuality](../libraries/Item.md#fn-getitemquality) | 1 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetAML](../libraries/MLWindow.md#m-setaml) | 3 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetHeightToContentHeight](../libraries/MLWindow.md#m-setheighttocontentheight) | 4 |  |
| [MatchMakingLib](../libraries/MatchMakingLib.md) | [CanLeaveQueueAsGroup](../libraries/MatchMakingLib.md#fn-canleavequeueasgroup) | 1 |  |
| [MatchMakingLib](../libraries/MatchMakingLib.md) | [CanQueueAsGroup](../libraries/MatchMakingLib.md#fn-canqueueasgroup) | 2 |  |
| [MatchMakingLib](../libraries/MatchMakingLib.md) | [GetEligibleRoles](../libraries/MatchMakingLib.md#fn-geteligibleroles) | 2 |  |
| [MatchMakingLib](../libraries/MatchMakingLib.md) | [GetMatchMakingEntries](../libraries/MatchMakingLib.md#fn-getmatchmakingentries) | 2 |  |
| [MatchMakingLib](../libraries/MatchMakingLib.md) | [GetMatchQueueResultString](../libraries/MatchMakingLib.md#fn-getmatchqueueresultstring) | 2 |  |
| [MatchMakingLib](../libraries/MatchMakingLib.md) | [GetPenalizedPartyMembers](../libraries/MatchMakingLib.md#fn-getpenalizedpartymembers) | 3 | ClientPlayerInfoRequest |
| [MatchMakingLib](../libraries/MatchMakingLib.md) | [GetPvpRatingByType](../libraries/MatchMakingLib.md#fn-getpvpratingbytype) | 1 |  |
| [MatchMakingLib](../libraries/MatchMakingLib.md) | [GetPvpSeason](../libraries/MatchMakingLib.md#fn-getpvpseason) | 1 |  |
| [MatchMakingLib](../libraries/MatchMakingLib.md) | [GetQueuedEntries](../libraries/MatchMakingLib.md#fn-getqueuedentries) | 6 |  |
| [MatchMakingLib](../libraries/MatchMakingLib.md) | [IsQueuedAsGroupForMatching](../libraries/MatchMakingLib.md#fn-isqueuedasgroupformatching) | 1 |  |
| [MatchMakingLib](../libraries/MatchMakingLib.md) | [IsQueuedForMatching](../libraries/MatchMakingLib.md#fn-isqueuedformatching) | 4 |  |
| [MatchMakingLib](../libraries/MatchMakingLib.md) | [LeaveAllQueues](../libraries/MatchMakingLib.md#fn-leaveallqueues) | 1 | ClientMatchingQueueLeaveAll |
| [MatchMakingLib](../libraries/MatchMakingLib.md) | [Queue](../libraries/MatchMakingLib.md#fn-queue) | 1 | ClientMatchingQueueRandom, ClientMatchingQueue |
| [MatchMakingLib](../libraries/MatchMakingLib.md) | [QueueAsGroup](../libraries/MatchMakingLib.md#fn-queueasgroup) | 1 | ClientMatchingQueueRandom, ClientMatchingQueue |
| [MatchingGame](../libraries/MatchingGame.md) | [GetReward](../libraries/MatchingGame.md#m-getreward) | 2 |  |
| [MatchingGame](../libraries/MatchingGame.md) | [IsQueued](../libraries/MatchingGame.md#m-isqueued) | 2 |  |
| [MatchingGame](../libraries/MatchingGame.md) | [IsRandom](../libraries/MatchingGame.md#m-israndom) | 4 |  |
| [MatchingGame](../libraries/MatchingGame.md) | [IsVeteran](../libraries/MatchingGame.md#m-isveteran) | 5 |  |
| [MatchingGameLib](../libraries/MatchingGameLib.md) | [CanLookForReplacements](../libraries/MatchingGameLib.md#fn-canlookforreplacements) | 1 |  |
| [MatchingGameLib](../libraries/MatchingGameLib.md) | [CanVoteSurrender](../libraries/MatchingGameLib.md#fn-canvotesurrender) | 1 |  |
| [MatchingGameLib](../libraries/MatchingGameLib.md) | [CastVoteKick](../libraries/MatchingGameLib.md#fn-castvotekick) | 2 | ClientMatchingMatchCastVoteKick |
| [MatchingGameLib](../libraries/MatchingGameLib.md) | [CastVoteSurrender](../libraries/MatchingGameLib.md#fn-castvotesurrender) | 2 | ClientMatchingMatchCastVoteSurrender |
| [MatchingGameLib](../libraries/MatchingGameLib.md) | [ConfirmRole](../libraries/MatchingGameLib.md#fn-confirmrole) | 1 | ClientMatchingRoleCheckResponse |
| [MatchingGameLib](../libraries/MatchingGameLib.md) | [DeclineRoleCheck](../libraries/MatchingGameLib.md#fn-declinerolecheck) | 1 | ClientMatchingRoleCheckResponse |
| [MatchingGameLib](../libraries/MatchingGameLib.md) | [GetPendingInfo](../libraries/MatchingGameLib.md#fn-getpendinginfo) | 2 |  |
| [MatchingGameLib](../libraries/MatchingGameLib.md) | [GetQueueEntry](../libraries/MatchingGameLib.md#fn-getqueueentry) | 7 |  |
| [MatchingGameLib](../libraries/MatchingGameLib.md) | [InitiateVoteToSurrender](../libraries/MatchingGameLib.md#fn-initiatevotetosurrender) | 1 | ClientMatchingMatchInitiateVoteToSurrender |
| [MatchingGameLib](../libraries/MatchingGameLib.md) | [IsFinished](../libraries/MatchingGameLib.md#fn-isfinished) | 2 |  |
| [MatchingGameLib](../libraries/MatchingGameLib.md) | [IsInGameInstance](../libraries/MatchingGameLib.md#fn-isingameinstance) | 2 |  |
| [MatchingGameLib](../libraries/MatchingGameLib.md) | [IsInPvpGame](../libraries/MatchingGameLib.md#fn-isinpvpgame) | 1 |  |
| [MatchingGameLib](../libraries/MatchingGameLib.md) | [IsLookingForReplacements](../libraries/MatchingGameLib.md#fn-islookingforreplacements) | 1 |  |
| [MatchingGameLib](../libraries/MatchingGameLib.md) | [IsPendingGame](../libraries/MatchingGameLib.md#fn-ispendinggame) | 1 |  |
| [MatchingGameLib](../libraries/MatchingGameLib.md) | [LeaveGame](../libraries/MatchingGameLib.md#fn-leavegame) | 1 | ClientMatchingMatchLeave |
| [MatchingGameLib](../libraries/MatchingGameLib.md) | [LookForReplacements](../libraries/MatchingGameLib.md#fn-lookforreplacements) | 1 | ClientMatchingMatchInitiateLookingForReplacements |
| [MatchingGameLib](../libraries/MatchingGameLib.md) | [StopLookingForReplacements](../libraries/MatchingGameLib.md#fn-stoplookingforreplacements) | 1 | ClientMatchingStopLookingForReplacements |
| [MatchingGameLib](../libraries/MatchingGameLib.md) | [TransferIntoMatch](../libraries/MatchingGameLib.md#fn-transferintomatch) | 1 | ClientMatchingTransferIntoMatch |
| [Money](../libraries/Money.md) | [GetMoneyString](../libraries/Money.md#m-getmoneystring) | 2 |  |
| [Money](../libraries/Money.md) | [GetMoneyType](../libraries/Money.md#m-getmoneytype) | 1 |  |
| [Money](../libraries/Money.md) | [GetTypeString](../libraries/Money.md#m-gettypestring) | 3 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetMax](../libraries/ProgressBar.md#m-setmax) | 2 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetProgress](../libraries/ProgressBar.md#m-setprogress) | 2 |  |
| [Quest](../libraries/Quest.md) | [GetColoredDifficulty](../libraries/Quest.md#m-getcoloreddifficulty) | 1 |  |
| [QuestHub](../libraries/QuestHub.md) | [GetSubZoneId](../libraries/QuestHub.md#m-getsubzoneid) | 1 |  |
| [QuestHub](../libraries/QuestHub.md) | [GetSubZoneName](../libraries/QuestHub.md#m-getsubzonename) | 1 |  |
| [QuestHub](../libraries/QuestHub.md) | [GetWorldZoneName](../libraries/QuestHub.md#m-getworldzonename) | 1 |  |
| [QuestLib](../libraries/QuestLib.md) | [GetAllEpisodes](../libraries/QuestLib.md#fn-getallepisodes) | 1 |  |
| [Sound](../libraries/Sound.md) | [Play](../libraries/Sound.md#fn-play) | 5 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [IsLinkValid](../libraries/StorefrontLib.md#fn-islinkvalid) | 1 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [OpenLink](../libraries/StorefrontLib.md#fn-openlink) | 2 |  |
| [Tooltip](../libraries/Tooltip.md) | [GetItemTooltipForm](../libraries/Tooltip.md#fn-getitemtooltipform) | 3 |  |
| [Tooltip](../libraries/Tooltip.md) | [GetSignatureTooltipForm](../libraries/Tooltip.md#fn-getsignaturetooltipform) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetEffectiveItemLevel](../libraries/Unit.md#m-geteffectiveitemlevel) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetInfo](../libraries/Unit.md#m-getinfo) | 45 |  |
| [Unit](../libraries/Unit.md) | [GetLevel](../libraries/Unit.md#m-getlevel) | 4 |  |
| [Unit](../libraries/Unit.md) | [IsInYourGroup](../libraries/Unit.md#m-isinyourgroup) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenHorz](../libraries/Window.md#m-arrangechildrenhorz) | 6 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 25 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 15 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 18 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 15 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 44 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 399 |  |
| [Window](../libraries/Window.md) | [FindChildByUserData](../libraries/Window.md#m-findchildbyuserdata) | 12 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 13 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 10 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 45 |  |
| [Window](../libraries/Window.md) | [GetHeight](../libraries/Window.md#m-getheight) | 34 |  |
| [Window](../libraries/Window.md) | [GetLocation](../libraries/Window.md#m-getlocation) | 1 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 11 |  |
| [Window](../libraries/Window.md) | [GetOriginalLocation](../libraries/Window.md#m-getoriginallocation) | 22 |  |
| [Window](../libraries/Window.md) | [GetParent](../libraries/Window.md#m-getparent) | 28 |  |
| [Window](../libraries/Window.md) | [GetText](../libraries/Window.md#m-gettext) | 1 |  |
| [Window](../libraries/Window.md) | [GetVScrollRange](../libraries/Window.md#m-getvscrollrange) | 2 |  |
| [Window](../libraries/Window.md) | [GetWidth](../libraries/Window.md#m-getwidth) | 4 |  |
| [Window](../libraries/Window.md) | [GetWindowSubclass](../libraries/Window.md#m-getwindowsubclass) | 3 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 7 |  |
| [Window](../libraries/Window.md) | [IsEnabled](../libraries/Window.md#m-isenabled) | 1 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 7 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 6 |  |
| [Window](../libraries/Window.md) | [IsVisible](../libraries/Window.md#m-isvisible) | 1 |  |
| [Window](../libraries/Window.md) | [RemoveEventHandler](../libraries/Window.md#m-removeeventhandler) | 1 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 47 |  |
| [Window](../libraries/Window.md) | [SetAnchorPoints](../libraries/Window.md#m-setanchorpoints) | 13 |  |
| [Window](../libraries/Window.md) | [SetBGColor](../libraries/Window.md#m-setbgcolor) | 4 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 41 |  |
| [Window](../libraries/Window.md) | [SetRadioSelButton](../libraries/Window.md#m-setradioselbutton) | 5 |  |
| [Window](../libraries/Window.md) | [SetSizingMaximum](../libraries/Window.md#m-setsizingmaximum) | 1 |  |
| [Window](../libraries/Window.md) | [SetSizingMinimum](../libraries/Window.md#m-setsizingminimum) | 1 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 8 |  |
| [Window](../libraries/Window.md) | [SetStyle](../libraries/Window.md#m-setstyle) | 1 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 74 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 9 |  |
| [Window](../libraries/Window.md) | [SetTextRaw](../libraries/Window.md#m-settextraw) | 1 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 32 |  |
| [Window](../libraries/Window.md) | [SetTooltipDoc](../libraries/Window.md#m-settooltipdoc) | 1 |  |
| [Window](../libraries/Window.md) | [SetVScrollPos](../libraries/Window.md#m-setvscrollpos) | 2 |  |
| [Window](../libraries/Window.md) | [SetWindowTemplate](../libraries/Window.md#m-setwindowtemplate) | 3 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 145 |  |
| [Window](../libraries/Window.md) | [ToFront](../libraries/Window.md#m-tofront) | 2 |  |
| [WindowLocation](../libraries/WindowLocation.md) | [GetOffsets](../libraries/WindowLocation.md#m-getoffsets) | 22 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 3 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 3 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [StartTooltip](../libraries/XmlDoc.md#m-starttooltip) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [new](../libraries/XmlDoc.md#fn-new) | 1 |  |

## Window events used in its forms

`ButtonCheck` (48), `ButtonSignal` (33), `ButtonUncheck` (27), `WindowClosed` (12), `GenerateTooltip` (8), `MouseEnter` (2), `MouseExit` (2), `MatchingGameRespondedToPending` (2)
