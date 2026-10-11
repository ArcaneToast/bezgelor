# RaidFrameReady

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Ready-check popup ('Are you ready?') and the live results bar for groups and raids.

*Files:* `RaidFrameReady.lua`, `RaidFrameReady.xml`, `toc.xml` · 207 lines of Lua

## Server-driven state it needs

- Group_ReadyCheck(nMemberIdx, strMessage), Group_ReadyCheckCooldownExpired
- GroupLib.GetGroupMember(i).bHasSetReady / bReady, GroupLib.GetMemberCount, GroupLib.IsReadyCheckOnCooldown

## Notable logic

- /readycheck calls GroupLib.ReadyCheck(message) (traced: ClientGroupSendReadyCheck). 0x44c ServerGroupSendReadyCheck -> Group_ReadyCheck.
- The Yes/No buttons call GroupLib.SetReady(bool), which is traced to ClientGroupSetRole (depth 0). Ready state travels on the set-role message.
- Fixed client timers: the popup auto-closes after 14 seconds and the results bar is force-closed after 16 seconds. Results are polled every 0.25 seconds from member bHasSetReady/bReady, so the server must update member flags.
- When every member has bHasSetReady, the check ends early. The success or failure summary is posted to the party channel.
- On CharacterCreated, if a check is on cooldown or someone else has set ready and the local player has not, it calls SetReady(false).

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [CharacterCreated](../events/C.md#ev-charactercreated) | traced (direct) | ServerPlayerCreate |
| [Group_ReadyCheck](../events/G.md#ev-group-readycheck) | traced (direct) | ServerGroupSendReadyCheck |
| [Group_ReadyCheckCooldownExpired](../events/G.md#ev-group-readycheckcooldownexpired) | unknown |  |

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [CreateTimer](../libraries/Apollo.md#fn-createtimer) | 3 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 9 |  |
| [Apollo](../libraries/Apollo.md) | [GetTextWidth](../libraries/Apollo.md#fn-gettextwidth) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 3 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterSlashCommand](../libraries/Apollo.md#fn-registerslashcommand) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterTimerHandler](../libraries/Apollo.md#fn-registertimerhandler) | 3 |  |
| [Apollo](../libraries/Apollo.md) | [StartTimer](../libraries/Apollo.md#fn-starttimer) | 3 |  |
| [Apollo](../libraries/Apollo.md) | [StopTimer](../libraries/Apollo.md#fn-stoptimer) | 7 |  |
| [ChatSystemLib](../libraries/ChatSystemLib.md) | [PostOnChannel](../libraries/ChatSystemLib.md#fn-postonchannel) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerUnit](../libraries/GameLib.md#fn-getplayerunit) | 2 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 5 |  |
| [GroupLib](../libraries/GroupLib.md) | [GetGroupMember](../libraries/GroupLib.md#fn-getgroupmember) | 4 |  |
| [GroupLib](../libraries/GroupLib.md) | [GetMemberCount](../libraries/GroupLib.md#fn-getmembercount) | 3 |  |
| [GroupLib](../libraries/GroupLib.md) | [IsReadyCheckOnCooldown](../libraries/GroupLib.md#fn-isreadycheckoncooldown) | 1 |  |
| [GroupLib](../libraries/GroupLib.md) | [ReadyCheck](../libraries/GroupLib.md#fn-readycheck) | 1 | ClientGroupSendReadyCheck |
| [GroupLib](../libraries/GroupLib.md) | [SetReady](../libraries/GroupLib.md#fn-setready) | 2 | ClientGroupSetRole |
| [MLWindow](../libraries/MLWindow.md) | [SetAML](../libraries/MLWindow.md#m-setaml) | 1 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetHeightToContentHeight](../libraries/MLWindow.md#m-setheighttocontentheight) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 1 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 6 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 9 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 2 |  |
| [Window](../libraries/Window.md) | [GetWidth](../libraries/Window.md#m-getwidth) | 1 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 1 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 7 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 4 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 2 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonSignal` (3), `WindowClosed` (1)
