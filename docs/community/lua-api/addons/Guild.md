# Guild

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Guild tab host inside the Social panel. Switches between the Info, Roster and Perks sub-addons and shows the guild invite popup.

*Files:* `GuildMain.lua`, `GuildMain.xml`, `toc.xml` · 258 lines of Lua

## Server-driven state it needs

- GuildLib.GetGuilds() must contain a guild with GetType() == GuildLib.GuildType_Guild. ServerGuildInit, ServerGuildJoin and ServerGuildRemove -> GuildChange (traced).
- GuildLib:IsLoading() must eventually return false
- The guild invite arrives as GuildInvite(strGuildName, strInvitorName, eGuildType, tFlags) via ServerGuildInvite (traced). tFlags.bTax shows a tax notice.

## Notable logic

- If there is no guild, or the guild list is still loading, the UI shows JoinContainer with the tabs disabled and retries OnGuildOn every 1 s on a timer.
- Tab buttons fire Guild_ToggleInfo, Guild_ToggleRoster and Guild_TogglePerks with the content window. The guild object is stored on the main window data, and the sub-addons read it from there.
- Invite accept calls GuildLib.Accept() and decline calls GuildLib.Decline() (both ClientGuildInviteResponse, traced). Only eGuildType Guild is handled here; other types are handled by Warparty, Communities and the Circles addon.
- GuildResult with GuildResult_PendingInviteExpired closes the invite popup. GuildChange hides the window and rebuilds it.

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [GenericEvent_ClearGuild](../events/G.md#ev-genericevent-clearguild) | addon (Lua generic event) |  |
| [GenericEvent_DestroyGuild](../events/G.md#ev-genericevent-destroyguild) | addon (Lua generic event) |  |
| [GenericEvent_InitializeGuild](../events/G.md#ev-genericevent-initializeguild) | addon (Lua generic event) |  |
| [GuildChange](../events/G.md#ev-guildchange) | traced (direct) | ServerGuildRemove, ServerGuildJoin, ServerGuildInit |
| [GuildInvite](../events/G.md#ev-guildinvite) | traced (direct) | ServerGuildInvite |
| [GuildResult](../events/G.md#ev-guildresult) | traced (direct) | ServerGuildBankTabInventory, ServerGuildResult, ServerGuildResult2 |

## Events it fires (Event_FireGenericEvent)

[GenericEvent_ReportPlayerGuildInvite](../events/G.md#ev-genericevent-reportplayerguildinvite), [GuildMainLoaded](../events/G.md#ev-guildmainloaded), [GuildWindowHasBeenClosed](../events/G.md#ev-guildwindowhasbeenclosed), [Guild_TabChanged](../events/G.md#ev-guild-tabchanged), [Guild_ToggleInfo](../events/G.md#ev-guild-toggleinfo), [Guild_TogglePerks](../events/G.md#ev-guild-toggleperks), [Guild_ToggleRoster](../events/G.md#ev-guild-toggleroster), [Guild_WindowLoaded](../events/G.md#ev-guild-windowloaded)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 6 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Create](../libraries/ApolloTimer.md#fn-create) | 1 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 10 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 1 |  |
| [GuildLib](../libraries/GuildLib.md) | [Accept](../libraries/GuildLib.md#fn-accept) | 1 | ClientGuildInviteResponse |
| [GuildLib](../libraries/GuildLib.md) | [Decline](../libraries/GuildLib.md#fn-decline) | 1 | ClientGuildInviteResponse |
| [GuildLib](../libraries/GuildLib.md) | [GetGuilds](../libraries/GuildLib.md#fn-getguilds) | 1 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 6 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 6 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 16 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 1 |  |
| [Window](../libraries/Window.md) | [GetRadioSel](../libraries/Window.md#m-getradiosel) | 1 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 6 |  |
| [Window](../libraries/Window.md) | [IsVisible](../libraries/Window.md#m-isvisible) | 1 |  |
| [Window](../libraries/Window.md) | [MoveToLocation](../libraries/Window.md#m-movetolocation) | 1 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 2 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 1 |  |
| [Window](../libraries/Window.md) | [SetRadioSel](../libraries/Window.md#m-setradiosel) | 3 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 1 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 15 |  |
| [Window](../libraries/Window.md) | [ToFront](../libraries/Window.md#m-tofront) | 5 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonSignal` (4), `ButtonCheck` (3), `WindowClosed` (2)
