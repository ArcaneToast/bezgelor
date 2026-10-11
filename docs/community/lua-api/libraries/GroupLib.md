# GroupLib

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* library

*Flags:* Incomplete

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 55 | 0 | 14 | 8 | 241 | 17 |

## Functions

[AmILeader](#fn-amileader) · [InGroup](#fn-ingroup) · [GetMemberCount](#fn-getmembercount) · [GetGroupMaxSize](#fn-getgroupmaxsize) · [GetUnitForGroupMember](#fn-getunitforgroupmember) · [GetGroupMember](#fn-getgroupmember) · [DisbandGroup](#fn-disbandgroup) · [Invite](#fn-invite) · [Kick](#fn-kick) · [Promote](#fn-promote) · [AcceptInvite](#fn-acceptinvite) · [LeaveGroup](#fn-leavegroup) · [InRaid](#fn-inraid) · [GetInvite](#fn-getinvite) · [DeclineInvite](#fn-declineinvite) · [SetKickPermission](#fn-setkickpermission) · [SetInvitePermission](#fn-setinvitepermission) · [SetLootRules](#fn-setlootrules) · [GetLootRules](#fn-getlootrules) · [GetInstanceDifficulty](#fn-getinstancedifficulty) · [SetInstanceDifficulty](#fn-setinstancedifficulty) · [AcceptMentoring](#fn-acceptmentoring) · [CancelMentoring](#fn-cancelmentoring) · [GetMentoringList](#fn-getmentoringlist) · [SetReady](#fn-setready) · [SetRoleDPS](#fn-setroledps) · [SetRoleHealer](#fn-setrolehealer) · [SetRoleTank](#fn-setroletank) · [SetRaidAssistant](#fn-setraidassistant) · [SetMainTank](#fn-setmaintank) · [SetMainAssist](#fn-setmainassist) · [SetRoleLocked](#fn-setrolelocked) · [SetCanMark](#fn-setcanmark) · [ReadyCheck](#fn-readycheck) · [ConvertToRaid](#fn-converttoraid) · [InInstance](#fn-ininstance) · [CloseMentoringDialog](#fn-closementoringdialog) · [Join](#fn-join) · [AcceptRequest](#fn-acceptrequest) · [DenyRequest](#fn-denyrequest) · [CloseMentoringAOIDialog](#fn-closementoringaoidialog) · [SetJoinRequestMethod](#fn-setjoinrequestmethod) · [GetJoinRequestMethod](#fn-getjoinrequestmethod) · [SetReferralMethod](#fn-setreferralmethod) · [GetReferralMethod](#fn-getreferralmethod) · [SwapOrder](#fn-swaporder) · [GotoGroupInstance](#fn-gotogroupinstance) · [IsMemberInGroupInstance](#fn-ismemberingroupinstance) · [InInstanceWithMember](#fn-ininstancewithmember) · [IsReadyCheckOnCooldown](#fn-isreadycheckoncooldown) · [CanGotoGroupInstance](#fn-cangotogroupinstance) · [GetMemberVisibility](#fn-getmembervisibility) · [PrepareInfractionReportInvite](#fn-prepareinfractionreportinvite) · [SetOrder](#fn-setorder) · [GetPrimeLevelAchieved](#fn-getprimelevelachieved)

## Events fired by this library

| Event | Description | Trigger confidence | Server message / trigger |
|---|---|---|---|
| [Group_Changed](../events/G.md#ev-group-changed) |  | unknown |  |
| [Group_Invite_Declined](../events/G.md#ev-group-invite-declined) | Outputs the refused invitation to a group invite. | unknown |  |
| [Group_Other_Promoted](../events/G.md#ev-group-other-promoted) | Outputs the promotion of a group member. | unknown |  |
| [Group_Player_Promoted](../events/G.md#ev-group-player-promoted) |  | unknown |  |
| [Group_Disbanded](../events/G.md#ev-group-disbanded) | Handles the output of a group leave and if the group empties and disbands. | unknown |  |
| [Group_Other_Joined](../events/G.md#ev-group-other-joined) |  | unknown |  |
| [Group_Player_Joined](../events/G.md#ev-group-player-joined) |  | unknown |  |
| [Group_Other_Left](../events/G.md#ev-group-other-left) |  | unknown |  |
| [Group_Player_Left](../events/G.md#ev-group-player-left) |  | unknown |  |
| [Group_AcceptInvite](../events/G.md#ev-group-acceptinvite) |  | client-internal |  |
| [Group_DeclineInvite](../events/G.md#ev-group-declineinvite) |  | client-internal |  |
| [Group_Invite_Result](../events/G.md#ev-group-invite-result) |  | traced (direct) | ServerGroupInviteResult |
| [Group_Invited](../events/G.md#ev-group-invited) |  | traced (direct) | ServerGroupInviteReceived |
| [Group_QuestList](../events/G.md#ev-group-questlist) |  | unknown |  |

## Related global events

The client documents most events in a single global namespace. These are associated with GroupLib by name or because one of its functions fires them in the client binary.

| Event | Description | Trigger confidence | Server message / trigger |
|---|---|---|---|
| [GenericEvent_AttachWindow_GroupDisplayOptions](../events/G.md#ev-genericevent-attachwindow-groupdisplayoptions) | *(not in the client docs)* | unknown |  |
| [GenericEvent_InitializeGroupLeaderOptions](../events/G.md#ev-genericevent-initializegroupleaderoptions) | *(not in the client docs)* | addon (Lua generic event) |  |
| [GenericEvent_ReportPlayerGroupInvite](../events/G.md#ev-genericevent-reportplayergroupinvite) | *(not in the client docs)* | addon (Lua generic event) |  |
| [GenericEvent_ToggleGroupBag](../events/G.md#ev-genericevent-togglegroupbag) | *(not in the client docs)* | addon (Lua generic event) |  |
| [GenericEvent_UpdateGroupLeaderOptions](../events/G.md#ev-genericevent-updategroupleaderoptions) | *(not in the client docs)* | addon (Lua generic event) |  |
| [GroupBagItemAdded](../events/G.md#ev-groupbagitemadded) | *(not in the client docs)* | unknown |  |
| [GroupBag_Changed](../events/G.md#ev-groupbag-changed) |  | unknown |  |
| [GroupBag_ItemDistributed](../events/G.md#ev-groupbag-itemdistributed) |  | unknown |  |
| [GroupLeaderPhaseChanged](../events/G.md#ev-groupleaderphasechanged) | Fires whenever the group leader moves in another phase. | traced (direct) | Msg_0x42A |
| [Group_Add](../events/G.md#ev-group-add) | Fires whenever another player is added to a group that the current player is already part of. | traced (direct) | ServerGroupMemberAdd |
| [Group_FlagsChanged](../events/G.md#ev-group-flagschanged) |  | traced (direct) | ServerGroupFlagsChanged |
| [Group_Join](../events/G.md#ev-group-join) | Fires whenever the current player first joins a group. | traced (direct) | ServerGroupJoin |
| [Group_JoinRequest](../events/G.md#ev-group-joinrequest) | Fires whenever a player sends a request to join an existing party. | traced (direct) | ServerGroupRequestJoinResponse |
| [Group_Left](../events/G.md#ev-group-left) | Fires whenever the player is no longer in the group. This only fires for the current player. | traced (direct) | ServerGroupLeave, ServerGroupJoin |
| [Group_LootRulesChanged](../events/G.md#ev-group-lootruleschanged) |  | traced (direct) | ServerGroupLootRulesChange |
| [Group_MemberFlagsChanged](../events/G.md#ev-group-memberflagschanged) |  | traced (direct) | ServerGroupMemberFlagsChanged |
| [Group_MemberOrderChanged](../events/G.md#ev-group-memberorderchanged) | Fires whenever the group's order has changed. | client-internal |  |
| [Group_MemberPromoted](../events/G.md#ev-group-memberpromoted) | Fires whenever a group member is promoted to group leader | traced (direct) | ServerGroupPromote |
| [Group_Mentor](../events/G.md#ev-group-mentor) | Fired whenever the player should be given the option to mentor another character and whenever they stop mentoring someone. | client-internal |  |
| [Group_MentorLeftAOI](../events/G.md#ev-group-mentorleftaoi) | Fired whenever a pair of players using mentoring get too far apart, when the players move within range again, and when the timer to move wi… | traced (direct) | Msg_0x43A |
| [Group_MentorRelationship](../events/G.md#ev-group-mentorrelationship) | Fires whenever a player begins mentoring another player. This event is passed to every member in the group. | client-internal |  |
| [Group_Operation_Result](../events/G.md#ev-group-operation-result) | Fires whenever an error occurs when attempting a group related action. | traced (direct) | ServerGroupActionResult |
| [Group_ReadyCheck](../events/G.md#ev-group-readycheck) | Fires whenever a ready check is started. | traced (direct) | ServerGroupSendReadyCheck |
| [Group_ReadyCheckCooldownExpired](../events/G.md#ev-group-readycheckcooldownexpired) |  | unknown |  |
| [Group_Referral](../events/G.md#ev-group-referral) | Fires whenever a group member referrs another player for an invitation to the group. | traced (direct) | ServerGroupReferral |
| [Group_Remove](../events/G.md#ev-group-remove) | Fired whenever a player is removed from the group | traced (direct) | ServerGroupRemove |
| [Group_Request_Result](../events/G.md#ev-group-request-result) | Fires whenever actions related to joining an existing group processed by the server. | traced (direct) | ServerGroupRequestJoinResult |
| [Group_SetMark](../events/G.md#ev-group-setmark) | Fires whenever a group member sets a target marker on a unit. | traced (direct) | Msg_0x431, ServerGroupJoin |
| [Group_UpdatePosition](../events/G.md#ev-group-updateposition) | Fires at regular, 1 second intervals with updates to the player's positions in the world. | inferred from naming | (inferred) ServerGroupPositionUpdate |
| [Group_Updated](../events/G.md#ev-group-updated) | Fires whenever the the number of players in a group change, the instance difficulty is changed, | unknown |  |
| [HideInstanceGameModeDialog](../events/H.md#ev-hideinstancegamemodedialog) | Fires whenever the the player moves away from an instance portal or teleporter after receiving a ShowInstanceGameModeDialog event. | traced (direct) | ServerHideInstanceGameModeDialog |
| [LevelUpUnlock_GroupFinder_General](../events/L.md#ev-levelupunlock-groupfinder-general) | *(not in the client docs)* | unknown |  |
| [ToggleGroupFinder](../events/T.md#ev-togglegroupfinder) | Fires whenever the player presses the key bound to the GroupFinder UI. This event is only received by the player who pressed the keybinding. | client-internal |  |
| [ToggleGroupSharedBag](../events/T.md#ev-togglegroupsharedbag) |  | unknown |  |
| [ToggleGroupsWindow](../events/T.md#ev-togglegroupswindow) |  | unknown |  |
| [UnitGroupChanged](../events/U.md#ev-unitgroupchanged) | Fires whenever a player is added or removed from the group. This is sent to every member of the group. | traced (direct) | ServerEntityGroupAssociation |
| [ZoneMapUpdateHexGroup](../events/Z.md#ev-zonemapupdatehexgroup) | Fires when a hex group is added or removed from the zone map. | traced (direct) | ServerMapUpdateHexGroup |

## Function reference

<a id="fn-amileader"></a>
### AmILeader

`GroupLib.AmILeader()`

*Docs flags:* Incomplete

Does a lua_pushboolean if CharacterUnit is the leader.

*Used by shipped addons:* 11 call sites in 6 addons: [GroupFrame](../addons/GroupFrame.md) (5), [MatchMaker](../addons/MatchMaker.md) (2), [ArenaTeam](../addons/ArenaTeam.md) (1), [ContextMenuPlayer](../addons/ContextMenuPlayer.md) (1), [RaidFrameLeaderOptions](../addons/RaidFrameLeaderOptions.md) (1), [Warparty](../addons/Warparty.md) (1).

<a id="fn-ingroup"></a>
### InGroup

`GroupLib.InGroup()`

*Docs flags:* Incomplete

Does a lua_pushboolean of InGroup.

*Used by shipped addons:* 13 call sites in 7 addons: [GroupFrame](../addons/GroupFrame.md) (4), [MatchMaker](../addons/MatchMaker.md) (3), [ContextMenuPlayer](../addons/ContextMenuPlayer.md) (2), [ArenaTeam](../addons/ArenaTeam.md) (1), [ChatLog](../addons/ChatLog.md) (1), [SuggestedMenu](../addons/SuggestedMenu.md) (1), [Warparty](../addons/Warparty.md) (1).

<a id="fn-getmembercount"></a>
### GetMemberCount

`GroupLib.GetMemberCount()`

*Docs flags:* Incomplete

Does a lua_pushinteger of GetMemberCounty.

*Used by shipped addons:* 31 call sites in 7 addons: [GroupFrame](../addons/GroupFrame.md) (7), [ZoneMap](../addons/ZoneMap.md) (7), [MiniMap](../addons/MiniMap.md) (5), [RaidFrameBase](../addons/RaidFrameBase.md) (4), [RaidFrameLeaderOptions](../addons/RaidFrameLeaderOptions.md) (4), [RaidFrameReady](../addons/RaidFrameReady.md) (3), [SuggestedMenu](../addons/SuggestedMenu.md) (1).

<a id="fn-getgroupmaxsize"></a>
### GetGroupMaxSize

`GroupLib.GetGroupMaxSize()`

*Docs flags:* Incomplete

Does a lua_pushinteger of GetGroupmaxSize.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getunitforgroupmember"></a>
### GetUnitForGroupMember

`GroupLib.GetUnitForGroupMember(nGroupIndex)`

*Docs flags:* Incomplete

Returns a new unit that is a copy of the group member specified by nGroupIndex.

| Parameter | Type | Description |
|---|---|---|
| `nGroupIndex` | Integer |  |

*Used by shipped addons:* 22 call sites in 5 addons: [ZoneMap](../addons/ZoneMap.md) (7), [GroupFrame](../addons/GroupFrame.md) (5), [MiniMap](../addons/MiniMap.md) (5), [RaidFrameBase](../addons/RaidFrameBase.md) (4), [ContextMenuPlayer](../addons/ContextMenuPlayer.md) (1).

<a id="fn-getgroupmember"></a>
### GetGroupMember

`GroupLib.GetGroupMember(nGroupIndex)`

*Docs flags:* Incomplete

Does a PushGroupMemberToLua of the group member specified by nGroupIndex, else nil.

| Parameter | Type | Description |
|---|---|---|
| `nGroupIndex` | Integer |  |

*Used by shipped addons:* 39 call sites in 11 addons: [RaidFrameBase](../addons/RaidFrameBase.md) (8), [GroupFrame](../addons/GroupFrame.md) (6), [ZoneMap](../addons/ZoneMap.md) (6), [MiniMap](../addons/MiniMap.md) (4), [RaidFrameReady](../addons/RaidFrameReady.md) (4), [ContextMenuPlayer](../addons/ContextMenuPlayer.md) (3), [XPBar](../addons/XPBar.md) (3), [RaidFrameLeaderOptions](../addons/RaidFrameLeaderOptions.md) (2), [ArenaTeam](../addons/ArenaTeam.md) (1), [SuggestedMenu](../addons/SuggestedMenu.md) (1), [Warparty](../addons/Warparty.md) (1).

<a id="fn-disbandgroup"></a>
### DisbandGroup

`GroupLib.DisbandGroup(strMessage)`

*Docs flags:* Incomplete

Runs m_clientGroup's DisbandGroup method.

| Parameter | Type | Description |
|---|---|---|
| `strMessage` | String |  |

*Client binary trace:* sends `ClientGroupLeave` (0x42B).

*Used by shipped addons:* 1 call site in 1 addon: [GroupFrame](../addons/GroupFrame.md) (1).

<a id="fn-invite"></a>
### Invite

`GroupLib.Invite(strPlayerName, strRealmName, strMessage)`

*Docs flags:* Incomplete

Runs m_clientGroup's Invite method with strPlayerName, strRealmName, and strMessage.

| Parameter | Type | Description |
|---|---|---|
| `strPlayerName` | String |  |
| `strRealmName` | String |  |
| `strMessage` | String |  |

*Client binary trace:* sends `ClientGroupInvite` (0x416).

*Used by shipped addons:* 4 call sites in 3 addons: [ContextMenuPlayer](../addons/ContextMenuPlayer.md) (2), [ArenaTeam](../addons/ArenaTeam.md) (1), [Warparty](../addons/Warparty.md) (1).

<a id="fn-kick"></a>
### Kick

`GroupLib.Kick(nIndex, strMessage)`

*Docs flags:* Incomplete

Runs m_clientGroup's Kick method specified by nIndex and with strMessage.

| Parameter | Type | Description |
|---|---|---|
| `nIndex` | Integer |  |
| `strMessage` | String |  |

*Client binary trace:* sends `ClientGroupKick` (0x428).

*Used by shipped addons:* 3 call sites in 3 addons: [ContextMenuPlayer](../addons/ContextMenuPlayer.md) (1), [GroupFrame](../addons/GroupFrame.md) (1), [RaidFrameLeaderOptions](../addons/RaidFrameLeaderOptions.md) (1).

<a id="fn-promote"></a>
### Promote

`GroupLib.Promote(nIndex)`

*Docs flags:* Incomplete

Runs m_clientGroup's Promote method specified by nIndex.

| Parameter | Type | Description |
|---|---|---|
| `nIndex` | Integer |  |

*Client binary trace:* sends `ClientGroupPromote` (0x446).

*Used by shipped addons:* 3 call sites in 3 addons: [ContextMenuPlayer](../addons/ContextMenuPlayer.md) (1), [GroupFrame](../addons/GroupFrame.md) (1), [RaidFrameLeaderOptions](../addons/RaidFrameLeaderOptions.md) (1).

<a id="fn-acceptinvite"></a>
### AcceptInvite

`GroupLib.AcceptInvite(strMessage)`

*Docs flags:* Incomplete

Runs m_clientGroup's AcceptInvite method with strMessage.

| Parameter | Type | Description |
|---|---|---|
| `strMessage` | String |  |

*Client binary trace:* sends `ClientGroupInviteResponse` (0x41A); fires [HideInstanceGameModeDialog](../events/H.md#ev-hideinstancegamemodedialog), [Group_AcceptInvite](../events/G.md#ev-group-acceptinvite).

*Used by shipped addons:* 1 call site in 1 addon: [GroupFrame](../addons/GroupFrame.md) (1).

<a id="fn-leavegroup"></a>
### LeaveGroup

`GroupLib.LeaveGroup(strMessage)`

*Docs flags:* Incomplete

Runs m_clientGroup's DenyInvite method with strMessage.

| Parameter | Type | Description |
|---|---|---|
| `strMessage` | String |  |

*Client binary trace:* sends `ClientGroupLeave` (0x42B).

*Used by shipped addons:* 3 call sites in 3 addons: [ContextMenuPlayer](../addons/ContextMenuPlayer.md) (1), [GroupFrame](../addons/GroupFrame.md) (1), [RaidFrameBase](../addons/RaidFrameBase.md) (1).

<a id="fn-inraid"></a>
### InRaid

`GroupLib.InRaid()`

*Docs flags:* Incomplete

*Used by shipped addons:* 24 call sites in 4 addons: [RaidFrameBase](../addons/RaidFrameBase.md) (14), [GroupFrame](../addons/GroupFrame.md) (8), [QuestTracker](../addons/QuestTracker.md) (1), [RaidFrameLeaderOptions](../addons/RaidFrameLeaderOptions.md) (1).

<a id="fn-getinvite"></a>
### GetInvite

`GroupLib.GetInvite()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [GroupFrame](../addons/GroupFrame.md) (2).

<a id="fn-declineinvite"></a>
### DeclineInvite

`GroupLib.DeclineInvite()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientGroupInviteResponse` (0x41A); fires [Group_DeclineInvite](../events/G.md#ev-group-declineinvite).

*Used by shipped addons:* 2 call sites in 2 addons: [GroupFrame](../addons/GroupFrame.md) (1), [ReportPlayer](../addons/ReportPlayer.md) (1).

<a id="fn-setkickpermission"></a>
### SetKickPermission

`GroupLib.SetKickPermission()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientGroupSetRole` (0x408).

*Used by shipped addons:* 2 call sites in 1 addon: [ContextMenuPlayer](../addons/ContextMenuPlayer.md) (2).

<a id="fn-setinvitepermission"></a>
### SetInvitePermission

`GroupLib.SetInvitePermission()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientGroupSetRole` (0x408).

*Used by shipped addons:* 2 call sites in 1 addon: [ContextMenuPlayer](../addons/ContextMenuPlayer.md) (2).

<a id="fn-setlootrules"></a>
### SetLootRules

`GroupLib.SetLootRules()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientGroupLootRulesChange` (0x42E).

*Used by shipped addons:* 6 call sites in 2 addons: [RaidFrameMasterLoot](../addons/RaidFrameMasterLoot.md) (4), [GroupFrame](../addons/GroupFrame.md) (2).

<a id="fn-getlootrules"></a>
### GetLootRules

`GroupLib.GetLootRules()`

*Docs flags:* Incomplete

*Used by shipped addons:* 11 call sites in 3 addons: [GroupFrame](../addons/GroupFrame.md) (5), [RaidFrameMasterLoot](../addons/RaidFrameMasterLoot.md) (5), [RaidFrameBase](../addons/RaidFrameBase.md) (1).

<a id="fn-getinstancedifficulty"></a>
### GetInstanceDifficulty

`GroupLib.GetInstanceDifficulty()`

*Docs flags:* Incomplete

*Used by shipped addons:* 4 call sites in 1 addon: [GroupFrame](../addons/GroupFrame.md) (4).

<a id="fn-setinstancedifficulty"></a>
### SetInstanceDifficulty

`GroupLib.SetInstanceDifficulty()`

*Docs flags:* Incomplete

*Client binary trace:* sends `Msg_0x412` (0x412).

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-acceptmentoring"></a>
### AcceptMentoring

`GroupLib.AcceptMentoring()`

*Docs flags:* Incomplete

*Client binary trace:* sends `Msg_0x43E` (0x43E).

*Used by shipped addons:* 3 call sites in 2 addons: [GroupFrame](../addons/GroupFrame.md) (2), [ContextMenuPlayer](../addons/ContextMenuPlayer.md) (1).

<a id="fn-cancelmentoring"></a>
### CancelMentoring

`GroupLib.CancelMentoring()`

*Docs flags:* Incomplete

*Client binary trace:* sends `Msg_0x43B` (0x43B).

*Used by shipped addons:* 3 call sites in 2 addons: [GroupFrame](../addons/GroupFrame.md) (2), [ContextMenuPlayer](../addons/ContextMenuPlayer.md) (1).

<a id="fn-getmentoringlist"></a>
### GetMentoringList

`GroupLib.GetMentoringList()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [GroupFrame](../addons/GroupFrame.md) (2).

<a id="fn-setready"></a>
### SetReady

`GroupLib.SetReady()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientGroupSetRole` (0x408).

*Used by shipped addons:* 2 call sites in 1 addon: [RaidFrameReady](../addons/RaidFrameReady.md) (2).

<a id="fn-setroledps"></a>
### SetRoleDPS

`GroupLib.SetRoleDPS()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientGroupSetRole` (0x408).

*Used by shipped addons:* 3 call sites in 2 addons: [RaidFrameLeaderOptions](../addons/RaidFrameLeaderOptions.md) (2), [RaidFrameBase](../addons/RaidFrameBase.md) (1).

<a id="fn-setrolehealer"></a>
### SetRoleHealer

`GroupLib.SetRoleHealer()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientGroupSetRole` (0x408).

*Used by shipped addons:* 3 call sites in 2 addons: [RaidFrameLeaderOptions](../addons/RaidFrameLeaderOptions.md) (2), [RaidFrameBase](../addons/RaidFrameBase.md) (1).

<a id="fn-setroletank"></a>
### SetRoleTank

`GroupLib.SetRoleTank()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientGroupSetRole` (0x408).

*Used by shipped addons:* 3 call sites in 2 addons: [RaidFrameLeaderOptions](../addons/RaidFrameLeaderOptions.md) (2), [RaidFrameBase](../addons/RaidFrameBase.md) (1).

<a id="fn-setraidassistant"></a>
### SetRaidAssistant

`GroupLib.SetRaidAssistant()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientGroupSetRole` (0x408).

*Used by shipped addons:* 2 call sites in 1 addon: [RaidFrameLeaderOptions](../addons/RaidFrameLeaderOptions.md) (2).

<a id="fn-setmaintank"></a>
### SetMainTank

`GroupLib.SetMainTank()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientGroupSetRole` (0x408).

*Used by shipped addons:* 2 call sites in 1 addon: [RaidFrameLeaderOptions](../addons/RaidFrameLeaderOptions.md) (2).

<a id="fn-setmainassist"></a>
### SetMainAssist

`GroupLib.SetMainAssist()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientGroupSetRole` (0x408).

*Used by shipped addons:* 2 call sites in 1 addon: [RaidFrameLeaderOptions](../addons/RaidFrameLeaderOptions.md) (2).

<a id="fn-setrolelocked"></a>
### SetRoleLocked

`GroupLib.SetRoleLocked()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientGroupSetRole` (0x408).

*Used by shipped addons:* 2 call sites in 1 addon: [RaidFrameLeaderOptions](../addons/RaidFrameLeaderOptions.md) (2).

<a id="fn-setcanmark"></a>
### SetCanMark

`GroupLib.SetCanMark()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientGroupSetRole` (0x408).

*Used by shipped addons:* 2 call sites in 1 addon: [ContextMenuPlayer](../addons/ContextMenuPlayer.md) (2).

<a id="fn-readycheck"></a>
### ReadyCheck

`GroupLib.ReadyCheck()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientGroupSendReadyCheck` (0x44A).

*Used by shipped addons:* 2 call sites in 2 addons: [RaidFrameBase](../addons/RaidFrameBase.md) (1), [RaidFrameReady](../addons/RaidFrameReady.md) (1).

<a id="fn-converttoraid"></a>
### ConvertToRaid

`GroupLib.ConvertToRaid()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientGroupFlagsChanged` (0x406).

*Used by shipped addons:* 1 call site in 1 addon: [GroupFrame](../addons/GroupFrame.md) (1).

<a id="fn-ininstance"></a>
### InInstance

`GroupLib.InInstance()`

*Docs flags:* Incomplete

*Used by shipped addons:* 4 call sites in 2 addons: [GroupFrame](../addons/GroupFrame.md) (3), [ChatLog](../addons/ChatLog.md) (1).

<a id="fn-closementoringdialog"></a>
### CloseMentoringDialog

`GroupLib.CloseMentoringDialog()`

*Docs flags:* Incomplete

*Client binary trace:* fires [Group_Operation_Result](../events/G.md#ev-group-operation-result).

*Used by shipped addons:* 1 call site in 1 addon: [GroupFrame](../addons/GroupFrame.md) (1).

<a id="fn-join"></a>
### Join

`GroupLib.Join()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientGroupRequestJoin` (0x422).

*Used by shipped addons:* 2 call sites in 1 addon: [ContextMenuPlayer](../addons/ContextMenuPlayer.md) (2).

<a id="fn-acceptrequest"></a>
### AcceptRequest

`GroupLib.AcceptRequest()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientGroupRequestJoinResponse` (0x453).

*Used by shipped addons:* 1 call site in 1 addon: [GroupFrame](../addons/GroupFrame.md) (1).

<a id="fn-denyrequest"></a>
### DenyRequest

`GroupLib.DenyRequest()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientGroupRequestJoinResponse` (0x453).

*Used by shipped addons:* 1 call site in 1 addon: [GroupFrame](../addons/GroupFrame.md) (1).

<a id="fn-closementoringaoidialog"></a>
### CloseMentoringAOIDialog

`GroupLib.CloseMentoringAOIDialog()`

*Docs flags:* Incomplete

*Client binary trace:* sends `Msg_0x439` (0x439).

*Used by shipped addons:* 1 call site in 1 addon: [GroupFrame](../addons/GroupFrame.md) (1).

<a id="fn-setjoinrequestmethod"></a>
### SetJoinRequestMethod

`GroupLib.SetJoinRequestMethod()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientGroupFlagsChanged` (0x406).

*Used by shipped addons:* 1 call site in 1 addon: [GroupFrame](../addons/GroupFrame.md) (1).

<a id="fn-getjoinrequestmethod"></a>
### GetJoinRequestMethod

`GroupLib.GetJoinRequestMethod()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [GroupFrame](../addons/GroupFrame.md) (1).

<a id="fn-setreferralmethod"></a>
### SetReferralMethod

`GroupLib.SetReferralMethod()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientGroupFlagsChanged` (0x406).

*Used by shipped addons:* 1 call site in 1 addon: [GroupFrame](../addons/GroupFrame.md) (1).

<a id="fn-getreferralmethod"></a>
### GetReferralMethod

`GroupLib.GetReferralMethod()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [GroupFrame](../addons/GroupFrame.md) (1).

<a id="fn-swaporder"></a>
### SwapOrder

`GroupLib.SwapOrder()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-gotogroupinstance"></a>
### GotoGroupInstance

`GroupLib.GotoGroupInstance()`

*Docs flags:* Incomplete

*Client binary trace:* sends `Msg_0x411` (0x411).

*Used by shipped addons:* 2 call sites in 2 addons: [GroupFrame](../addons/GroupFrame.md) (1), [RaidFrameBase](../addons/RaidFrameBase.md) (1).

<a id="fn-ismemberingroupinstance"></a>
### IsMemberInGroupInstance

`GroupLib.IsMemberInGroupInstance()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [AdventureNorthernWilds](../addons/AdventureNorthernWilds.md) (1).

<a id="fn-ininstancewithmember"></a>
### InInstanceWithMember

`GroupLib.InInstanceWithMember()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-isreadycheckoncooldown"></a>
### IsReadyCheckOnCooldown

`GroupLib.IsReadyCheckOnCooldown()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 2 addons: [RaidFrameBase](../addons/RaidFrameBase.md) (2), [RaidFrameReady](../addons/RaidFrameReady.md) (1).

<a id="fn-cangotogroupinstance"></a>
### CanGotoGroupInstance

`GroupLib.CanGotoGroupInstance()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [GroupFrame](../addons/GroupFrame.md) (1).

<a id="fn-getmembervisibility"></a>
### GetMemberVisibility

`GroupLib.GetMemberVisibility()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [GroupFrame](../addons/GroupFrame.md) (1).

<a id="fn-prepareinfractionreportinvite"></a>
### PrepareInfractionReportInvite

`GroupLib.PrepareInfractionReportInvite()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [ReportPlayer](../addons/ReportPlayer.md) (1).

<a id="fn-setorder"></a>
### SetOrder

`GroupLib.SetOrder()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getprimelevelachieved"></a>
### GetPrimeLevelAchieved

`GroupLib.GetPrimeLevelAchieved()`

*Docs flags:* Undocumented

*Used by shipped addons:* 2 call sites in 1 addon: [MatchMaker](../addons/MatchMaker.md) (2).

## Event reference

Full entries (registering addons, server trace) are in [events.md](../events.md).

<a id="ev-group-changed"></a>
### Group_Changed


[Full entry →](../events/G.md#ev-group-changed)

<a id="ev-group-invite-declined"></a>
### Group_Invite_Declined

Outputs the refused invitation to a group invite.

- `tTableRef` *Table* Table reference to the invited player from the current context.

[Full entry →](../events/G.md#ev-group-invite-declined)

<a id="ev-group-other-promoted"></a>
### Group_Other_Promoted

Outputs the promotion of a group member.

- `tTableRef` *Table* Table reference to the player from the current context.

[Full entry →](../events/G.md#ev-group-other-promoted)

<a id="ev-group-player-promoted"></a>
### Group_Player_Promoted


[Full entry →](../events/G.md#ev-group-player-promoted)

<a id="ev-group-disbanded"></a>
### Group_Disbanded

Handles the output of a group leave and if the group empties and disbands.

- `nReason` *Integer* The reason for the group leave. This can be a kick or a leave.
- `nGroupMemberIndex` *Integer* The affected group member's index in the group.
- `nGroupActorIndex` *Integer* The kicker actor member's index in the group.

[Full entry →](../events/G.md#ev-group-disbanded)

<a id="ev-group-other-joined"></a>
### Group_Other_Joined

- `nTableRef` *Lua Table* 

[Full entry →](../events/G.md#ev-group-other-joined)

<a id="ev-group-player-joined"></a>
### Group_Player_Joined


[Full entry →](../events/G.md#ev-group-player-joined)

<a id="ev-group-other-left"></a>
### Group_Other_Left

- `nTableRef` *Lua Table* 

[Full entry →](../events/G.md#ev-group-other-left)

<a id="ev-group-player-left"></a>
### Group_Player_Left


[Full entry →](../events/G.md#ev-group-player-left)

<a id="ev-group-acceptinvite"></a>
### Group_AcceptInvite


[Full entry →](../events/G.md#ev-group-acceptinvite)

<a id="ev-group-declineinvite"></a>
### Group_DeclineInvite


[Full entry →](../events/G.md#ev-group-declineinvite)

<a id="ev-group-invite-result"></a>
### Group_Invite_Result

- `nTableRef` *Lua Table* 

[Full entry →](../events/G.md#ev-group-invite-result)

<a id="ev-group-invited"></a>
### Group_Invited

- `nTableRef` *Lua Table* 

[Full entry →](../events/G.md#ev-group-invited)

<a id="ev-group-questlist"></a>
### Group_QuestList

- `unitId` *Unit* 
- `nTableRef` *Lua Table* 

[Full entry →](../events/G.md#ev-group-questlist)

## Undocumented functions

These names are missing from the bundled docs but appear in the client binary's Lua registration table for GroupLib or are called by shipped addons. They are listed in the function reference with the *Undocumented* flag; signatures are unknown, so check shipped addon usage.

[`GetPrimeLevelAchieved`](#fn-getprimelevelachieved)

## Enumerations

- **GroupLib.Result**: `PlayerNotFound`, `RealmNotFound`, `Sent`, `Accepted`, `Declined`, `NoPermissions`, `Grouped`, `Pending`, `ExpiredInviter`, `IsInvited`, `InvitedYou`, `Full`, `RoleFull`, `NoInvitingSelf`, `ExpiredInvitee`, `ServerControlled`, `GroupNotFound`, `NotAcceptingRequests`, `Busy`, `SentToLeader`, `LeaderOffline`, `WrongFaction`, `PrivilegeRestricted`
- **GroupLib.LootThreshold**: `Average`, `Good`, `Excellent`, `Superb`, `Legendary`, `Inferior`, `Artifact`
- **GroupLib.LootRule**: `FreeForAll`, `RoundRobin`, `NeedBeforeGreed`, `Master`
- **GroupLib.RemoveReason**: `Left`, `Kicked`, `Disconnected`, `Disband`, `RemovedByServer`, `VoteKicked`
- **GroupLib.ActionResult**: `LeaveSuccess`, `LeaveFailed`, `DisbandSuccess`, `DisbandFailed`, `KickSuccess`, `KickFailed`, `PromoteSuccess`, `PromoteFailed`, `FlagsSuccess`, `FlagsFailed`, `MemberFlagsSuccess`, `MemberFlagsFailed`, `NotInGroup`, `ChangeSettingsFailed`, `ChangeSettingsSuccess`, `MentoringInvalidMentor`, `MentoringInvalidMentee`, `InvalidGroup`, `MentoringSelf`, `ReadyCheckFailed`, `MentoringNotAllowed`, `MarkingNotPermitted`, `InvalidMarkIndex`, `InvalidMarkTarget`, `MentoringInCombat`, `MentoringLowestLevel`, `MentoringNoAction`, `OrderInvalidMember`, `OrderFailedLeader`, `AlreadyInGroupInstance`, `OrderFailedInUse`
- **GroupLib.Difficulty**: `Normal`, `Veteran`, `Count`
- **GroupLib.HarvestLootRule**: `RoundRobin`, `FirstTagger`
- **GroupLib.InvitationMethod**: `Open`, `Neutral`, `Closed`
