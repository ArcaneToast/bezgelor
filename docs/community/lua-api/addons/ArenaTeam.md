# ArenaTeam

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Arena team roster and info (2v2, 3v3 and 5v5) and arena team registration.

*Files:* `ArenaTeam.lua`, `ArenaTeam.xml`, `ArenaTeamRegister.lua`, `ArenaTeamRegister.xml`, `toc.xml` · 819 lines of Lua

## Server-driven state it needs

- Opened from MatchMaker: Event_ShowArenaInfo(eTeamType, tPos) or GenericEvent_RegisterArenaTeam(eTeamType, tPos). It looks up the GetGuilds() entry whose GetType() == eTeamType (GuildType_ArenaTeam_2v2/3v3/5v5).
- guild:GetPvpRatings() via GuildPvp (traced from ServerGuildPvpStatsUpdate). The roster comes via RequestMembers and GuildRoster.

## Notable logic

- Rank 1 is shown as Leader and every other rank as Member. Promote, Demote and PromoteMaster are available.
- Registration: GuildLib.Create(name, eTeamType), with an intercept registered for the result.
- GuildInvite for arena types is accepted with GuildLib.Accept and declined with GuildLib.Decline.

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [Event_ShowArenaInfo](../events/E.md#ev-event-showarenainfo) | addon (Lua generic event) |  |
| [GenericEvent_RegisterArenaTeam](../events/G.md#ev-genericevent-registerarenateam) | addon (Lua generic event) |  |
| [GuildInvite](../events/G.md#ev-guildinvite) | traced (direct) | ServerGuildInvite |
| [GuildLoaded](../events/G.md#ev-guildloaded) | unknown |  |
| [GuildMemberChange](../events/G.md#ev-guildmemberchange) | traced (direct) | ServerGuildMemberRemove, ServerGuildMemberChange |
| [GuildPvp](../events/G.md#ev-guildpvp) | traced (direct) | ServerGuildPvpStatsUpdate |
| [GuildResult](../events/G.md#ev-guildresult) | traced (direct) | ServerGuildBankTabInventory, ServerGuildResult, ServerGuildResult2 |
| [GuildResultInterceptResponse](../events/G.md#ev-guildresultinterceptresponse) | addon (Lua generic event) |  |
| [GuildRoster](../events/G.md#ev-guildroster) | traced (indirect) | ServerGuildRoster |
| [LFGWindowHasBeenClosed](../events/L.md#ev-lfgwindowhasbeenclosed) | addon (Lua generic event) |  |
| [WindowManagementReady](../events/W.md#ev-windowmanagementready) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[Event_ShowArenaInfo](../events/E.md#ev-event-showarenainfo), [GenericEvent_ReportPlayerArenaInvite](../events/G.md#ev-genericevent-reportplayerarenainvite), [GuildRegistrationWindowChange](../events/G.md#ev-guildregistrationwindowchange), [GuildResultInterceptRequest](../events/G.md#ev-guildresultinterceptrequest), [WindowManagementAdd](../events/W.md#ev-windowmanagementadd), [WindowManagementRegister](../events/W.md#ev-windowmanagementregister)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 36 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 3 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 14 |  |
| [Apollo](../libraries/Apollo.md) | [StringLength](../libraries/Apollo.md#fn-stringlength) | 4 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 2 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Create](../libraries/ApolloTimer.md#fn-create) | 2 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Start](../libraries/ApolloTimer.md#m-start) | 2 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Stop](../libraries/ApolloTimer.md#m-stop) | 3 |  |
| [Button](../libraries/Button.md) | [IsChecked](../libraries/Button.md#m-ischecked) | 3 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 11 |  |
| [CColor](../libraries/CColor.md) | [new](../libraries/CColor.md#fn-new) | 2 |  |
| [EditBox](../libraries/EditBox.md) | [SetMaxTextLength](../libraries/EditBox.md#m-setmaxtextlength) | 1 |  |
| [EditBox](../libraries/EditBox.md) | [SetSel](../libraries/EditBox.md#m-setsel) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerUnit](../libraries/GameLib.md#fn-getplayerunit) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [GetTextTypeMaxLength](../libraries/GameLib.md#fn-gettexttypemaxlength) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [IsTextValid](../libraries/GameLib.md#fn-istextvalid) | 1 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 9 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 7 |  |
| [GridWindow](../libraries/GridWindow.md) | [AddRow](../libraries/GridWindow.md#m-addrow) | 3 |  |
| [GridWindow](../libraries/GridWindow.md) | [EnableRow](../libraries/GridWindow.md#m-enablerow) | 2 |  |
| [GridWindow](../libraries/GridWindow.md) | [GetCellData](../libraries/GridWindow.md#m-getcelldata) | 1 |  |
| [GridWindow](../libraries/GridWindow.md) | [GetCurrentRow](../libraries/GridWindow.md#m-getcurrentrow) | 2 |  |
| [GridWindow](../libraries/GridWindow.md) | [SetCellDoc](../libraries/GridWindow.md#m-setcelldoc) | 3 |  |
| [GridWindow](../libraries/GridWindow.md) | [SetCellImage](../libraries/GridWindow.md#m-setcellimage) | 2 |  |
| [GridWindow](../libraries/GridWindow.md) | [SetCellLuaData](../libraries/GridWindow.md#m-setcellluadata) | 1 |  |
| [GridWindow](../libraries/GridWindow.md) | [SetCurrentRow](../libraries/GridWindow.md#m-setcurrentrow) | 1 |  |
| [GroupLib](../libraries/GroupLib.md) | [AmILeader](../libraries/GroupLib.md#fn-amileader) | 1 |  |
| [GroupLib](../libraries/GroupLib.md) | [GetGroupMember](../libraries/GroupLib.md#fn-getgroupmember) | 1 |  |
| [GroupLib](../libraries/GroupLib.md) | [InGroup](../libraries/GroupLib.md#fn-ingroup) | 1 |  |
| [GroupLib](../libraries/GroupLib.md) | [Invite](../libraries/GroupLib.md#fn-invite) | 1 | ClientGroupInvite |
| [GuildLib](../libraries/GuildLib.md) | [Accept](../libraries/GuildLib.md#fn-accept) | 1 | ClientGuildInviteResponse |
| [GuildLib](../libraries/GuildLib.md) | [Create](../libraries/GuildLib.md#fn-create) | 1 |  |
| [GuildLib](../libraries/GuildLib.md) | [Decline](../libraries/GuildLib.md#fn-decline) | 1 | ClientGuildInviteResponse |
| [GuildLib](../libraries/GuildLib.md) | [GetGuilds](../libraries/GuildLib.md#fn-getguilds) | 2 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenHorz](../libraries/Window.md#m-arrangechildrenhorz) | 1 |  |
| [Window](../libraries/Window.md) | [ClearFocus](../libraries/Window.md#m-clearfocus) | 1 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 13 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 3 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 8 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 73 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 2 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 26 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 4 |  |
| [Window](../libraries/Window.md) | [GetParent](../libraries/Window.md#m-getparent) | 1 |  |
| [Window](../libraries/Window.md) | [GetText](../libraries/Window.md#m-gettext) | 4 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 7 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 3 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 7 |  |
| [Window](../libraries/Window.md) | [SetFocus](../libraries/Window.md#m-setfocus) | 1 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 13 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 2 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 33 |  |
| [Window](../libraries/Window.md) | [ToFront](../libraries/Window.md#m-tofront) | 2 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 2 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 2 |  |

## Window events used in its forms

`ButtonSignal` (24), `WindowClosed` (7), `ButtonCheck` (5), `ButtonUncheck` (4), `GridSelChange` (1), `EditBoxReturn` (1), `EditBoxChanging` (1), `EditBoxChanged` (1), `MouseButtonDown` (1)
