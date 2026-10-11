# Circles

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Circle (guild type Circle) management pane embedded in the social panel: roster, ranks, invites and create/leave.

*Files:* `CirclesMain.lua`, `CirclesMain.xml`, `toc.xml` · 936 lines of Lua

## Server-driven state it needs

- GuildRoster(guild, tRoster), GuildMemberChange, GuildRankChange, GuildResult(guild, strName, nRank, eResult), GuildInvite(strGuildName, strInvitor, guildType)
- AccountEntitlementUpdate and CharacterEntitlementUpdate, which gate how many circles a player may join

## Notable logic

- Created through GenericEvent_InitializeCircles(wndParent, guild) from the social panel, not opened standalone
- Uses the same GuildLib object API as guilds: Invite, Kick, Promote, Demote, AddRank, ModifyRank, RenameRank, Disband, Leave, RequestMembers

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [AccountEntitlementUpdate](../events/A.md#ev-accountentitlementupdate) | traced (direct) | ServerAccountEntitlements, ServerAccountEntitlement, ServerEntitlement |
| [CharacterEntitlementUpdate](../events/C.md#ev-characterentitlementupdate) | traced (indirect) | ServerEntitlement, ServerPlayerCreate |
| [GenericEvent_DestroyCircles](../events/G.md#ev-genericevent-destroycircles) | addon (Lua generic event) |  |
| [GenericEvent_InitializeCircles](../events/G.md#ev-genericevent-initializecircles) | addon (Lua generic event) |  |
| [GuildInfluenceAndMoney](../events/G.md#ev-guildinfluenceandmoney) | inferred from naming | ServerGuildInfluenceAndMoney |
| [GuildInvite](../events/G.md#ev-guildinvite) | traced (direct) | ServerGuildInvite |
| [GuildMemberChange](../events/G.md#ev-guildmemberchange) | traced (direct) | ServerGuildMemberRemove, ServerGuildMemberChange |
| [GuildRankChange](../events/G.md#ev-guildrankchange) | traced (direct) | ServerGuildRankChange |
| [GuildResult](../events/G.md#ev-guildresult) | traced (direct) | ServerGuildBankTabInventory, ServerGuildResult, ServerGuildResult2 |
| [GuildRoster](../events/G.md#ev-guildroster) | traced (indirect) | ServerGuildRoster |

## Events it fires (Event_FireGenericEvent)

[GenericEvent_NewContextMenuPlayerDetailed](../events/G.md#ev-genericevent-newcontextmenuplayerdetailed), [GenericEvent_ReportPlayerCircleInvite](../events/G.md#ev-genericevent-reportplayercircleinvite)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 27 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 5 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 10 |  |
| [Apollo](../libraries/Apollo.md) | [StringLength](../libraries/Apollo.md#fn-stringlength) | 3 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 2 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Create](../libraries/ApolloTimer.md#fn-create) | 2 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Start](../libraries/ApolloTimer.md#m-start) | 4 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Stop](../libraries/ApolloTimer.md#m-stop) | 4 |  |
| [Button](../libraries/Button.md) | [AttachWindow](../libraries/Button.md#m-attachwindow) | 5 |  |
| [Button](../libraries/Button.md) | [IsChecked](../libraries/Button.md#m-ischecked) | 14 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 13 |  |
| [EditBox](../libraries/EditBox.md) | [SetMaxTextLength](../libraries/EditBox.md#m-setmaxtextlength) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerUnit](../libraries/GameLib.md#fn-getplayerunit) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [GetTextTypeMaxLength](../libraries/GameLib.md#fn-gettexttypemaxlength) | 3 |  |
| [GameLib](../libraries/GameLib.md) | [IsTextValid](../libraries/GameLib.md#fn-istextvalid) | 2 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 2 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 9 |  |
| [GridWindow](../libraries/GridWindow.md) | [AddRow](../libraries/GridWindow.md#m-addrow) | 1 |  |
| [GridWindow](../libraries/GridWindow.md) | [GetCellData](../libraries/GridWindow.md#m-getcelldata) | 2 |  |
| [GridWindow](../libraries/GridWindow.md) | [GetCurrentRow](../libraries/GridWindow.md#m-getcurrentrow) | 2 |  |
| [GridWindow](../libraries/GridWindow.md) | [SetCellDoc](../libraries/GridWindow.md#m-setcelldoc) | 7 |  |
| [GridWindow](../libraries/GridWindow.md) | [SetCellImage](../libraries/GridWindow.md#m-setcellimage) | 1 |  |
| [GridWindow](../libraries/GridWindow.md) | [SetCellLuaData](../libraries/GridWindow.md#m-setcellluadata) | 2 |  |
| [GridWindow](../libraries/GridWindow.md) | [SetCurrentRow](../libraries/GridWindow.md#m-setcurrentrow) | 3 |  |
| [GuildLib](../libraries/GuildLib.md) | [Accept](../libraries/GuildLib.md#fn-accept) | 1 | ClientGuildInviteResponse |
| [GuildLib](../libraries/GuildLib.md) | [CanCreate](../libraries/GuildLib.md#fn-cancreate) | 1 |  |
| [GuildLib](../libraries/GuildLib.md) | [CanInvite](../libraries/GuildLib.md#fn-caninvite) | 1 |  |
| [GuildLib](../libraries/GuildLib.md) | [Decline](../libraries/GuildLib.md#fn-decline) | 1 | ClientGuildInviteResponse |
| [GuildLib](../libraries/GuildLib.md) | [GetPermissions](../libraries/GuildLib.md#fn-getpermissions) | 1 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [IsLinkValid](../libraries/StorefrontLib.md#fn-islinkvalid) | 1 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [OpenLink](../libraries/StorefrontLib.md#fn-openlink) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenHorz](../libraries/Window.md#m-arrangechildrenhorz) | 2 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 2 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 5 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 5 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 1 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 7 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 146 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 5 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 46 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 4 |  |
| [Window](../libraries/Window.md) | [GetParent](../libraries/Window.md#m-getparent) | 9 |  |
| [Window](../libraries/Window.md) | [GetText](../libraries/Window.md#m-gettext) | 5 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 3 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 9 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 7 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 13 |  |
| [Window](../libraries/Window.md) | [SetFocus](../libraries/Window.md#m-setfocus) | 2 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 19 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 1 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 2 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 46 |  |
| [Window](../libraries/Window.md) | [ToFront](../libraries/Window.md#m-tofront) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonSignal` (26), `ButtonCheck` (14), `ButtonUncheck` (9), `MouseEnter` (7), `MouseExit` (7), `WindowClosed` (4), `EditBoxChanged` (2), `GridSelChange` (1), `GenerateTooltip` (1), `MouseButtonDown` (1), `EditBoxChanging` (1), `EditBoxReturn` (1)
