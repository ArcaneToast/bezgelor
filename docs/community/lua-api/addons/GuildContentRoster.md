# GuildContentRoster

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Guild Roster sub-tab: member grid, invite/kick/promote/demote/leave/disband, rank editor, and the player's own member note.

*Files:* `GuildRoster.lua`, `GuildRoster.xml`, `toc.xml` · 886 lines of Lua

## Server-driven state it needs

- guild:RequestMembers() (ClientGuildOperation op 11, traced) -> ServerGuildRoster -> GuildRoster(arMembers, guild) (traced, depth 2). Member fields: strName, nRank, nLevel, strClass, ePathType, fLastOnline (0 = online, otherwise days), strNote.
- guild:GetRanks() must be non-nil, otherwise the roster refuses to draw (the code comments this as a new guild whose data has not yet been received). Ranks are a 1-based array, where 1 is the guild master and 2 is council.
- GuildLib.GetPermissions(GuildType_Guild) lists the rank permission flags (strName, strDescription, strLuaVariable) shown in the rank editor.
- ServerGuildMemberChange and ServerGuildMemberRemove -> GuildMemberChange; ServerGuildRankChange -> GuildRankChange (traced).

## Notable logic

- GuildMemberChange makes the UI call RequestMembers() again and redraw. Each member change therefore costs a full roster round-trip; the server should answer RequestMembers promptly.
- Offline members are hidden unless ShowOffline is checked. Rank names come from GetRanks()[nRank].strName.
- Invite (guild:Invite(name)) is shown only with bInvite and GuildLib.CanInvite(GuildType_Guild). Promote, Demote, Kick and PromoteMaster act on member names.
- Leave: when GetMyRank() == 1 the button calls Disband() instead of Leave().
- The rank editor uses AddRank(id, name), RenameRank(id, name), ModifyRank(id, tRankInfo with permission booleans) and RemoveRank(id). Rank 1's permissions are locked in the UI.
- Notes use SetMemberNoteSelf(text), validated with IsTextValid and capped by GetTextTypeMaxLength(GuildMemberNote).

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [AccountEntitlementUpdate](../events/A.md#ev-accountentitlementupdate) | traced (direct) | ServerAccountEntitlements, ServerAccountEntitlement, ServerEntitlement |
| [CharacterEntitlementUpdate](../events/C.md#ev-characterentitlementupdate) | traced (indirect) | ServerEntitlement, ServerPlayerCreate |
| [GuildMemberChange](../events/G.md#ev-guildmemberchange) | traced (direct) | ServerGuildMemberRemove, ServerGuildMemberChange |
| [GuildRankChange](../events/G.md#ev-guildrankchange) | traced (direct) | ServerGuildRankChange |
| [GuildRoster](../events/G.md#ev-guildroster) | traced (indirect) | ServerGuildRoster |
| [GuildWindowHasBeenClosed](../events/G.md#ev-guildwindowhasbeenclosed) | addon (Lua generic event) |  |
| [Guild_ToggleRoster](../events/G.md#ev-guild-toggleroster) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[GenericEvent_ClearGuild](../events/G.md#ev-genericevent-clearguild), [GenericEvent_NewContextMenuPlayerDetailed](../events/G.md#ev-genericevent-newcontextmenuplayerdetailed)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 19 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 4 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 7 |  |
| [Apollo](../libraries/Apollo.md) | [StringLength](../libraries/Apollo.md#fn-stringlength) | 3 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 2 |  |
| [Button](../libraries/Button.md) | [AttachWindow](../libraries/Button.md#m-attachwindow) | 5 |  |
| [Button](../libraries/Button.md) | [IsChecked](../libraries/Button.md#m-ischecked) | 10 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 13 |  |
| [EditBox](../libraries/EditBox.md) | [SetMaxTextLength](../libraries/EditBox.md#m-setmaxtextlength) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerUnit](../libraries/GameLib.md#fn-getplayerunit) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [GetTextTypeMaxLength](../libraries/GameLib.md#fn-gettexttypemaxlength) | 3 |  |
| [GameLib](../libraries/GameLib.md) | [IsTextValid](../libraries/GameLib.md#fn-istextvalid) | 2 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 2 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 4 |  |
| [GridWindow](../libraries/GridWindow.md) | [AddRow](../libraries/GridWindow.md#m-addrow) | 1 |  |
| [GridWindow](../libraries/GridWindow.md) | [EnsureCellVisible](../libraries/GridWindow.md#m-ensurecellvisible) | 1 |  |
| [GridWindow](../libraries/GridWindow.md) | [GetCellData](../libraries/GridWindow.md#m-getcelldata) | 2 |  |
| [GridWindow](../libraries/GridWindow.md) | [GetCurrentRow](../libraries/GridWindow.md#m-getcurrentrow) | 1 |  |
| [GridWindow](../libraries/GridWindow.md) | [SetCellDoc](../libraries/GridWindow.md#m-setcelldoc) | 7 |  |
| [GridWindow](../libraries/GridWindow.md) | [SetCellImage](../libraries/GridWindow.md#m-setcellimage) | 1 |  |
| [GridWindow](../libraries/GridWindow.md) | [SetCellLuaData](../libraries/GridWindow.md#m-setcellluadata) | 2 |  |
| [GridWindow](../libraries/GridWindow.md) | [SetCurrentRow](../libraries/GridWindow.md#m-setcurrentrow) | 2 |  |
| [GuildLib](../libraries/GuildLib.md) | [CanInvite](../libraries/GuildLib.md#fn-caninvite) | 2 |  |
| [GuildLib](../libraries/GuildLib.md) | [GetPermissions](../libraries/GuildLib.md#fn-getpermissions) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenHorz](../libraries/Window.md#m-arrangechildrenhorz) | 3 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 2 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 2 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 1 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 1 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 7 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 99 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 4 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 43 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 3 |  |
| [Window](../libraries/Window.md) | [GetParent](../libraries/Window.md#m-getparent) | 8 |  |
| [Window](../libraries/Window.md) | [GetText](../libraries/Window.md#m-gettext) | 5 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 5 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 5 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 11 |  |
| [Window](../libraries/Window.md) | [SetFocus](../libraries/Window.md#m-setfocus) | 2 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 12 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 2 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 2 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 34 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonSignal` (22), `ButtonCheck` (13), `ButtonUncheck` (9), `MouseEnter` (7), `MouseExit` (7), `EditBoxChanged` (2), `WindowClosed` (2), `GridSelChange` (1), `GenerateTooltip` (1), `EditBoxReturn` (1), `MouseButtonDown` (1), `EditBoxChanging` (1)
