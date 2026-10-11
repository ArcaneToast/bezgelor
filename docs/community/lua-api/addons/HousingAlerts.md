# HousingAlerts

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Turns HousingResult codes into chat or system messages. Windows that want the result inline can claim it through an intercept mechanism.

*Files:* `HousingAlerts.lua`, `toc.xml` · 170 lines of Lua

## Server-driven state it needs

- ServerHousingResult -> HousingResult(strName, eResult) (traced); eResult values are the HousingLib.HousingResult_* constants

## Notable logic

- Codes have simple strings (Decor_*, Plug_*, InvalidPermissions, InvalidResidence, Failed, MustHaveResidenceName, CommunityNotFound, some Neighbor_*) or complex strings that take strName (Neighbor_* including Success, RequestTimedOut, PlayerNotFound, PlayerNotOnline, PlayerWrongFaction, AlreadyNeighbors, InvitePending).
- Another addon fires HousingResultInterceptRequest(wnd, arResultSet). When a matching result arrives, HousingAlerts fires HousingResultInterceptResponse(eResult, wnd, strMsg) instead of posting to chat. The intercept is single-use.
- Results that are not intercepted are posted to ChatChannel_System, wrapped in HousingList_Error, or Warplot_Error when on a warplot residence.

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [HousingResult](../events/H.md#ev-housingresult) | traced (direct) | ServerHousingResult |
| [HousingResultInterceptRequest](../events/H.md#ev-housingresultinterceptrequest) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[HousingResultInterceptResponse](../events/H.md#ev-housingresultinterceptresponse)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 56 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [StringLength](../libraries/Apollo.md#fn-stringlength) | 1 |  |
| [ChatSystemLib](../libraries/ChatSystemLib.md) | [PostOnChannel](../libraries/ChatSystemLib.md#fn-postonchannel) | 1 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 1 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 3 |  |
| [HousingLib](../libraries/HousingLib.md) | [GetResidence](../libraries/HousingLib.md#fn-getresidence) | 2 |  |
| [Residence](../libraries/Residence.md) | [IsWarplotResidence](../libraries/Residence.md#m-iswarplotresidence) | 1 |  |
