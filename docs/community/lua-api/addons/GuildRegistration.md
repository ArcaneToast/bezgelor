# GuildRegistration

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Creation forms for guilds (Guild Registrar NPC), circles (Social panel) and communities (Community Registrar NPC), plus the forced-rename prompt.

*Files:* `CircleRegistration.lua`, `CircleRegistration.xml`, `CommunityRegistration.lua`, `CommunityRegistration.xml`, `GuildRegistration.lua`, `GuildRegistration.xml`, `toc.xml` · 1287 lines of Lua

## Server-driven state it needs

- GuildRegistrarOpen and CommunityRegistrarOpen are fired by the client on interaction types 0x46 and 0x54 (traced); the matching Close events fire on ServerInteractionChange
- GuildLib.GetCreateCost(type), GetAlternateCreateCost(type) (service tokens, community only), CanCreate(type) (entitlement), GetMinimumLevel(type) and GetGuilds()
- The result arrives as GuildResult and is routed by the intercept to GuildResultInterceptResponse. Success is judged on GuildResult_Success, YouCreated or YouJoined.

## Notable logic

- Guild: name plus three rank names (master, council, member) are validated client-side with IsTextValid (GuildName / GuildRankName, Strict). The player must meet the level requirement and must not already be in a guild. Holomark parts are sent with the request: GuildLib.Create(name, GuildType_Guild, master, council, member, tHolomark).
- After clicking Register the button stays disabled (the code comments that it requires a server response to progress). A GuildResult must arrive or the form stays stuck.
- Circle: GuildLib.Create(name, GuildType_Circle, master, council, member), opened by EventGeneric_OpenCircleRegistrationPanel from SocialPanel.
- Community: the cost is paid through GenericEvent_ServiceTokenPrompt with CodeEnumConfirmButtonType.PurchaseCommunity (name, bUseAlternateCost). The client checks credits or account currency before enabling the button.
- Expected-result sets include AtMaxGuildCount, InvalidGuildName, GuildNameUnavailable, NotEnoughRenown, NotEnoughCredits, InsufficientInfluence, NotHighEnoughLevel, MaxArenaTeamCount, MaxWarPartyCount, AtMaxCircleCount and VendorOutOfRange.
- Forced rename: 5.5 s after load it scans GetGuilds() for GetFlags().bRename where GetMyRank() == 1 and prompts guild:Rename(newName). The prompts appear one at a time.

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [CommunityRegistrarClose](../events/C.md#ev-communityregistrarclose) | client (NPC interaction) | NPC interaction: CommunityRegistrar close |
| [CommunityRegistrarOpen](../events/C.md#ev-communityregistraropen) | client (NPC interaction) | NPC interaction: CommunityRegistrar open |
| [EventGeneric_OpenCircleRegistrationPanel](../events/E.md#ev-eventgeneric-opencircleregistrationpanel) | addon (Lua generic event) |  |
| [GuildRegistrarClose](../events/G.md#ev-guildregistrarclose) | client (NPC interaction) | NPC interaction: GuildRegistrar close |
| [GuildRegistrarOpen](../events/G.md#ev-guildregistraropen) | client (NPC interaction) | NPC interaction: GuildRegistrar open |
| [GuildResultInterceptResponse](../events/G.md#ev-guildresultinterceptresponse) | addon (Lua generic event) |  |
| [PremiumTierChanged](../events/P.md#ev-premiumtierchanged) | client-internal |  |
| [ServiceTokenClosed_Community](../events/S.md#ev-servicetokenclosed-community) | unknown |  |
| [StoreLinksRefresh](../events/S.md#ev-storelinksrefresh) | traced (direct) | ServerStoreFinalise |
| [UpdateRewardProperties](../events/U.md#ev-updaterewardproperties) | client-internal |  |
| [WindowManagementReady](../events/W.md#ev-windowmanagementready) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[Event_GuildDesignerOn](../events/E.md#ev-event-guilddesigneron), [GenericEvent_ServiceTokenPrompt](../events/G.md#ev-genericevent-servicetokenprompt), [GuildResultInterceptRequest](../events/G.md#ev-guildresultinterceptrequest), [WindowManagementAdd](../events/W.md#ev-windowmanagementadd), [WindowManagementRegister](../events/W.md#ev-windowmanagementregister), [WindowManagementRemove](../events/W.md#ev-windowmanagementremove)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetAccountCurrency](../libraries/AccountItemLib.md#fn-getaccountcurrency) | 1 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetPremiumSystem](../libraries/AccountItemLib.md#fn-getpremiumsystem) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [CreateTimer](../libraries/Apollo.md#fn-createtimer) | 3 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 36 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 5 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 3 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 14 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterTimerHandler](../libraries/Apollo.md#fn-registertimerhandler) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [StopTimer](../libraries/Apollo.md#fn-stoptimer) | 3 |  |
| [Apollo](../libraries/Apollo.md) | [StringLength](../libraries/Apollo.md#fn-stringlength) | 8 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 22 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Create](../libraries/ApolloTimer.md#fn-create) | 5 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Start](../libraries/ApolloTimer.md#m-start) | 6 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Stop](../libraries/ApolloTimer.md#m-stop) | 6 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 3 |  |
| [CColor](../libraries/CColor.md) | [new](../libraries/CColor.md#fn-new) | 4 |  |
| [CashWindow](../libraries/CashWindow.md) | [SetMoneySystem](../libraries/CashWindow.md#m-setmoneysystem) | 2 |  |
| [ChatSystemLib](../libraries/ChatSystemLib.md) | [PostOnChannel](../libraries/ChatSystemLib.md#fn-postonchannel) | 5 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [SetCostumeToGuildStandard](../libraries/CostumeWindow.md#m-setcostumetoguildstandard) | 2 |  |
| [EditBox](../libraries/EditBox.md) | [SetMaxTextLength](../libraries/EditBox.md#m-setmaxtextlength) | 4 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerCurrency](../libraries/GameLib.md#fn-getplayercurrency) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerLevel](../libraries/GameLib.md#fn-getplayerlevel) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetTextTypeMaxLength](../libraries/GameLib.md#fn-gettexttypemaxlength) | 10 |  |
| [GameLib](../libraries/GameLib.md) | [IsTextValid](../libraries/GameLib.md#fn-istextvalid) | 12 |  |
| [Global](../libraries/Global.md) | [Event_CancelGuildRegistration](../libraries/Global.md#fn-event-cancelguildregistration) | 1 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 9 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 9 |  |
| [GuildLib](../libraries/GuildLib.md) | [CanCreate](../libraries/GuildLib.md#fn-cancreate) | 3 |  |
| [GuildLib](../libraries/GuildLib.md) | [Create](../libraries/GuildLib.md#fn-create) | 2 |  |
| [GuildLib](../libraries/GuildLib.md) | [GetAlternateCreateCost](../libraries/GuildLib.md#fn-getalternatecreatecost) | 3 |  |
| [GuildLib](../libraries/GuildLib.md) | [GetBannerBackgroundIcons](../libraries/GuildLib.md#fn-getbannerbackgroundicons) | 1 |  |
| [GuildLib](../libraries/GuildLib.md) | [GetBannerForegroundIcons](../libraries/GuildLib.md#fn-getbannerforegroundicons) | 1 |  |
| [GuildLib](../libraries/GuildLib.md) | [GetCreateCost](../libraries/GuildLib.md#fn-getcreatecost) | 5 |  |
| [GuildLib](../libraries/GuildLib.md) | [GetGuilds](../libraries/GuildLib.md#fn-getguilds) | 3 |  |
| [GuildLib](../libraries/GuildLib.md) | [GetMinimumLevel](../libraries/GuildLib.md#fn-getminimumlevel) | 1 |  |
| [GuildTypeLib](../libraries/GuildTypeLib.md) | [Rename](../libraries/GuildTypeLib.md#m-rename) | 1 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetAML](../libraries/MLWindow.md#m-setaml) | 1 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetHeightToContentHeight](../libraries/MLWindow.md#m-setheighttocontentheight) | 1 |  |
| [Money](../libraries/Money.md) | [GetAccountCurrencyType](../libraries/Money.md#m-getaccountcurrencytype) | 1 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [IsLinkValid](../libraries/StorefrontLib.md#fn-islinkvalid) | 2 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [OpenLink](../libraries/StorefrontLib.md#fn-openlink) | 2 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 1 |  |
| [Window](../libraries/Window.md) | [ClearFocus](../libraries/Window.md#m-clearfocus) | 5 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 3 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 5 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 1 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 14 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 131 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 3 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 3 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 7 |  |
| [Window](../libraries/Window.md) | [GetHeight](../libraries/Window.md#m-getheight) | 2 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 1 |  |
| [Window](../libraries/Window.md) | [GetParent](../libraries/Window.md#m-getparent) | 1 |  |
| [Window](../libraries/Window.md) | [GetText](../libraries/Window.md#m-gettext) | 28 |  |
| [Window](../libraries/Window.md) | [GetWidth](../libraries/Window.md#m-getwidth) | 1 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 5 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 2 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 13 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 3 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 7 |  |
| [Window](../libraries/Window.md) | [SetOpacity](../libraries/Window.md#m-setopacity) | 4 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 42 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 19 |  |
| [Window](../libraries/Window.md) | [SetVScrollPos](../libraries/Window.md#m-setvscrollpos) | 2 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 41 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 3 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 3 |  |

## Window events used in its forms

`ButtonSignal` (18), `EditBoxChanged` (10), `EditBoxChanging` (9), `WindowClosed` (6), `MouseButtonDown` (3), `ButtonCheck` (3), `ButtonUncheck` (3)
