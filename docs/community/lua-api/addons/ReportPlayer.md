# ReportPlayer

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Report-player dialog for units, chat lines, mail, invites (friend, guild, circle, neighbor, group, warparty, arena), trades and PvP participants.

*Files:* `ReportPlayer.lua`, `ReportPlayer.xml`, `toc.xml` · 323 lines of Lua

## Notable logic

- Each source builds an infraction object with a PrepareInfractionReport call (on the unit, ChatSystemLib(nReportId), the mail message, FriendshipLib, GuildLib, HousingLib, P2PTrading, GroupLib, GameLib)
- Submitting uses the protected ActionConfirmButton type ReportPlayer with the infraction object; it can also set a permanent ignore

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [GenericEvent_ReportPlayerArenaInvite](../events/G.md#ev-genericevent-reportplayerarenainvite) | addon (Lua generic event) |  |
| [GenericEvent_ReportPlayerChat](../events/G.md#ev-genericevent-reportplayerchat) | addon (Lua generic event) |  |
| [GenericEvent_ReportPlayerCircleInvite](../events/G.md#ev-genericevent-reportplayercircleinvite) | addon (Lua generic event) |  |
| [GenericEvent_ReportPlayerFriendInvite](../events/G.md#ev-genericevent-reportplayerfriendinvite) | addon (Lua generic event) |  |
| [GenericEvent_ReportPlayerGroupInvite](../events/G.md#ev-genericevent-reportplayergroupinvite) | addon (Lua generic event) |  |
| [GenericEvent_ReportPlayerGuildInvite](../events/G.md#ev-genericevent-reportplayerguildinvite) | addon (Lua generic event) |  |
| [GenericEvent_ReportPlayerMail](../events/G.md#ev-genericevent-reportplayermail) | addon (Lua generic event) |  |
| [GenericEvent_ReportPlayerNeighborInvite](../events/G.md#ev-genericevent-reportplayerneighborinvite) | addon (Lua generic event) |  |
| [GenericEvent_ReportPlayerPvP](../events/G.md#ev-genericevent-reportplayerpvp) | addon (Lua generic event) |  |
| [GenericEvent_ReportPlayerTrade](../events/G.md#ev-genericevent-reportplayertrade) | addon (Lua generic event) |  |
| [GenericEvent_ReportPlayerUnit](../events/G.md#ev-genericevent-reportplayerunit) | addon (Lua generic event) |  |
| [GenericEvent_ReportPlayerWarpartyInvite](../events/G.md#ev-genericevent-reportplayerwarpartyinvite) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[GenericEvent_OpenReportPlayerTicket](../events/G.md#ev-genericevent-openreportplayerticket), [GenericEvent_SystemChannelMessage](../events/G.md#ev-genericevent-systemchannelmessage)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [ActionConfirmButton](../libraries/ActionConfirmButton.md) | [SetActionData](../libraries/ActionConfirmButton.md#m-setactiondata) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [CreateTimer](../libraries/Apollo.md#fn-createtimer) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 24 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 12 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterSlashCommand](../libraries/Apollo.md#fn-registerslashcommand) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterTimerHandler](../libraries/Apollo.md#fn-registertimerhandler) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [StartTimer](../libraries/Apollo.md#fn-starttimer) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [StopTimer](../libraries/Apollo.md#fn-stoptimer) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [StringLength](../libraries/Apollo.md#fn-stringlength) | 3 |  |
| [Button](../libraries/Button.md) | [IsChecked](../libraries/Button.md#m-ischecked) | 4 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 3 |  |
| [ChatSystemLib](../libraries/ChatSystemLib.md) | [PrepareInfractionReport](../libraries/ChatSystemLib.md#fn-prepareinfractionreport) | 1 |  |
| [EditBox](../libraries/EditBox.md) | [SetMaxTextLength](../libraries/EditBox.md#m-setmaxtextlength) | 1 |  |
| [FriendshipLib](../libraries/FriendshipLib.md) | [PrepareInfractionReportInvite](../libraries/FriendshipLib.md#fn-prepareinfractionreportinvite) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetLastTargetedPlayerName](../libraries/GameLib.md#fn-getlasttargetedplayername) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerUnit](../libraries/GameLib.md#fn-getplayerunit) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetTextTypeMaxLength](../libraries/GameLib.md#fn-gettexttypemaxlength) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [PrepareInfractionReport](../libraries/GameLib.md#fn-prepareinfractionreport) | 1 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 3 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 3 |  |
| [GroupLib](../libraries/GroupLib.md) | [DeclineInvite](../libraries/GroupLib.md#fn-declineinvite) | 1 | ClientGroupInviteResponse |
| [GroupLib](../libraries/GroupLib.md) | [PrepareInfractionReportInvite](../libraries/GroupLib.md#fn-prepareinfractionreportinvite) | 1 |  |
| [GuildLib](../libraries/GuildLib.md) | [Decline](../libraries/GuildLib.md#fn-decline) | 1 | ClientGuildInviteResponse |
| [GuildLib](../libraries/GuildLib.md) | [PrepareInfractionReportInvite](../libraries/GuildLib.md#fn-prepareinfractionreportinvite) | 1 |  |
| [HousingLib](../libraries/HousingLib.md) | [PrepareInfractionReport](../libraries/HousingLib.md#fn-prepareinfractionreport) | 1 |  |
| [IncidentReportLib](../libraries/IncidentReportLib.md) | [GetSource](../libraries/IncidentReportLib.md#m-getsource) | 6 |  |
| [IncidentReportLib](../libraries/IncidentReportLib.md) | [SetPermanentIgnore](../libraries/IncidentReportLib.md#m-setpermanentignore) | 2 |  |
| [IncidentReportLib](../libraries/IncidentReportLib.md) | [SetReason](../libraries/IncidentReportLib.md#m-setreason) | 1 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetHeightToContentHeight](../libraries/MLWindow.md#m-setheighttocontentheight) | 1 |  |
| [MailSystemLib](../libraries/MailSystemLib.md) | [is](../libraries/MailSystemLib.md#fn-is) | 1 |  |
| [MatchingGameLib](../libraries/MatchingGameLib.md) | [IsInPvpGame](../libraries/MatchingGameLib.md#fn-isinpvpgame) | 1 |  |
| [P2PTrading](../libraries/P2PTrading.md) | [DeclineInvite](../libraries/P2PTrading.md#fn-declineinvite) | 1 | ClientP2PTradingDeclineInvite |
| [P2PTrading](../libraries/P2PTrading.md) | [PrepareInfractionReport](../libraries/P2PTrading.md#fn-prepareinfractionreport) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetFaction](../libraries/Unit.md#m-getfaction) | 2 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 4 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 1 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 3 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 3 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 48 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 2 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 9 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 4 |  |
| [Window](../libraries/Window.md) | [GetText](../libraries/Window.md#m-gettext) | 1 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 2 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 7 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 2 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 12 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 7 |  |
| [Window](../libraries/Window.md) | [SetTextRaw](../libraries/Window.md#m-settextraw) | 1 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 10 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonSignal` (8), `ButtonCheck` (5), `WindowClosed` (2), `ReportPlayerComplete` (1), `ButtonUncheck` (1), `EditBoxChanged` (1)
