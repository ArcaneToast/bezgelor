# Communities

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Roster and rank management for the player's housing Community (GuildType_Community), shown in the Social panel's housing tab, plus the community invite popup.

*Files:* `CommunitiesMain.lua`, `CommunitiesMain.xml`, `toc.xml` · 909 lines of Lua

## Server-driven state it needs

- The community guild object is passed in by SocialPanel (GenericEvent_InitializeCommunities(wnd, guild)). SocialPanel only enables the button when GetGuilds() contains a GuildType_Community.
- guild:GetRanks() entries carry bValid. Slots with bValid false are skipped, and an 'add rank' slot is shown when valid ranks < #ranks and the player has bRankCreate.
- GuildRoster, GuildMemberChange(guild, tMember), GuildRankChange and GuildInfluenceAndMoney

## Notable logic

- On init it calls RequestMembers(); the code comments that this returns a GuildRoster event. GuildMemberChange with a tMember updates a single row; without one it does a full redraw.
- An offline-time refresh timer runs every 30 s, and alerts display for 3 s.
- Invite, Kick, Promote/Demote, PromoteMaster, Leave/Disband, AddRank/RenameRank/ModifyRank/RemoveRank and SetMemberNoteSelf work as in the guild roster. Invite requires bInvite and CanInvite(GuildType_Community).
- Community invites (GuildInvite with GuildType_Community) are accepted with GuildLib.Accept and declined with GuildLib.Decline.

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [AccountEntitlementUpdate](../events/A.md#ev-accountentitlementupdate) | traced (direct) | ServerAccountEntitlements, ServerAccountEntitlement, ServerEntitlement |
| [CharacterEntitlementUpdate](../events/C.md#ev-characterentitlementupdate) | traced (indirect) | ServerEntitlement, ServerPlayerCreate |
| [GenericEvent_DestroyCommunities](../events/G.md#ev-genericevent-destroycommunities) | addon (Lua generic event) |  |
| [GenericEvent_InitializeCommunities](../events/G.md#ev-genericevent-initializecommunities) | addon (Lua generic event) |  |
| [GuildInfluenceAndMoney](../events/G.md#ev-guildinfluenceandmoney) | inferred from naming | ServerGuildInfluenceAndMoney |
| [GuildInvite](../events/G.md#ev-guildinvite) | traced (direct) | ServerGuildInvite |
| [GuildMemberChange](../events/G.md#ev-guildmemberchange) | traced (direct) | ServerGuildMemberRemove, ServerGuildMemberChange |
| [GuildRankChange](../events/G.md#ev-guildrankchange) | traced (direct) | ServerGuildRankChange |
| [GuildResult](../events/G.md#ev-guildresult) | traced (direct) | ServerGuildBankTabInventory, ServerGuildResult, ServerGuildResult2 |
| [GuildRoster](../events/G.md#ev-guildroster) | traced (indirect) | ServerGuildRoster |

## Events it fires (Event_FireGenericEvent)

[GenericEvent_NewContextMenuPlayer](../events/G.md#ev-genericevent-newcontextmenuplayer), [GenericEvent_ReportPlayerCommunityInvite](../events/G.md#ev-genericevent-reportplayercommunityinvite)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [CreateTimer](../libraries/Apollo.md#fn-createtimer) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 23 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 5 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 10 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterTimerHandler](../libraries/Apollo.md#fn-registertimerhandler) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [StartTimer](../libraries/Apollo.md#fn-starttimer) | 4 |  |
| [Apollo](../libraries/Apollo.md) | [StopTimer](../libraries/Apollo.md#fn-stoptimer) | 4 |  |
| [Apollo](../libraries/Apollo.md) | [StringLength](../libraries/Apollo.md#fn-stringlength) | 3 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 2 |  |
| [Button](../libraries/Button.md) | [AttachWindow](../libraries/Button.md#m-attachwindow) | 5 |  |
| [Button](../libraries/Button.md) | [IsChecked](../libraries/Button.md#m-ischecked) | 13 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 14 |  |
| [EditBox](../libraries/EditBox.md) | [SetMaxTextLength](../libraries/EditBox.md#m-setmaxtextlength) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerUnit](../libraries/GameLib.md#fn-getplayerunit) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [GetTextTypeMaxLength](../libraries/GameLib.md#fn-gettexttypemaxlength) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [IsTextValid](../libraries/GameLib.md#fn-istextvalid) | 1 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 2 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 9 |  |
| [GridWindow](../libraries/GridWindow.md) | [AddRow](../libraries/GridWindow.md#m-addrow) | 2 |  |
| [GridWindow](../libraries/GridWindow.md) | [GetCellData](../libraries/GridWindow.md#m-getcelldata) | 2 |  |
| [GridWindow](../libraries/GridWindow.md) | [GetCellLuaData](../libraries/GridWindow.md#m-getcellluadata) | 1 |  |
| [GridWindow](../libraries/GridWindow.md) | [GetCurrentRow](../libraries/GridWindow.md#m-getcurrentrow) | 2 |  |
| [GridWindow](../libraries/GridWindow.md) | [SetCellDoc](../libraries/GridWindow.md#m-setcelldoc) | 6 |  |
| [GridWindow](../libraries/GridWindow.md) | [SetCellImage](../libraries/GridWindow.md#m-setcellimage) | 1 |  |
| [GridWindow](../libraries/GridWindow.md) | [SetCellLuaData](../libraries/GridWindow.md#m-setcellluadata) | 3 |  |
| [GridWindow](../libraries/GridWindow.md) | [SetCurrentRow](../libraries/GridWindow.md#m-setcurrentrow) | 2 |  |
| [GuildLib](../libraries/GuildLib.md) | [Accept](../libraries/GuildLib.md#fn-accept) | 1 | ClientGuildInviteResponse |
| [GuildLib](../libraries/GuildLib.md) | [CanInvite](../libraries/GuildLib.md#fn-caninvite) | 2 |  |
| [GuildLib](../libraries/GuildLib.md) | [Decline](../libraries/GuildLib.md#fn-decline) | 1 | ClientGuildInviteResponse |
| [GuildLib](../libraries/GuildLib.md) | [GetPermissions](../libraries/GuildLib.md#fn-getpermissions) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenHorz](../libraries/Window.md#m-arrangechildrenhorz) | 2 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 2 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 3 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 4 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 1 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 4 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 134 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 5 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 46 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 4 |  |
| [Window](../libraries/Window.md) | [GetParent](../libraries/Window.md#m-getparent) | 9 |  |
| [Window](../libraries/Window.md) | [GetText](../libraries/Window.md#m-gettext) | 5 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 3 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 9 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 8 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 12 |  |
| [Window](../libraries/Window.md) | [SetFocus](../libraries/Window.md#m-setfocus) | 2 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 18 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 1 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 2 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 42 |  |
| [Window](../libraries/Window.md) | [ToFront](../libraries/Window.md#m-tofront) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonSignal` (26), `ButtonCheck` (12), `ButtonUncheck` (8), `MouseEnter` (6), `MouseExit` (6), `WindowClosed` (4), `EditBoxChanged` (2), `MouseButtonDown` (1), `EditBoxChanging` (1), `GridSelChange` (1), `GenerateTooltip` (1), `EditBoxReturn` (1)
