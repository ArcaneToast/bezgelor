# GroupFrame

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Party HUD (GroupDisplay.lua) and leader options menu (GroupDisplayOptions.lua). Covers invite and join-request dialogs, result toasts, member portraits, kick/promote/leave/disband, loot threshold, join/referral methods, mentoring and raid conversion.

*Files:* `GroupDisplay.lua`, `GroupDisplay.xml`, `GroupDisplayOptions.lua`, `GroupDisplayOptions.xml`, `toc.xml` · 2023 lines of Lua

## Server-driven state it needs

- GroupLib.GetInvite() returns the invite roster (strCharacterName, nLevel, ePathType, eClassId, bIsLeader). Also GetGroupMember(i) flags (bCanKick, bCanInvite, bDisconnected, bMainTank, bMainAssist, bRaidAssistant, bIsMentoring, nMenteeIdx), GetLootRules, GetInstanceDifficulty, GetJoinRequestMethod, GetReferralMethod, InRaid, InInstance, AmILeader and CanGotoGroupInstance
- Events: Group_Invited, Group_Invite_Result, Group_JoinRequest, Group_Referral, Group_Request_Result, Group_Join, Group_Add, Group_Remove, Group_Left, Group_MemberFlagsChanged, Group_MemberPromoted, Group_Operation_Result, Group_Updated, Group_FlagsChanged, Group_LootRulesChanged, Group_AcceptInvite, Group_DeclineInvite, Group_Mentor, Group_MentorLeftAOI, Group_ReadyCheck, RaidInfoResponse, MasterLootUpdate

## Notable logic

- The invite dialog shows a 30-second countdown that is purely cosmetic. The client never auto-declines. It closes when the server sends Group_Invite_Result with GroupLib.Result.ExpiredInvitee, or Group_AcceptInvite / Group_DeclineInvite.
- Group size is hardcoded to 5 in the invite roster view (knGroupMax).
- Result codes map to toasts: GroupLib.Result (Sent, NoPermissions, PlayerNotFound, Grouped, Full, RoleFull, Declined, Accepted, Busy, PvPFlagRestriction, and others), GroupLib.ActionResult for Group_Operation_Result, and GroupLib.RemoveReason (Kicked, VoteKicked, Left, and others) for Group_Remove and Group_Left.
- Disband (GroupLib.DisbandGroup) is allowed only for the leader when not in an instance. Leader options are disabled for non-leaders and inside instances.
- Loot threshold and distribution re-send the full set through GroupLib.SetLootRules. Join-request and referral methods use SetJoinRequestMethod / SetReferralMethod (traced: ClientGroupFlagsChanged).
- 'Reset instances' runs the /resetinstances chat command instead of a library call. 'Wrong instance' calls GroupLib.GotoGroupInstance.
- The report-spam button deliberately does not decline the invite, so the invite stays valid for the report.
- Portraits refresh on a 50 ms GroupUpdateTimer while grouped.

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [GenericEvent_AttachWindow_GroupDisplayOptions](../events/G.md#ev-genericevent-attachwindow-groupdisplayoptions) | unknown |  |
| [GenericEvent_InitializeGroupLeaderOptions](../events/G.md#ev-genericevent-initializegroupleaderoptions) | addon (Lua generic event) |  |
| [GenericEvent_ShowConfirmLeaveDisband](../events/G.md#ev-genericevent-showconfirmleavedisband) | addon (Lua generic event) |  |
| [GenericEvent_UpdateGroupLeaderOptions](../events/G.md#ev-genericevent-updategroupleaderoptions) | addon (Lua generic event) |  |
| [Group_AcceptInvite](../events/G.md#ev-group-acceptinvite) | client-internal |  |
| [Group_Add](../events/G.md#ev-group-add) | traced (direct) | ServerGroupMemberAdd |
| [Group_DeclineInvite](../events/G.md#ev-group-declineinvite) | client-internal |  |
| [Group_FlagsChanged](../events/G.md#ev-group-flagschanged) | traced (direct) | ServerGroupFlagsChanged |
| [Group_Invite_Result](../events/G.md#ev-group-invite-result) | traced (direct) | ServerGroupInviteResult |
| [Group_Invited](../events/G.md#ev-group-invited) | traced (direct) | ServerGroupInviteReceived |
| [Group_Join](../events/G.md#ev-group-join) | traced (direct) | ServerGroupJoin |
| [Group_JoinRequest](../events/G.md#ev-group-joinrequest) | traced (direct) | ServerGroupRequestJoinResponse |
| [Group_Left](../events/G.md#ev-group-left) | traced (direct) | ServerGroupLeave, ServerGroupJoin |
| [Group_LootRulesChanged](../events/G.md#ev-group-lootruleschanged) | traced (direct) | ServerGroupLootRulesChange |
| [Group_MemberFlagsChanged](../events/G.md#ev-group-memberflagschanged) | traced (direct) | ServerGroupMemberFlagsChanged |
| [Group_MemberPromoted](../events/G.md#ev-group-memberpromoted) | traced (direct) | ServerGroupPromote |
| [Group_Mentor](../events/G.md#ev-group-mentor) | client-internal |  |
| [Group_MentorLeftAOI](../events/G.md#ev-group-mentorleftaoi) | traced (direct) | Msg_0x43A |
| [Group_Operation_Result](../events/G.md#ev-group-operation-result) | traced (direct) | ServerGroupActionResult |
| [Group_ReadyCheck](../events/G.md#ev-group-readycheck) | traced (direct) | ServerGroupSendReadyCheck |
| [Group_Referral](../events/G.md#ev-group-referral) | traced (direct) | ServerGroupReferral |
| [Group_Remove](../events/G.md#ev-group-remove) | traced (direct) | ServerGroupRemove |
| [Group_Request_Result](../events/G.md#ev-group-request-result) | traced (direct) | ServerGroupRequestJoinResult |
| [Group_Updated](../events/G.md#ev-group-updated) | unknown |  |
| [LootRollUpdate](../events/L.md#ev-lootrollupdate) | inferred from naming | ServerLootRoll |
| [MasterLootUpdate](../events/M.md#ev-masterlootupdate) | unknown |  |
| [RaidInfoResponse](../events/R.md#ev-raidinforesponse) | inferred from naming | ServerRaidInfoResponse |
| [WindowManagementReady](../events/W.md#ev-windowmanagementready) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[GenericEvent_InitializeGroupLeaderOptions](../events/G.md#ev-genericevent-initializegroupleaderoptions), [GenericEvent_NewContextMenuPlayerDetailed](../events/G.md#ev-genericevent-newcontextmenuplayerdetailed), [GenericEvent_ReportPlayerGroupInvite](../events/G.md#ev-genericevent-reportplayergroupinvite), [GenericEvent_ShowConfirmLeaveDisband](../events/G.md#ev-genericevent-showconfirmleavedisband), [GenericEvent_SystemChannelMessage](../events/G.md#ev-genericevent-systemchannelmessage), [GenericEvent_ToggleGroupBag](../events/G.md#ev-genericevent-togglegroupbag), [GenericEvent_UpdateGroupLeaderOptions](../events/G.md#ev-genericevent-updategroupleaderoptions), [WindowManagementAdd](../events/W.md#ev-windowmanagementadd), [WindowManagementRegister](../events/W.md#ev-windowmanagementregister)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [CreateTimer](../libraries/Apollo.md#fn-createtimer) | 8 |  |
| [Apollo](../libraries/Apollo.md) | [DPF](../libraries/Apollo.md#fn-dpf) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 188 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 15 |  |
| [Apollo](../libraries/Apollo.md) | [ParseInput](../libraries/Apollo.md#fn-parseinput) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 29 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterTimerHandler](../libraries/Apollo.md#fn-registertimerhandler) | 7 |  |
| [Apollo](../libraries/Apollo.md) | [StartTimer](../libraries/Apollo.md#fn-starttimer) | 5 |  |
| [Apollo](../libraries/Apollo.md) | [StopTimer](../libraries/Apollo.md#fn-stoptimer) | 11 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 20 |  |
| [Button](../libraries/Button.md) | [AttachWindow](../libraries/Button.md#m-attachwindow) | 2 |  |
| [Button](../libraries/Button.md) | [ChangeArt](../libraries/Button.md#m-changeart) | 1 |  |
| [Button](../libraries/Button.md) | [IsChecked](../libraries/Button.md#m-ischecked) | 2 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 6 |  |
| [ChatSystemLib](../libraries/ChatSystemLib.md) | [PostOnChannel](../libraries/ChatSystemLib.md#fn-postonchannel) | 15 |  |
| [GameLib](../libraries/GameLib.md) | [GetMasterLoot](../libraries/GameLib.md#fn-getmasterloot) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerUnit](../libraries/GameLib.md#fn-getplayerunit) | 4 |  |
| [GameLib](../libraries/GameLib.md) | [GetTargetUnit](../libraries/GameLib.md#fn-gettargetunit) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [SetTargetUnit](../libraries/GameLib.md#fn-settargetunit) | 1 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 13 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 47 |  |
| [GroupLib](../libraries/GroupLib.md) | [AcceptInvite](../libraries/GroupLib.md#fn-acceptinvite) | 1 | ClientGroupInviteResponse |
| [GroupLib](../libraries/GroupLib.md) | [AcceptMentoring](../libraries/GroupLib.md#fn-acceptmentoring) | 2 | Msg_0x43E |
| [GroupLib](../libraries/GroupLib.md) | [AcceptRequest](../libraries/GroupLib.md#fn-acceptrequest) | 1 | ClientGroupRequestJoinResponse |
| [GroupLib](../libraries/GroupLib.md) | [AmILeader](../libraries/GroupLib.md#fn-amileader) | 5 |  |
| [GroupLib](../libraries/GroupLib.md) | [CanGotoGroupInstance](../libraries/GroupLib.md#fn-cangotogroupinstance) | 1 |  |
| [GroupLib](../libraries/GroupLib.md) | [CancelMentoring](../libraries/GroupLib.md#fn-cancelmentoring) | 2 | Msg_0x43B |
| [GroupLib](../libraries/GroupLib.md) | [CloseMentoringAOIDialog](../libraries/GroupLib.md#fn-closementoringaoidialog) | 1 | Msg_0x439 |
| [GroupLib](../libraries/GroupLib.md) | [CloseMentoringDialog](../libraries/GroupLib.md#fn-closementoringdialog) | 1 |  |
| [GroupLib](../libraries/GroupLib.md) | [ConvertToRaid](../libraries/GroupLib.md#fn-converttoraid) | 1 | ClientGroupFlagsChanged |
| [GroupLib](../libraries/GroupLib.md) | [DeclineInvite](../libraries/GroupLib.md#fn-declineinvite) | 1 | ClientGroupInviteResponse |
| [GroupLib](../libraries/GroupLib.md) | [DenyRequest](../libraries/GroupLib.md#fn-denyrequest) | 1 | ClientGroupRequestJoinResponse |
| [GroupLib](../libraries/GroupLib.md) | [DisbandGroup](../libraries/GroupLib.md#fn-disbandgroup) | 1 | ClientGroupLeave |
| [GroupLib](../libraries/GroupLib.md) | [GetGroupMember](../libraries/GroupLib.md#fn-getgroupmember) | 6 |  |
| [GroupLib](../libraries/GroupLib.md) | [GetInstanceDifficulty](../libraries/GroupLib.md#fn-getinstancedifficulty) | 4 |  |
| [GroupLib](../libraries/GroupLib.md) | [GetInvite](../libraries/GroupLib.md#fn-getinvite) | 2 |  |
| [GroupLib](../libraries/GroupLib.md) | [GetJoinRequestMethod](../libraries/GroupLib.md#fn-getjoinrequestmethod) | 1 |  |
| [GroupLib](../libraries/GroupLib.md) | [GetLootRules](../libraries/GroupLib.md#fn-getlootrules) | 5 |  |
| [GroupLib](../libraries/GroupLib.md) | [GetMemberCount](../libraries/GroupLib.md#fn-getmembercount) | 7 |  |
| [GroupLib](../libraries/GroupLib.md) | [GetMemberVisibility](../libraries/GroupLib.md#fn-getmembervisibility) | 1 |  |
| [GroupLib](../libraries/GroupLib.md) | [GetMentoringList](../libraries/GroupLib.md#fn-getmentoringlist) | 2 |  |
| [GroupLib](../libraries/GroupLib.md) | [GetReferralMethod](../libraries/GroupLib.md#fn-getreferralmethod) | 1 |  |
| [GroupLib](../libraries/GroupLib.md) | [GetUnitForGroupMember](../libraries/GroupLib.md#fn-getunitforgroupmember) | 5 |  |
| [GroupLib](../libraries/GroupLib.md) | [GotoGroupInstance](../libraries/GroupLib.md#fn-gotogroupinstance) | 1 | Msg_0x411 |
| [GroupLib](../libraries/GroupLib.md) | [InGroup](../libraries/GroupLib.md#fn-ingroup) | 4 |  |
| [GroupLib](../libraries/GroupLib.md) | [InInstance](../libraries/GroupLib.md#fn-ininstance) | 3 |  |
| [GroupLib](../libraries/GroupLib.md) | [InRaid](../libraries/GroupLib.md#fn-inraid) | 8 |  |
| [GroupLib](../libraries/GroupLib.md) | [Kick](../libraries/GroupLib.md#fn-kick) | 1 | ClientGroupKick |
| [GroupLib](../libraries/GroupLib.md) | [LeaveGroup](../libraries/GroupLib.md#fn-leavegroup) | 1 | ClientGroupLeave |
| [GroupLib](../libraries/GroupLib.md) | [Promote](../libraries/GroupLib.md#fn-promote) | 1 | ClientGroupPromote |
| [GroupLib](../libraries/GroupLib.md) | [SetJoinRequestMethod](../libraries/GroupLib.md#fn-setjoinrequestmethod) | 1 | ClientGroupFlagsChanged |
| [GroupLib](../libraries/GroupLib.md) | [SetLootRules](../libraries/GroupLib.md#fn-setlootrules) | 2 | ClientGroupLootRulesChange |
| [GroupLib](../libraries/GroupLib.md) | [SetReferralMethod](../libraries/GroupLib.md#fn-setreferralmethod) | 1 | ClientGroupFlagsChanged |
| [ProgressBar](../libraries/ProgressBar.md) | [EnableGlow](../libraries/ProgressBar.md#m-enableglow) | 1 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetFloor](../libraries/ProgressBar.md#m-setfloor) | 1 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetMax](../libraries/ProgressBar.md#m-setmax) | 7 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetProgress](../libraries/ProgressBar.md#m-setprogress) | 7 |  |
| [Sound](../libraries/Sound.md) | [Play](../libraries/Sound.md#fn-play) | 3 |  |
| [Unit](../libraries/Unit.md) | [IsMentoring](../libraries/Unit.md#m-ismentoring) | 2 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 6 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 17 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 7 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 2 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 12 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 144 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 8 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 2 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 13 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 2 |  |
| [Window](../libraries/Window.md) | [GetParent](../libraries/Window.md#m-getparent) | 1 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 7 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 7 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 12 |  |
| [Window](../libraries/Window.md) | [IsVisible](../libraries/Window.md#m-isvisible) | 1 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 2 |  |
| [Window](../libraries/Window.md) | [SetAnchorPoints](../libraries/Window.md#m-setanchorpoints) | 6 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 10 |  |
| [Window](../libraries/Window.md) | [SetName](../libraries/Window.md#m-setname) | 1 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 10 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 23 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 20 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 2 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 55 |  |
| [Window](../libraries/Window.md) | [ToFront](../libraries/Window.md#m-tofront) | 3 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 3 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 2 |  |

## Window events used in its forms

`ButtonSignal` (27), `MouseEnter` (15), `MouseExit` (15), `ButtonCheck` (14), `WindowClosed` (3), `MenuSelection_Promote` (1), `MenuSelection_Kick` (1), `MenuSelection_ShowQuests` (1)
