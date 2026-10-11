# RaidFrameLeaderOptions

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Raid leader management grid: promote, kick, assistant, main tank and main assist, and role locking.

*Files:* `RaidFrameLeaderOptions.lua`, `RaidFrameLeaderOptions.xml`, `toc.xml` · 264 lines of Lua

## Notable logic

- Calls GroupLib.Promote, Kick, SetRaidAssistant, SetMainTank, SetMainAssist, SetRoleLocked and the SetRole* functions; available when GroupLib.AmILeader()

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [GenericEvent_Raid_ToggleLeaderOptions](../events/G.md#ev-genericevent-raid-toggleleaderoptions) | addon (Lua generic event) |  |
| [Group_Remove](../events/G.md#ev-group-remove) | traced (direct) | ServerGroupRemove |

## Events it fires (Event_FireGenericEvent)

[GenericEvent_Raid_UncheckLeaderOptions](../events/G.md#ev-genericevent-raid-uncheckleaderoptions)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [CreateTimer](../libraries/Apollo.md#fn-createtimer) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 3 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterTimerHandler](../libraries/Apollo.md#fn-registertimerhandler) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [StartTimer](../libraries/Apollo.md#fn-starttimer) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [StopTimer](../libraries/Apollo.md#fn-stoptimer) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [StringLength](../libraries/Apollo.md#fn-stringlength) | 1 |  |
| [Button](../libraries/Button.md) | [AttachWindow](../libraries/Button.md#m-attachwindow) | 1 |  |
| [Button](../libraries/Button.md) | [IsChecked](../libraries/Button.md#m-ischecked) | 1 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 8 |  |
| [ChatSystemLib](../libraries/ChatSystemLib.md) | [PostOnChannel](../libraries/ChatSystemLib.md#fn-postonchannel) | 1 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 1 |  |
| [GroupLib](../libraries/GroupLib.md) | [AmILeader](../libraries/GroupLib.md#fn-amileader) | 1 |  |
| [GroupLib](../libraries/GroupLib.md) | [GetGroupMember](../libraries/GroupLib.md#fn-getgroupmember) | 2 |  |
| [GroupLib](../libraries/GroupLib.md) | [GetMemberCount](../libraries/GroupLib.md#fn-getmembercount) | 4 |  |
| [GroupLib](../libraries/GroupLib.md) | [InRaid](../libraries/GroupLib.md#fn-inraid) | 1 |  |
| [GroupLib](../libraries/GroupLib.md) | [Kick](../libraries/GroupLib.md#fn-kick) | 1 | ClientGroupKick |
| [GroupLib](../libraries/GroupLib.md) | [Promote](../libraries/GroupLib.md#fn-promote) | 1 | ClientGroupPromote |
| [GroupLib](../libraries/GroupLib.md) | [SetMainAssist](../libraries/GroupLib.md#fn-setmainassist) | 2 | ClientGroupSetRole |
| [GroupLib](../libraries/GroupLib.md) | [SetMainTank](../libraries/GroupLib.md#fn-setmaintank) | 2 | ClientGroupSetRole |
| [GroupLib](../libraries/GroupLib.md) | [SetRaidAssistant](../libraries/GroupLib.md#fn-setraidassistant) | 2 | ClientGroupSetRole |
| [GroupLib](../libraries/GroupLib.md) | [SetRoleDPS](../libraries/GroupLib.md#fn-setroledps) | 2 | ClientGroupSetRole |
| [GroupLib](../libraries/GroupLib.md) | [SetRoleHealer](../libraries/GroupLib.md#fn-setrolehealer) | 2 | ClientGroupSetRole |
| [GroupLib](../libraries/GroupLib.md) | [SetRoleLocked](../libraries/GroupLib.md#fn-setrolelocked) | 2 | ClientGroupSetRole |
| [GroupLib](../libraries/GroupLib.md) | [SetRoleTank](../libraries/GroupLib.md#fn-setroletank) | 2 | ClientGroupSetRole |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 1 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 3 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 1 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 2 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 35 |  |
| [Window](../libraries/Window.md) | [FindChildByUserData](../libraries/Window.md#m-findchildbyuserdata) | 1 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 14 |  |
| [Window](../libraries/Window.md) | [GetHeight](../libraries/Window.md#m-getheight) | 1 |  |
| [Window](../libraries/Window.md) | [GetText](../libraries/Window.md#m-gettext) | 2 |  |
| [Window](../libraries/Window.md) | [GetWidth](../libraries/Window.md#m-getwidth) | 2 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 5 |  |
| [Window](../libraries/Window.md) | [IsVisible](../libraries/Window.md#m-isvisible) | 1 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 9 |  |
| [Window](../libraries/Window.md) | [SetSizingMaximum](../libraries/Window.md#m-setsizingmaximum) | 1 |  |
| [Window](../libraries/Window.md) | [SetSizingMinimum](../libraries/Window.md#m-setsizingminimum) | 1 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 1 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 2 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 2 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 4 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonCheck` (7), `ButtonUncheck` (7), `ButtonSignal` (3), `EditBoxChanged` (1)
