# GuildContentInfo

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Guild Info sub-tab: guild master, creation date, member count, MOTD, info text, holomark, tax toggle and news (event log).

*Files:* `GuildInfo.lua`, `GuildInfo.xml`, `toc.xml` · 481 lines of Lua

## Server-driven state it needs

- On first open it calls guild:RequestMembers() and guild:RequestEventLogList(). The pane is only populated once a GuildRoster arrives containing a member with nRank == 1 (the guild master).
- guild:GetMessageOfTheDay(), GetInfoMessage(), GetFlags().bTax, GetCreationDate(), GetMemberCount(), GetOnlineMemberCount() and GetStandard() must be populated
- Event log entries (GetEventLogs) have eType GuildLib.CodeEnumGuildEventType.*, fCreationTime, strMemberName, nOldRank/nNewRank, achEarned and tGuildPerk. ServerGuildEventLogChange -> GuildEventLogChange (traced).

## Notable logic

- MemberRankChanged log entries are displayed using GetRanks()[nNewRank + 1]: event-log ranks are 0-based while roster and GetMyRank ranks are 1-based.
- The edit buttons for MOTD and info appear only if the rank has bMessageOfTheDay. The tax toggle appears only with bChangeRankPermissions (the code comments call this a GOTCHA).
- SetMessageOfTheDay and SetInfoMessage are validated client-side with IsTextValid (GuildMessageOfTheDay / GuildInfoMessage). The tax toggle uses SetFlags({bTax=...}).
- The UI refreshes on GuildMessageOfTheDay, GuildInfoMessage, GuildFlags, GuildName, GuildNameplateChange and GuildEventLogChange.

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [GuildEventLogChange](../events/G.md#ev-guildeventlogchange) | traced (direct) | ServerGuildEventLogChange, ServerGuildEventLog, ServerGuildEventLogDeleteEntry |
| [GuildFlags](../events/G.md#ev-guildflags) | traced (direct) | ServerGuildFlagsUpdate |
| [GuildInfoMessage](../events/G.md#ev-guildinfomessage) | traced (direct) | ServerGuildInfoMessageUpdate |
| [GuildLoaded](../events/G.md#ev-guildloaded) | unknown |  |
| [GuildMessageOfTheDay](../events/G.md#ev-guildmessageoftheday) | traced (direct) | ServerGuildJoin, ServerGuildInit, ServerGuildMotdUpdate |
| [GuildName](../events/G.md#ev-guildname) | traced (direct) | ServerGuildRename |
| [GuildNameplateChange](../events/G.md#ev-guildnameplatechange) | traced (direct) | ServerGuildNameplateChange |
| [GuildRoster](../events/G.md#ev-guildroster) | traced (indirect) | ServerGuildRoster |
| [GuildWindowHasBeenClosed](../events/G.md#ev-guildwindowhasbeenclosed) | addon (Lua generic event) |  |
| [Guild_ToggleInfo](../events/G.md#ev-guild-toggleinfo) | addon (Lua generic event) |  |

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 37 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 10 |  |
| [Apollo](../libraries/Apollo.md) | [StringLength](../libraries/Apollo.md#fn-stringlength) | 1 |  |
| [Button](../libraries/Button.md) | [AttachWindow](../libraries/Button.md#m-attachwindow) | 2 |  |
| [Button](../libraries/Button.md) | [IsChecked](../libraries/Button.md#m-ischecked) | 2 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 2 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [SetCostumeToGuildStandard](../libraries/CostumeWindow.md#m-setcostumetoguildstandard) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [IsTextValid](../libraries/GameLib.md#fn-istextvalid) | 2 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 16 |  |
| [GridWindow](../libraries/GridWindow.md) | [AddRow](../libraries/GridWindow.md#m-addrow) | 1 |  |
| [GridWindow](../libraries/GridWindow.md) | [SetCellDoc](../libraries/GridWindow.md#m-setcelldoc) | 1 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetAML](../libraries/MLWindow.md#m-setaml) | 3 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 3 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 2 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 2 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 51 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 8 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 17 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 8 |  |
| [Window](../libraries/Window.md) | [GetParent](../libraries/Window.md#m-getparent) | 6 |  |
| [Window](../libraries/Window.md) | [GetText](../libraries/Window.md#m-gettext) | 4 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 1 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 6 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 6 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 1 |  |
| [Window](../libraries/Window.md) | [SetFocus](../libraries/Window.md#m-setfocus) | 2 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 10 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 7 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonCheck` (5), `ButtonSignal` (4), `ButtonUncheck` (3), `EditBoxReturn` (2), `EditBoxChanged` (2)
