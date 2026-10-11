# Warparty

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Warparty roster and info window (rating, mercenary flag, ranks), warparty registration, and the warplot battle crate (WarpartyBattle) that lists boss tokens.

*Files:* `Warparty.lua`, `Warparty.xml`, `WarpartyBattle.lua`, `WarpartyBattle.xml`, `WarpartyRegister.lua`, `WarpartyRegister.xml`, `toc.xml` · 1524 lines of Lua

## Server-driven state it needs

- Opened from MatchMaker: Event_ShowWarpartyInfo if the player is in a GuildType_WarParty, otherwise GenericEvent_RegisterWarparty. No addon in this set handles WarPartyRegistrarOpen (interaction 0x47).
- guild:GetPvpRatings().nRating comes via ServerGuildPvpStatsUpdate -> GuildPvp (traced). GetFlags().bMercenary is also read.
- WarPartyBattleOpen(guild) / WarPartyBattleClose. guild:ListBossTokens() leads to ServerWarPartyBossTokens -> WarPartyBossTokensUpdated (traced); guild:GetBossTokens() is read afterwards.
- MatchingGameLib.GetWarplotBattleState() is re-read on WarplotBattleStateChanged

## Notable logic

- On open it calls guild:RequestMembers(). GuildMemberChange reloads the info at most once per second (ReloadCooldownTimer).
- GuildResult: YouJoined reloads the window. YouQuit, KickedYou and GuildDisbanded hide it. PendingInviteExpired closes the invite popup. Any other result re-requests members while the window is shown.
- The mercenary toggle uses SetFlags({bMercenary}) and is enabled only with bCanQueueTheWarparty. Kick, Invite, Leave and Disband act on the guild object.
- Registration: GuildLib.Create(name, GuildType_WarParty), with a GuildResultInterceptRequest registered for the result.
- WarpartyBattle toggles HousingLib.SetEditMode for warplot layout editing.

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [AccountEntitlementUpdate](../events/A.md#ev-accountentitlementupdate) | traced (direct) | ServerAccountEntitlements, ServerAccountEntitlement, ServerEntitlement |
| [CharacterEntitlementUpdate](../events/C.md#ev-characterentitlementupdate) | traced (indirect) | ServerEntitlement, ServerPlayerCreate |
| [Event_ShowWarpartyInfo](../events/E.md#ev-event-showwarpartyinfo) | addon (Lua generic event) |  |
| [GenericEvent_RegisterWarparty](../events/G.md#ev-genericevent-registerwarparty) | addon (Lua generic event) |  |
| [GuildFlags](../events/G.md#ev-guildflags) | traced (direct) | ServerGuildFlagsUpdate |
| [GuildInvite](../events/G.md#ev-guildinvite) | traced (direct) | ServerGuildInvite |
| [GuildMemberChange](../events/G.md#ev-guildmemberchange) | traced (direct) | ServerGuildMemberRemove, ServerGuildMemberChange |
| [GuildPvp](../events/G.md#ev-guildpvp) | traced (direct) | ServerGuildPvpStatsUpdate |
| [GuildRankChange](../events/G.md#ev-guildrankchange) | traced (direct) | ServerGuildRankChange |
| [GuildResult](../events/G.md#ev-guildresult) | traced (direct) | ServerGuildBankTabInventory, ServerGuildResult, ServerGuildResult2 |
| [GuildResultInterceptResponse](../events/G.md#ev-guildresultinterceptresponse) | addon (Lua generic event) |  |
| [GuildRoster](../events/G.md#ev-guildroster) | traced (indirect) | ServerGuildRoster |
| [HousingEnterEditMode](../events/H.md#ev-housingentereditmode) | addon (Lua generic event) |  |
| [HousingExitEditMode](../events/H.md#ev-housingexiteditmode) | client-internal |  |
| [LFGWindowHasBeenClosed](../events/L.md#ev-lfgwindowhasbeenclosed) | addon (Lua generic event) |  |
| [WarPartyBattleClose](../events/W.md#ev-warpartybattleclose) | traced (indirect) | ServerHousingOwnership, ServerHousingNeighbourUpdate |
| [WarPartyBattleOpen](../events/W.md#ev-warpartybattleopen) | unknown |  |
| [WarPartyBossTokensUpdated](../events/W.md#ev-warpartybosstokensupdated) | traced (direct) | ServerWarPartyBossTokens |
| [WarplotBattleStateChanged](../events/W.md#ev-warplotbattlestatechanged) | unknown |  |
| [WindowManagementReady](../events/W.md#ev-windowmanagementready) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[Event_ShowWarpartyInfo](../events/E.md#ev-event-showwarpartyinfo), [GenericEvent_ReportPlayerWarpartyInvite](../events/G.md#ev-genericevent-reportplayerwarpartyinvite), [GuildResultInterceptRequest](../events/G.md#ev-guildresultinterceptrequest), [HousingButtonCrate](../events/H.md#ev-housingbuttoncrate), [HousingEnterEditMode](../events/H.md#ev-housingentereditmode), [HousingExitEditMode](../events/H.md#ev-housingexiteditmode), [WindowManagementAdd](../events/W.md#ev-windowmanagementadd), [WindowManagementRegister](../events/W.md#ev-windowmanagementregister), [WindowManagementRemove](../events/W.md#ev-windowmanagementremove)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [CreateTimer](../libraries/Apollo.md#fn-createtimer) | 3 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 36 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 8 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 3 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 23 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterTimerHandler](../libraries/Apollo.md#fn-registertimerhandler) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [StartTimer](../libraries/Apollo.md#fn-starttimer) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [StopTimer](../libraries/Apollo.md#fn-stoptimer) | 3 |  |
| [Apollo](../libraries/Apollo.md) | [StringLength](../libraries/Apollo.md#fn-stringlength) | 6 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 4 |  |
| [Button](../libraries/Button.md) | [IsChecked](../libraries/Button.md#m-ischecked) | 12 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 17 |  |
| [CColor](../libraries/CColor.md) | [new](../libraries/CColor.md#fn-new) | 3 |  |
| [EditBox](../libraries/EditBox.md) | [SetSel](../libraries/EditBox.md#m-setsel) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerUnit](../libraries/GameLib.md#fn-getplayerunit) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [GetTextTypeMaxLength](../libraries/GameLib.md#fn-gettexttypemaxlength) | 4 |  |
| [GameLib](../libraries/GameLib.md) | [IsTextValid](../libraries/GameLib.md#fn-istextvalid) | 2 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 11 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 10 |  |
| [GridWindow](../libraries/GridWindow.md) | [AddRow](../libraries/GridWindow.md#m-addrow) | 3 |  |
| [GridWindow](../libraries/GridWindow.md) | [EnableRow](../libraries/GridWindow.md#m-enablerow) | 2 |  |
| [GridWindow](../libraries/GridWindow.md) | [GetCellData](../libraries/GridWindow.md#m-getcelldata) | 3 |  |
| [GridWindow](../libraries/GridWindow.md) | [GetCurrentRow](../libraries/GridWindow.md#m-getcurrentrow) | 4 |  |
| [GridWindow](../libraries/GridWindow.md) | [SetCellDoc](../libraries/GridWindow.md#m-setcelldoc) | 3 |  |
| [GridWindow](../libraries/GridWindow.md) | [SetCellImage](../libraries/GridWindow.md#m-setcellimage) | 2 |  |
| [GridWindow](../libraries/GridWindow.md) | [SetCellLuaData](../libraries/GridWindow.md#m-setcellluadata) | 1 |  |
| [GridWindow](../libraries/GridWindow.md) | [SetCurrentRow](../libraries/GridWindow.md#m-setcurrentrow) | 3 |  |
| [GroupLib](../libraries/GroupLib.md) | [AmILeader](../libraries/GroupLib.md#fn-amileader) | 1 |  |
| [GroupLib](../libraries/GroupLib.md) | [GetGroupMember](../libraries/GroupLib.md#fn-getgroupmember) | 1 |  |
| [GroupLib](../libraries/GroupLib.md) | [InGroup](../libraries/GroupLib.md#fn-ingroup) | 1 |  |
| [GroupLib](../libraries/GroupLib.md) | [Invite](../libraries/GroupLib.md#fn-invite) | 1 | ClientGroupInvite |
| [GuildLib](../libraries/GuildLib.md) | [Accept](../libraries/GuildLib.md#fn-accept) | 1 | ClientGuildInviteResponse |
| [GuildLib](../libraries/GuildLib.md) | [CanInvite](../libraries/GuildLib.md#fn-caninvite) | 2 |  |
| [GuildLib](../libraries/GuildLib.md) | [Create](../libraries/GuildLib.md#fn-create) | 1 |  |
| [GuildLib](../libraries/GuildLib.md) | [Decline](../libraries/GuildLib.md#fn-decline) | 1 | ClientGuildInviteResponse |
| [GuildLib](../libraries/GuildLib.md) | [GetGuilds](../libraries/GuildLib.md#fn-getguilds) | 2 |  |
| [GuildLib](../libraries/GuildLib.md) | [GetPermissions](../libraries/GuildLib.md#fn-getpermissions) | 1 |  |
| [HousingLib](../libraries/HousingLib.md) | [SetEditMode](../libraries/HousingLib.md#fn-seteditmode) | 3 | ClientHousingEditMode |
| [Item](../libraries/Item.md) | [GetDataFromId](../libraries/Item.md#fn-getdatafromid) | 1 |  |
| [Item](../libraries/Item.md) | [GetItemId](../libraries/Item.md#fn-getitemid) | 1 |  |
| [MatchingGameLib](../libraries/MatchingGameLib.md) | [GetWarplotBattleState](../libraries/MatchingGameLib.md#fn-getwarplotbattlestate) | 1 |  |
| [Tooltip](../libraries/Tooltip.md) | [GetItemTooltipForm](../libraries/Tooltip.md#fn-getitemtooltipform) | 2 |  |
| [Tooltip](../libraries/Tooltip.md) | [GetSpellTooltipForm](../libraries/Tooltip.md#fn-getspelltooltipform) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenHorz](../libraries/Window.md#m-arrangechildrenhorz) | 2 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenTiles](../libraries/Window.md#m-arrangechildrentiles) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 2 |  |
| [Window](../libraries/Window.md) | [ClearFocus](../libraries/Window.md#m-clearfocus) | 1 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 4 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 7 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 12 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 180 |  |
| [Window](../libraries/Window.md) | [FindChildByUserData](../libraries/Window.md#m-findchildbyuserdata) | 1 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 3 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 4 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 44 |  |
| [Window](../libraries/Window.md) | [GetLocation](../libraries/Window.md#m-getlocation) | 2 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 6 |  |
| [Window](../libraries/Window.md) | [GetParent](../libraries/Window.md#m-getparent) | 5 |  |
| [Window](../libraries/Window.md) | [GetText](../libraries/Window.md#m-gettext) | 6 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 5 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 7 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 19 |  |
| [Window](../libraries/Window.md) | [MoveToLocation](../libraries/Window.md#m-movetolocation) | 1 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 3 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 19 |  |
| [Window](../libraries/Window.md) | [SetFocus](../libraries/Window.md#m-setfocus) | 2 |  |
| [Window](../libraries/Window.md) | [SetName](../libraries/Window.md#m-setname) | 1 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 24 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 5 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 1 |  |
| [Window](../libraries/Window.md) | [SetTooltipDoc](../libraries/Window.md#m-settooltipdoc) | 3 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 76 |  |
| [Window](../libraries/Window.md) | [ToFront](../libraries/Window.md#m-tofront) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 3 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 3 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [new](../libraries/XmlDoc.md#fn-new) | 3 |  |

## Window events used in its forms

`ButtonSignal` (38), `ButtonCheck` (10), `WindowClosed` (9), `ButtonUncheck` (7), `MouseButtonDown` (2), `EditBoxChanging` (2), `EditBoxChanged` (2), `GridSelChange` (1), `EditBoxReturn` (1), `GenerateTooltip` (1)
