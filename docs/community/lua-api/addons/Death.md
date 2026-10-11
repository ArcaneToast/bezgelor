# Death

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Resurrection dialog with Wake Here (credits or service token), Holocrypt, Exit Instance, accept-caster-rez and auto-release countdown. It also accounts for PvP rule sets.

*Files:* `death.lua`, `death.xml`, `toc.xml` · 483 lines of Lua

## Server-driven state it needs

- GameLib.GetPlayerDeathState() returns bIsDead, fDeathPenalty, bWakeHere, fWakeHereCooldown, monRezCost, bWakeHereServiceToken, monRezServiceTokenCost, bHolocrypt, bExitInstance, bAcceptCasterRez, bHasCasterRezRequest and fForceRezTimer
- Events: ShowResurrectDialog, UpdateResurrectDialog, CasterResurrectedPlayer(strCasterName), ForceResurrect, ScriptResurrect, MatchExited, PVPDeathmatchPoolUpdated
- MatchingGameLib.GetPvpMatchState() (eRules, tLivesRemaining, eMyTeam)

## Notable logic

- Trace: 0x1b3 ServerResurrectionShow -> ShowResurrectDialog. 0x1ab ServerResurrectionUpdate -> UpdateResurrectDialog. 0x101 -> ForceResurrect. 0x160 -> ScriptResurrect. 0x15b ServerResurrectRequest -> CasterResurrectedPlayer.
- A 0.12-second timer re-reads GetPlayerDeathState continuously. While fDeathPenalty > 0 no buttons are shown.
- Under DeathmatchPool with 0 lives left for the player's team, all options are hidden ('no lives'). Under WaveRespawn the dialog is closed entirely and respawn is server-driven.
- The buttons call unitPlayer:Resurrect(GameLib.RezType.WakeHere/Holocrypt/ExitInstance/SpellCasterLocation, 0) (traced: ClientResurrectAccept). The dialog closes immediately and optimistically. The service-token option is a CodeEnumConfirmButtonType.WakeHereService action button.
- Wake Here is enabled only when the cooldown is 0 or less and the player can afford monRezCost. Exit Instance asks for confirmation first.
- After a Holocrypt rez, a 'PvP flag reset' chat line is posted whenever GetPvpFlagInfo().nCooldown is non-nil. In Lua a value of 0 also counts as true.

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [CasterResurrectedPlayer](../events/C.md#ev-casterresurrectedplayer) | traced (direct) | ServerResurrectRequest |
| [CharacterCreated](../events/C.md#ev-charactercreated) | traced (direct) | ServerPlayerCreate |
| [ForceResurrect](../events/F.md#ev-forceresurrect) | traced (direct) | Msg_0x101 |
| [HideIncapacitationBar](../events/H.md#ev-hideincapacitationbar) | unknown |  |
| [MatchExited](../events/M.md#ev-matchexited) | traced (direct) | ServerMatchingMatchExited |
| [PVPDeathmatchPoolUpdated](../events/P.md#ev-pvpdeathmatchpoolupdated) | traced (direct) | ServerMatchingMatchPvpPoolUpdated |
| [ScriptResurrect](../events/S.md#ev-scriptresurrect) | traced (direct) | Msg_0x160 |
| [ShowIncapacitationBar](../events/S.md#ev-showincapacitationbar) | unknown |  |
| [ShowResurrectDialog](../events/S.md#ev-showresurrectdialog) | traced (indirect) | ServerResurrectionShow |
| [StoreLinksRefresh](../events/S.md#ev-storelinksrefresh) | traced (direct) | ServerStoreFinalise |
| [UpdateResurrectDialog](../events/U.md#ev-updateresurrectdialog) | traced (direct) | ServerResurrectionUpdate |
| [WindowManagementReady](../events/W.md#ev-windowmanagementready) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[PlayerResurrected](../events/P.md#ev-playerresurrected), [WindowManagementAdd](../events/W.md#ev-windowmanagementadd), [WindowManagementRegister](../events/W.md#ev-windowmanagementregister)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetAccountCurrency](../libraries/AccountItemLib.md#fn-getaccountcurrency) | 1 |  |
| [ActionConfirmButton](../libraries/ActionConfirmButton.md) | [SetActionData](../libraries/ActionConfirmButton.md#m-setactiondata) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 13 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 12 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 5 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Create](../libraries/ApolloTimer.md#fn-create) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Start](../libraries/ApolloTimer.md#m-start) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Stop](../libraries/ApolloTimer.md#m-stop) | 8 |  |
| [CColor](../libraries/CColor.md) | [new](../libraries/CColor.md#fn-new) | 3 |  |
| [ChatSystemLib](../libraries/ChatSystemLib.md) | [PostOnChannel](../libraries/ChatSystemLib.md#fn-postonchannel) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerCurrency](../libraries/GameLib.md#fn-getplayercurrency) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerDeathState](../libraries/GameLib.md#fn-getplayerdeathstate) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerUnit](../libraries/GameLib.md#fn-getplayerunit) | 10 |  |
| [GameLib](../libraries/GameLib.md) | [GetPvpFlagInfo](../libraries/GameLib.md#fn-getpvpflaginfo) | 1 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 11 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 3 |  |
| [MatchingGameLib](../libraries/MatchingGameLib.md) | [GetPvpMatchState](../libraries/MatchingGameLib.md#fn-getpvpmatchstate) | 1 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [IsLinkValid](../libraries/StorefrontLib.md#fn-islinkvalid) | 1 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [OpenLink](../libraries/StorefrontLib.md#fn-openlink) | 1 |  |
| [Unit](../libraries/Unit.md) | [IsDead](../libraries/Unit.md#m-isdead) | 1 |  |
| [Unit](../libraries/Unit.md) | [Resurrect](../libraries/Unit.md#m-resurrect) | 4 | ClientResurrectAccept |
| [Window](../libraries/Window.md) | [ArrangeChildrenHorz](../libraries/Window.md#m-arrangechildrenhorz) | 2 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 18 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 4 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 36 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 1 |  |
| [Window](../libraries/Window.md) | [GetHeight](../libraries/Window.md#m-getheight) | 2 |  |
| [Window](../libraries/Window.md) | [GetWidth](../libraries/Window.md#m-getwidth) | 1 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 3 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 6 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 3 |  |
| [Window](../libraries/Window.md) | [SetBGColor](../libraries/Window.md#m-setbgcolor) | 5 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 8 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 9 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 32 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [IsLoaded](../libraries/XmlDoc.md#m-isloaded) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonSignal` (8), `WakeHereServiceTokenCompleted` (1)
