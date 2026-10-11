# ContextMenuPlayer

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Right-click player menu: whisper, group, trade, duel, inspect, friend/rival/ignore, neighbor invite/evict/visit, guild promote/demote, report, PvP flag.

*Files:* `ContextMenuPlayer.lua`, `ContextMenuPlayer.xml`, `toc.xml` · 1033 lines of Lua

## Server-driven state it needs

- GameLib.SearchRelationshipStatusByCharacterName(name) returns tFriend {nId, bFriend, bRival, bIgnore}, tAccountFriend {arCharacters, strCharacterName}, tNeighbor {nId} and nPartyIndex. This data is built from client caches, so the friends and neighbor lists must already be populated.
- Guild options need the caller to pass tOptionalCharacterData.guildCurr and tPlayerGuildData.nRank (for example from the guild roster)

## Notable logic

- Friend actions use FriendshipLib.AddByName with CharacterFriendshipType_Friend, _Rival or _Ignore (ClientFriendshipAddByName, traced) and Remove(tFriend.nId, type) (ClientFriendshipRemoveByIdentity, traced). AccountAddByUpgrade upgrades a friend to an account friend (ClientFriendshipAccountUpgradeFromFriend, traced).
- Housing actions (shown only when IsHousingWorld()): NeighborInviteByName, NeighborEvict(tNeighbor.nId) and RequestVisitPlayer(name).
- The guild submenu is shown only if my rank has bChangeMemberRank and GetMyRank() < the target's rank. Promote is hidden at target rank 2 and Demote at rank 10, so the UI assumes ranks 1 to 10.
- Guild kick from the menu is commented out.

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [FriendshipUpdate](../events/F.md#ev-friendshipupdate) | traced (direct) | ServerFriendshipLevelUpdate, ServerFriendshipTypeUpdate |
| [GenericEvent_NewContextMenuFriend](../events/G.md#ev-genericevent-newcontextmenufriend) | addon (Lua generic event) |  |
| [GenericEvent_NewContextMenuPlayer](../events/G.md#ev-genericevent-newcontextmenuplayer) | addon (Lua generic event) |  |
| [GenericEvent_NewContextMenuPlayerDetailed](../events/G.md#ev-genericevent-newcontextmenuplayerdetailed) | addon (Lua generic event) |  |
| [Group_Join](../events/G.md#ev-group-join) | traced (direct) | ServerGroupJoin |
| [Group_Left](../events/G.md#ev-group-left) | traced (direct) | ServerGroupLeave, ServerGroupJoin |
| [PlayerLevelChange](../events/P.md#ev-playerlevelchange) | traced (direct) | ServerEntityStatUpdateFloat, ServerEntityStatUpdateInteger |
| [PremiumTierChanged](../events/P.md#ev-premiumtierchanged) | client-internal |  |
| [TargetUnitChanged](../events/T.md#ev-targetunitchanged) | client-internal |  |
| [UnitPvpFlagsChanged](../events/U.md#ev-unitpvpflagschanged) | traced (direct) | ServerPvpCooldownClear, ServerPvpCooldownUpdate, ServerUnitPvpStateChange |

## Events it fires (Event_FireGenericEvent)

[EventGeneric_ConfirmRemoveAccountFriend](../events/E.md#ev-eventgeneric-confirmremoveaccountfriend), [Event_EngageAccountWhisper](../events/E.md#ev-event-engageaccountwhisper), [GenericEvent_ChatLogWhisper](../events/G.md#ev-genericevent-chatlogwhisper), [GenericEvent_ReportPlayerChat](../events/G.md#ev-genericevent-reportplayerchat), [GenericEvent_ReportPlayerUnit](../events/G.md#ev-genericevent-reportplayerunit), [GenericEvent_SystemChannelMessage](../events/G.md#ev-genericevent-systemchannelmessage), [GenericFloater](../events/G.md#ev-genericfloater), [P2PTradeWithTarget](../events/P.md#ev-p2ptradewithtarget), [ToggleQuestLog](../events/T.md#ev-togglequestlog)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetPlayerRewardProperty](../libraries/AccountItemLib.md#fn-getplayerrewardproperty) | 1 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetPremiumSystem](../libraries/AccountItemLib.md#fn-getpremiumsystem) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [GetDisplaySize](../libraries/Apollo.md#fn-getdisplaysize) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [GetMouse](../libraries/Apollo.md#fn-getmouse) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 71 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 3 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 10 |  |
| [Apollo](../libraries/Apollo.md) | [StringLength](../libraries/Apollo.md#fn-stringlength) | 1 |  |
| [Button](../libraries/Button.md) | [AttachWindow](../libraries/Button.md#m-attachwindow) | 5 |  |
| [Button](../libraries/Button.md) | [IsChecked](../libraries/Button.md#m-ischecked) | 1 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 2 |  |
| [FriendshipLib](../libraries/FriendshipLib.md) | [AccountAddByUpgrade](../libraries/FriendshipLib.md#fn-accountaddbyupgrade) | 1 | ClientFriendshipAccountUpgradeFromFriend |
| [FriendshipLib](../libraries/FriendshipLib.md) | [AddByName](../libraries/FriendshipLib.md#fn-addbyname) | 3 | ClientFriendshipAddByName |
| [FriendshipLib](../libraries/FriendshipLib.md) | [GetAccountById](../libraries/FriendshipLib.md#fn-getaccountbyid) | 1 |  |
| [FriendshipLib](../libraries/FriendshipLib.md) | [GetById](../libraries/FriendshipLib.md#fn-getbyid) | 1 |  |
| [FriendshipLib](../libraries/FriendshipLib.md) | [GetSuggestedById](../libraries/FriendshipLib.md#fn-getsuggestedbyid) | 1 |  |
| [FriendshipLib](../libraries/FriendshipLib.md) | [GetUnitById](../libraries/FriendshipLib.md#fn-getunitbyid) | 1 |  |
| [FriendshipLib](../libraries/FriendshipLib.md) | [Remove](../libraries/FriendshipLib.md#fn-remove) | 3 | ClientFriendshipRemoveByIdentity |
| [GameLib](../libraries/GameLib.md) | [ForfeitDuel](../libraries/GameLib.md#fn-forfeitduel) | 1 | ClientDuelForfeit |
| [GameLib](../libraries/GameLib.md) | [GetAvailableTargetMarkers](../libraries/GameLib.md#fn-getavailabletargetmarkers) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetCurrentZonePvpRules](../libraries/GameLib.md#fn-getcurrentzonepvprules) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetDuelOpponent](../libraries/GameLib.md#fn-getduelopponent) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetDuelState](../libraries/GameLib.md#fn-getduelstate) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetPetDismissCommand](../libraries/GameLib.md#fn-getpetdismisscommand) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerUnit](../libraries/GameLib.md#fn-getplayerunit) | 5 |  |
| [GameLib](../libraries/GameLib.md) | [GetPvpFlagInfo](../libraries/GameLib.md#fn-getpvpflaginfo) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [InitiateDuel](../libraries/GameLib.md#fn-initiateduel) | 1 | ClientDuelInitate |
| [GameLib](../libraries/GameLib.md) | [IsPvpFlagged](../libraries/GameLib.md#fn-ispvpflagged) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [SearchRelationshipStatusByCharacterName](../libraries/GameLib.md#fn-searchrelationshipstatusbycharactername) | 3 |  |
| [GameLib](../libraries/GameLib.md) | [SetTargetUnit](../libraries/GameLib.md#fn-settargetunit) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [TogglePvpFlags](../libraries/GameLib.md#fn-togglepvpflags) | 2 | ClientPvpToggleFlags |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 11 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 5 |  |
| [GroupLib](../libraries/GroupLib.md) | [AcceptMentoring](../libraries/GroupLib.md#fn-acceptmentoring) | 1 | Msg_0x43E |
| [GroupLib](../libraries/GroupLib.md) | [AmILeader](../libraries/GroupLib.md#fn-amileader) | 1 |  |
| [GroupLib](../libraries/GroupLib.md) | [CancelMentoring](../libraries/GroupLib.md#fn-cancelmentoring) | 1 | Msg_0x43B |
| [GroupLib](../libraries/GroupLib.md) | [GetGroupMember](../libraries/GroupLib.md#fn-getgroupmember) | 3 |  |
| [GroupLib](../libraries/GroupLib.md) | [GetUnitForGroupMember](../libraries/GroupLib.md#fn-getunitforgroupmember) | 1 |  |
| [GroupLib](../libraries/GroupLib.md) | [InGroup](../libraries/GroupLib.md#fn-ingroup) | 2 |  |
| [GroupLib](../libraries/GroupLib.md) | [Invite](../libraries/GroupLib.md#fn-invite) | 2 | ClientGroupInvite |
| [GroupLib](../libraries/GroupLib.md) | [Join](../libraries/GroupLib.md#fn-join) | 2 | ClientGroupRequestJoin |
| [GroupLib](../libraries/GroupLib.md) | [Kick](../libraries/GroupLib.md#fn-kick) | 1 | ClientGroupKick |
| [GroupLib](../libraries/GroupLib.md) | [LeaveGroup](../libraries/GroupLib.md#fn-leavegroup) | 1 | ClientGroupLeave |
| [GroupLib](../libraries/GroupLib.md) | [Promote](../libraries/GroupLib.md#fn-promote) | 1 | ClientGroupPromote |
| [GroupLib](../libraries/GroupLib.md) | [SetCanMark](../libraries/GroupLib.md#fn-setcanmark) | 2 | ClientGroupSetRole |
| [GroupLib](../libraries/GroupLib.md) | [SetInvitePermission](../libraries/GroupLib.md#fn-setinvitepermission) | 2 | ClientGroupSetRole |
| [GroupLib](../libraries/GroupLib.md) | [SetKickPermission](../libraries/GroupLib.md#fn-setkickpermission) | 2 | ClientGroupSetRole |
| [HousingLib](../libraries/HousingLib.md) | [IsHousingWorld](../libraries/HousingLib.md#fn-ishousingworld) | 2 |  |
| [HousingLib](../libraries/HousingLib.md) | [NeighborEvict](../libraries/HousingLib.md#fn-neighborevict) | 1 | ClientHousingNeighbourEvict |
| [HousingLib](../libraries/HousingLib.md) | [NeighborInviteByName](../libraries/HousingLib.md#fn-neighborinvitebyname) | 1 | Msg_0x512 |
| [HousingLib](../libraries/HousingLib.md) | [RequestVisitPlayer](../libraries/HousingLib.md#fn-requestvisitplayer) | 1 | ClientHousingVisit |
| [MLWindow](../libraries/MLWindow.md) | [SetAML](../libraries/MLWindow.md#m-setaml) | 1 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetHeightToContentHeight](../libraries/MLWindow.md#m-setheighttocontentheight) | 1 |  |
| [MatchingGameLib](../libraries/MatchingGameLib.md) | [GetPvpMatchState](../libraries/MatchingGameLib.md#fn-getpvpmatchstate) | 1 |  |
| [MatchingGameLib](../libraries/MatchingGameLib.md) | [InitiateVoteToKick](../libraries/MatchingGameLib.md#fn-initiatevotetokick) | 1 | ClientMatchingMatchInitiateVoteToKick |
| [MatchingGameLib](../libraries/MatchingGameLib.md) | [InitiateVoteToSurrender](../libraries/MatchingGameLib.md#fn-initiatevotetosurrender) | 1 | ClientMatchingMatchInitiateVoteToSurrender |
| [MatchingGameLib](../libraries/MatchingGameLib.md) | [IsFinished](../libraries/MatchingGameLib.md#fn-isfinished) | 1 |  |
| [MatchingGameLib](../libraries/MatchingGameLib.md) | [IsInGameInstance](../libraries/MatchingGameLib.md#fn-isingameinstance) | 1 |  |
| [MatchingGameLib](../libraries/MatchingGameLib.md) | [IsVoteKickActive](../libraries/MatchingGameLib.md#fn-isvotekickactive) | 1 |  |
| [MatchingGameLib](../libraries/MatchingGameLib.md) | [IsVoteSurrenderActive](../libraries/MatchingGameLib.md#fn-isvotesurrenderactive) | 1 |  |
| [P2PTrading](../libraries/P2PTrading.md) | [CanInitiateTrade](../libraries/P2PTrading.md#fn-caninitiatetrade) | 2 |  |
| [P2PTrading](../libraries/P2PTrading.md) | [GetMinimumTradeLevel](../libraries/P2PTrading.md#fn-getminimumtradelevel) | 1 |  |
| [QuestLib](../libraries/QuestLib.md) | [AbandonAllPvPQuests](../libraries/QuestLib.md#fn-abandonallpvpquests) | 1 | ClientQuestAbandon |
| [QuestLib](../libraries/QuestLib.md) | [GetActivePvPQuestCount](../libraries/QuestLib.md#fn-getactivepvpquestcount) | 1 |  |
| [Unit](../libraries/Unit.md) | [ClearTargetMarker](../libraries/Unit.md#m-cleartargetmarker) | 1 | ClientGroupMarkUnit |
| [Unit](../libraries/Unit.md) | [GetAlternateTarget](../libraries/Unit.md#m-getalternatetarget) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetFaction](../libraries/Unit.md#m-getfaction) | 4 |  |
| [Unit](../libraries/Unit.md) | [GetHealth](../libraries/Unit.md#m-gethealth) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetTarget](../libraries/Unit.md#m-gettarget) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetTargetMarker](../libraries/Unit.md#m-gettargetmarker) | 2 |  |
| [Unit](../libraries/Unit.md) | [Inspect](../libraries/Unit.md#m-inspect) | 1 | ClientInspectPlayerRequest |
| [Unit](../libraries/Unit.md) | [IsACharacter](../libraries/Unit.md#m-isacharacter) | 5 |  |
| [Unit](../libraries/Unit.md) | [IsInYourGroup](../libraries/Unit.md#m-isinyourgroup) | 3 |  |
| [Unit](../libraries/Unit.md) | [IsPvpFlagged](../libraries/Unit.md#m-ispvpflagged) | 2 |  |
| [Unit](../libraries/Unit.md) | [SetAlternateTarget](../libraries/Unit.md#m-setalternatetarget) | 2 |  |
| [Unit](../libraries/Unit.md) | [SetTargetMarker](../libraries/Unit.md#m-settargetmarker) | 2 | ClientGroupMarkUnit |
| [Window](../libraries/Window.md) | [ArrangeChildrenTiles](../libraries/Window.md#m-arrangechildrentiles) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 4 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 3 |  |
| [Window](../libraries/Window.md) | [ContainsMouse](../libraries/Window.md#m-containsmouse) | 1 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 5 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 1 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 2 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 52 |  |
| [Window](../libraries/Window.md) | [FindChildByUserData](../libraries/Window.md#m-findchildbyuserdata) | 1 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 6 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 3 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 3 |  |
| [Window](../libraries/Window.md) | [GetHeight](../libraries/Window.md#m-getheight) | 3 |  |
| [Window](../libraries/Window.md) | [GetOriginalLocation](../libraries/Window.md#m-getoriginallocation) | 1 |  |
| [Window](../libraries/Window.md) | [GetParent](../libraries/Window.md#m-getparent) | 4 |  |
| [Window](../libraries/Window.md) | [GetTextColor](../libraries/Window.md#m-gettextcolor) | 1 |  |
| [Window](../libraries/Window.md) | [GetWidth](../libraries/Window.md#m-getwidth) | 2 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 2 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 10 |  |
| [Window](../libraries/Window.md) | [Move](../libraries/Window.md#m-move) | 1 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 7 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 3 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 1 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 3 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 6 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 1 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 1 |  |
| [WindowLocation](../libraries/WindowLocation.md) | [GetOffsets](../libraries/WindowLocation.md#m-getoffsets) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonSignal` (11), `MouseEnter` (6), `MouseExit` (6), `WindowClosed` (3), `ButtonCheck` (3), `ButtonUncheck` (1), `MouseButtonDown` (1), `MLNodeClick` (1)
