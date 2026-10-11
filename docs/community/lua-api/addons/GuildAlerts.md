# GuildAlerts

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Central translator from GuildResult codes to chat text, with an intercept mechanism so registration and designer windows can show results inline. Also posts the MOTD.

*Files:* `GuildAlerts.lua`, `toc.xml` · 326 lines of Lua

## Server-driven state it needs

- ServerGuildResult and ServerGuildResult2 -> GuildResult(guildSender, strName, nRank, eResult) (traced); eResult uses the GuildLib.GuildResult_* constants
- ServerGuildInit and ServerGuildJoin -> GuildMessageOfTheDay(guild) (traced); the MOTD is posted to the guild's chat channel

## Notable logic

- Without an intercept, the message goes to guildSender:GetChannel():Post() when the guild has a channel, otherwise to ChatChannel_System. GuildResult_MemberOnline also plays a friend-alert sound.
- GuildResultInterceptRequest(eGuildType, wnd, arResultSet) is single-use. A match fires GuildResultInterceptResponse(guild, eGuildType, eResult, wnd, strMsg). The guild type must match guildSender:GetType() when guildSender is non-nil.
- GenerateAlert indexes guildSender:GetRanks()[1].strName unconditionally, and GetRanks()[nRank] when nRank ~= 0. A guild with an empty rank table will raise a Lua error on any result.
- Messages are interpolated with the guild type name (Guild/Circle/Arena/Warparty/Community), the residence name, and GuildLib.GetMinimumLevel(eGuildType) for NotHighEnoughLevel.
- The result enum covers bank (BankTab*, Withdraw limits), ranks, invites, votes, perks, active-game restrictions for arena teams and warparties, and creation errors (AtMaxGuildCount, GuildNameUnavailable, NotEnoughCredits, VendorOutOfRange, and others).

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [GuildMessageOfTheDay](../events/G.md#ev-guildmessageoftheday) | traced (direct) | ServerGuildJoin, ServerGuildInit, ServerGuildMotdUpdate |
| [GuildResult](../events/G.md#ev-guildresult) | traced (direct) | ServerGuildBankTabInventory, ServerGuildResult, ServerGuildResult2 |
| [GuildResultInterceptRequest](../events/G.md#ev-guildresultinterceptrequest) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[GuildResultInterceptResponse](../events/G.md#ev-guildresultinterceptresponse)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 135 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 3 |  |
| [Apollo](../libraries/Apollo.md) | [StringLength](../libraries/Apollo.md#fn-stringlength) | 1 |  |
| [ChatSystemLib](../libraries/ChatSystemLib.md) | [PostOnChannel](../libraries/ChatSystemLib.md#fn-postonchannel) | 1 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 1 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 4 |  |
| [GuildLib](../libraries/GuildLib.md) | [GetMinimumLevel](../libraries/GuildLib.md#fn-getminimumlevel) | 2 |  |
| [Sound](../libraries/Sound.md) | [Play](../libraries/Sound.md#fn-play) | 1 |  |
