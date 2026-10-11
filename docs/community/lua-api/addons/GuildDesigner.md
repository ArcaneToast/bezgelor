# GuildDesigner

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Holomark (guild standard) editor, opened at the Guild Registrar when the player already has a guild and the emblem permission.

*Files:* `GuildDesigner.lua`, `GuildDesigner.xml`, `toc.xml` · 524 lines of Lua

## Server-driven state it needs

- Opened via Event_GuildDesignerOn, which GuildRegistration fires on GuildRegistrarOpen when the player's rank has bEmblemAndStandard. GuildRegistrarClose closes it.
- guild:GetStandard(), guild:GetInfluence(), GuildLib.GetHolomarkModifyCost(), and the GuildLib.GetBannerBackgroundIcons / GetBannerForegroundIcons / GetBannerScanLines option lists

## Notable logic

- Commit registers an intercept for VendorOutOfRange, InvalidStandard, RankLacksSufficientPermissions, InsufficientInfluence and others, then calls guild:Modify(tHolomark). The client message is ClientGuildStandardModify (traced).
- The cost is GetHolomarkModifyCost() in influence. The UI waits for GuildResultInterceptResponse and refreshes on GuildStandard (ServerGuildStandard; no event traced).

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [Event_GuildDesignerOn](../events/E.md#ev-event-guilddesigneron) | addon (Lua generic event) |  |
| [GuildInfluenceAndMoney](../events/G.md#ev-guildinfluenceandmoney) | inferred from naming | ServerGuildInfluenceAndMoney |
| [GuildRegistrarClose](../events/G.md#ev-guildregistrarclose) | client (NPC interaction) | NPC interaction: GuildRegistrar close |
| [GuildResultInterceptResponse](../events/G.md#ev-guildresultinterceptresponse) | addon (Lua generic event) |  |
| [GuildStandard](../events/G.md#ev-guildstandard) | inferred from naming | ServerGuildStandard |
| [WindowManagementReady](../events/W.md#ev-windowmanagementready) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[GuildResultInterceptRequest](../events/G.md#ev-guildresultinterceptrequest), [WindowManagementAdd](../events/W.md#ev-windowmanagementadd), [WindowManagementRegister](../events/W.md#ev-windowmanagementregister), [WindowManagementRemove](../events/W.md#ev-windowmanagementremove)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 9 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 6 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 2 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Create](../libraries/ApolloTimer.md#fn-create) | 2 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Stop](../libraries/ApolloTimer.md#m-stop) | 2 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 1 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [SetCostumeToGuildStandard](../libraries/CostumeWindow.md#m-setcostumetoguildstandard) | 2 |  |
| [Global](../libraries/Global.md) | [Event_CancelGuildRegistration](../libraries/Global.md#fn-event-cancelguildregistration) | 1 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 4 |  |
| [GuildLib](../libraries/GuildLib.md) | [GetBannerBackgroundIcons](../libraries/GuildLib.md#fn-getbannerbackgroundicons) | 1 |  |
| [GuildLib](../libraries/GuildLib.md) | [GetBannerForegroundIcons](../libraries/GuildLib.md#fn-getbannerforegroundicons) | 1 |  |
| [GuildLib](../libraries/GuildLib.md) | [GetBannerScanLines](../libraries/GuildLib.md#fn-getbannerscanlines) | 1 |  |
| [GuildLib](../libraries/GuildLib.md) | [GetGuilds](../libraries/GuildLib.md#fn-getguilds) | 1 |  |
| [GuildLib](../libraries/GuildLib.md) | [GetHolomarkModifyCost](../libraries/GuildLib.md#fn-getholomarkmodifycost) | 1 |  |
| [Sound](../libraries/Sound.md) | [Play](../libraries/Sound.md#fn-play) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 1 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 2 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 1 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 1 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 11 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 38 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 6 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 1 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 1 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 2 |  |
| [Window](../libraries/Window.md) | [IsVisible](../libraries/Window.md#m-isvisible) | 1 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 5 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 21 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 2 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 13 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonSignal` (6), `WindowClosed` (4), `ButtonCheck` (3), `ButtonUncheck` (3), `EditBoxChanging` (1), `EditBoxChanged` (1), `MouseButtonDown` (1)
