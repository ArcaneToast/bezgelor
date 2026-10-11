# RaidFrameBase

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Raid frames: member health and shields, roles, marks, ready check, master-loot indicator, leave group and go to instance.

*Files:* `RaidFrameBase.lua`, `RaidFrameBase.xml`, `toc.xml` · 1173 lines of Lua

## Server-driven state it needs

- Group_Join/Left/Add/Remove, Group_FlagsChanged, Group_MemberFlagsChanged(idx, bFromPromotion, tChangedFlags), Group_LootRulesChanged, Group_SetMark
- GroupLib.GetGroupMember and GetUnitForGroupMember; MasterLootUpdate

## Notable logic

- Shown only when GroupLib.InRaid(); role buttons call GroupLib.SetRoleTank, SetRoleHealer and SetRoleDPS; ReadyCheck honours IsReadyCheckOnCooldown

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [CharacterCreated](../events/C.md#ev-charactercreated) | traced (direct) | ServerPlayerCreate |
| [GenericEvent_Raid_UncheckLeaderOptions](../events/G.md#ev-genericevent-raid-uncheckleaderoptions) | addon (Lua generic event) |  |
| [GenericEvent_Raid_UncheckMasterLoot](../events/G.md#ev-genericevent-raid-uncheckmasterloot) | addon (Lua generic event) |  |
| [Group_Add](../events/G.md#ev-group-add) | traced (direct) | ServerGroupMemberAdd |
| [Group_FlagsChanged](../events/G.md#ev-group-flagschanged) | traced (direct) | ServerGroupFlagsChanged |
| [Group_Join](../events/G.md#ev-group-join) | traced (direct) | ServerGroupJoin |
| [Group_Left](../events/G.md#ev-group-left) | traced (direct) | ServerGroupLeave, ServerGroupJoin |
| [Group_LootRulesChanged](../events/G.md#ev-group-lootruleschanged) | traced (direct) | ServerGroupLootRulesChange |
| [Group_MemberFlagsChanged](../events/G.md#ev-group-memberflagschanged) | traced (direct) | ServerGroupMemberFlagsChanged |
| [Group_Remove](../events/G.md#ev-group-remove) | traced (direct) | ServerGroupRemove |
| [Group_SetMark](../events/G.md#ev-group-setmark) | traced (direct) | Msg_0x431, ServerGroupJoin |
| [MasterLootUpdate](../events/M.md#ev-masterlootupdate) | unknown |  |
| [NextFrame](../events/N.md#ev-nextframe) | client-internal |  |
| [UnitCreated](../events/U.md#ev-unitcreated) | client-internal |  |
| [UnitDestroyed](../events/U.md#ev-unitdestroyed) | traced (direct) | ServerLootGrant, ServerChangeWorld, ServerEntityDestroy |
| [UnitEnteredCombat](../events/U.md#ev-unitenteredcombat) | inferred from naming | ServerUnitEnteredCombat |
| [WindowManagementReady](../events/W.md#ev-windowmanagementready) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[GenericEvent_NewContextMenuPlayer](../events/G.md#ev-genericevent-newcontextmenuplayer), [GenericEvent_NewContextMenuPlayerDetailed](../events/G.md#ev-genericevent-newcontextmenuplayerdetailed), [GenericEvent_Raid_ToggleLeaderOptions](../events/G.md#ev-genericevent-raid-toggleleaderoptions), [GenericEvent_Raid_ToggleMasterLoot](../events/G.md#ev-genericevent-raid-togglemasterloot), [GenericEvent_ToggleGroupBag](../events/G.md#ev-genericevent-togglegroupbag), [WindowManagementAdd](../events/W.md#ev-windowmanagementadd), [WindowManagementRegister](../events/W.md#ev-windowmanagementregister)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 27 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 6 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 17 |  |
| [Button](../libraries/Button.md) | [AttachWindow](../libraries/Button.md#m-attachwindow) | 1 |  |
| [Button](../libraries/Button.md) | [IsChecked](../libraries/Button.md#m-ischecked) | 9 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 16 |  |
| [EditBox](../libraries/EditBox.md) | [SetPrompt](../libraries/EditBox.md#m-setprompt) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [GetMasterLoot](../libraries/GameLib.md#fn-getmasterloot) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerUnit](../libraries/GameLib.md#fn-getplayerunit) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [IsTextValid](../libraries/GameLib.md#fn-istextvalid) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [SetTargetUnit](../libraries/GameLib.md#fn-settargetunit) | 1 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 11 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 6 |  |
| [GroupLib](../libraries/GroupLib.md) | [GetGroupMember](../libraries/GroupLib.md#fn-getgroupmember) | 8 |  |
| [GroupLib](../libraries/GroupLib.md) | [GetLootRules](../libraries/GroupLib.md#fn-getlootrules) | 1 |  |
| [GroupLib](../libraries/GroupLib.md) | [GetMemberCount](../libraries/GroupLib.md#fn-getmembercount) | 4 |  |
| [GroupLib](../libraries/GroupLib.md) | [GetUnitForGroupMember](../libraries/GroupLib.md#fn-getunitforgroupmember) | 4 |  |
| [GroupLib](../libraries/GroupLib.md) | [GotoGroupInstance](../libraries/GroupLib.md#fn-gotogroupinstance) | 1 | Msg_0x411 |
| [GroupLib](../libraries/GroupLib.md) | [InRaid](../libraries/GroupLib.md#fn-inraid) | 14 |  |
| [GroupLib](../libraries/GroupLib.md) | [IsReadyCheckOnCooldown](../libraries/GroupLib.md#fn-isreadycheckoncooldown) | 2 |  |
| [GroupLib](../libraries/GroupLib.md) | [LeaveGroup](../libraries/GroupLib.md#fn-leavegroup) | 1 | ClientGroupLeave |
| [GroupLib](../libraries/GroupLib.md) | [ReadyCheck](../libraries/GroupLib.md#fn-readycheck) | 1 | ClientGroupSendReadyCheck |
| [GroupLib](../libraries/GroupLib.md) | [SetRoleDPS](../libraries/GroupLib.md#fn-setroledps) | 1 | ClientGroupSetRole |
| [GroupLib](../libraries/GroupLib.md) | [SetRoleHealer](../libraries/GroupLib.md#fn-setrolehealer) | 1 | ClientGroupSetRole |
| [GroupLib](../libraries/GroupLib.md) | [SetRoleTank](../libraries/GroupLib.md#fn-setroletank) | 1 | ClientGroupSetRole |
| [ProgressBar](../libraries/ProgressBar.md) | [SetFullSprite](../libraries/ProgressBar.md#m-setfullsprite) | 3 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetMax](../libraries/ProgressBar.md#m-setmax) | 7 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetProgress](../libraries/ProgressBar.md#m-setprogress) | 12 |  |
| [Unit](../libraries/Unit.md) | [GetAbsorptionMax](../libraries/Unit.md#m-getabsorptionmax) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetAbsorptionValue](../libraries/Unit.md#m-getabsorptionvalue) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetFocus](../libraries/Unit.md#m-getfocus) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetHealth](../libraries/Unit.md#m-gethealth) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetMaxFocus](../libraries/Unit.md#m-getmaxfocus) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetMaxHealth](../libraries/Unit.md#m-getmaxhealth) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetShieldCapacity](../libraries/Unit.md#m-getshieldcapacity) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetShieldCapacityMax](../libraries/Unit.md#m-getshieldcapacitymax) | 1 |  |
| [Unit](../libraries/Unit.md) | [IsInYourGroup](../libraries/Unit.md#m-isinyourgroup) | 3 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 4 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 7 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 1 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 15 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 76 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 9 |  |
| [Window](../libraries/Window.md) | [GetAnchorPoints](../libraries/Window.md#m-getanchorpoints) | 13 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 8 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 6 |  |
| [Window](../libraries/Window.md) | [GetHeight](../libraries/Window.md#m-getheight) | 6 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 5 |  |
| [Window](../libraries/Window.md) | [GetOriginalLocation](../libraries/Window.md#m-getoriginallocation) | 3 |  |
| [Window](../libraries/Window.md) | [GetParent](../libraries/Window.md#m-getparent) | 2 |  |
| [Window](../libraries/Window.md) | [GetText](../libraries/Window.md#m-gettext) | 2 |  |
| [Window](../libraries/Window.md) | [GetWidth](../libraries/Window.md#m-getwidth) | 1 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 1 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 15 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 12 |  |
| [Window](../libraries/Window.md) | [SetAnchorPoints](../libraries/Window.md#m-setanchorpoints) | 13 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 11 |  |
| [Window](../libraries/Window.md) | [SetFocus](../libraries/Window.md#m-setfocus) | 1 |  |
| [Window](../libraries/Window.md) | [SetName](../libraries/Window.md#m-setname) | 3 |  |
| [Window](../libraries/Window.md) | [SetSizingMaximum](../libraries/Window.md#m-setsizingmaximum) | 2 |  |
| [Window](../libraries/Window.md) | [SetSizingMinimum](../libraries/Window.md#m-setsizingminimum) | 2 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 8 |  |
| [Window](../libraries/Window.md) | [SetStyle](../libraries/Window.md#m-setstyle) | 2 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 13 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 2 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 19 |  |
| [WindowLocation](../libraries/WindowLocation.md) | [GetOffsets](../libraries/WindowLocation.md#m-getoffsets) | 3 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonCheck` (17), `ButtonUncheck` (17), `ButtonSignal` (12), `EditBoxChanged` (1), `WindowClosed` (1)
