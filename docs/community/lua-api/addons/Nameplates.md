# Nameplates

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Overhead nameplates: name/title/guild, health, shield and absorb bars, cast bar, CC state and reward icons.

*Files:* `Nameplates.lua`, `Nameplates.xml`, `toc.xml` · 1505 lines of Lua

## Server-driven state it needs

- UnitCreated and UnitDestroyed; unit:ShouldShowNamePlate, GetType, GetDispositionTo, GetRewardInfo, GetActivationState
- UnitNameChanged, UnitTitleChanged, UnitGuildNameplateChanged, UnitLevelChanged, UnitEnteredCombat, UnitGibbed, TargetUnitChanged

## Notable logic

- Units of type Collectible or PinataLoot, or with ShouldShowNamePlate false, get no nameplate unless targeted
- Type 'Simple' units skip health bars; the reward icons come from RewardIcons.GetUnitRewardIconsForm

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [GuildChange](../events/G.md#ev-guildchange) | traced (direct) | ServerGuildRemove, ServerGuildJoin, ServerGuildInit |
| [NextFrame](../events/N.md#ev-nextframe) | client-internal |  |
| [PlayerTitleChange](../events/P.md#ev-playertitlechange) | traced (direct) | ServerTitleSet, Msg_0x939 |
| [TargetUnitChanged](../events/T.md#ev-targetunitchanged) | client-internal |  |
| [UnitCreated](../events/U.md#ev-unitcreated) | client-internal |  |
| [UnitDestroyed](../events/U.md#ev-unitdestroyed) | traced (direct) | ServerLootGrant, ServerChangeWorld, ServerEntityDestroy |
| [UnitEnteredCombat](../events/U.md#ev-unitenteredcombat) | inferred from naming | ServerUnitEnteredCombat |
| [UnitGibbed](../events/U.md#ev-unitgibbed) | client-internal |  |
| [UnitGuildNameplateChanged](../events/U.md#ev-unitguildnameplatechanged) | traced (direct) | ServerUnitGuildNameplateChanged |
| [UnitLevelChanged](../events/U.md#ev-unitlevelchanged) | client-internal |  |
| [UnitMemberOfGuildChange](../events/U.md#ev-unitmemberofguildchange) | traced (direct) | ServerUnitMemberOfGuildChange |
| [UnitNameChanged](../events/U.md#ev-unitnamechanged) | traced (direct) | Msg_0x8CC, Msg_0x939 |
| [UnitTextBubbleCreate](../events/U.md#ev-unittextbubblecreate) | traced (indirect) | ServerStoryTextUnit |
| [UnitTextBubblesDestroyed](../events/U.md#ev-unittextbubblesdestroyed) | client-internal |  |
| [UnitTitleChanged](../events/U.md#ev-unittitlechanged) | traced (direct) | ServerTitleSet, Msg_0x939 |
| [WindowManagementReady](../events/W.md#ev-windowmanagementready) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[WindowManagementAdd](../events/W.md#ev-windowmanagementadd), [WindowManagementRegister](../events/W.md#ev-windowmanagementregister), [WindowManagementRemove](../events/W.md#ev-windowmanagementremove)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [CreateTimer](../libraries/Apollo.md#fn-createtimer) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [GetConsoleVariable](../libraries/Apollo.md#fn-getconsolevariable) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 16 |  |
| [Apollo](../libraries/Apollo.md) | [GetTextWidth](../libraries/Apollo.md#fn-gettextwidth) | 4 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 5 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 18 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterTimerHandler](../libraries/Apollo.md#fn-registertimerhandler) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RemoveEventHandler](../libraries/Apollo.md#fn-removeeventhandler) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [SetConsoleVariable](../libraries/Apollo.md#fn-setconsolevariable) | 1 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 22 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Create](../libraries/ApolloTimer.md#fn-create) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Stop](../libraries/ApolloTimer.md#m-stop) | 1 |  |
| [Button](../libraries/Button.md) | [IsChecked](../libraries/Button.md#m-ischecked) | 7 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 8 |  |
| [CColor](../libraries/CColor.md) | [new](../libraries/CColor.md#fn-new) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerUnit](../libraries/GameLib.md#fn-getplayerunit) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [GetTargetUnit](../libraries/GameLib.md#fn-gettargetunit) | 3 |  |
| [GameLib](../libraries/GameLib.md) | [GetTickCount](../libraries/GameLib.md#fn-gettickcount) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [IsPvpFlagged](../libraries/GameLib.md#fn-ispvpflagged) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [SetTargetUnit](../libraries/GameLib.md#fn-settargetunit) | 1 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 3 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 12 |  |
| [GuildLib](../libraries/GuildLib.md) | [GetGuilds](../libraries/GuildLib.md#fn-getguilds) | 2 |  |
| [MatchingGameLib](../libraries/MatchingGameLib.md) | [GetQueueEntry](../libraries/MatchingGameLib.md#fn-getqueueentry) | 1 |  |
| [PlayerPathLib](../libraries/PlayerPathLib.md) | [GetPlayerPathType](../libraries/PlayerPathLib.md#fn-getplayerpathtype) | 1 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [EnableGlow](../libraries/ProgressBar.md#m-enableglow) | 1 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetFloor](../libraries/ProgressBar.md#m-setfloor) | 1 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetFullSprite](../libraries/ProgressBar.md#m-setfullsprite) | 1 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetMax](../libraries/ProgressBar.md#m-setmax) | 9 |  |
| [ProgressBar](../libraries/ProgressBar.md) | [SetProgress](../libraries/ProgressBar.md#m-setprogress) | 9 |  |
| [Unit](../libraries/Unit.md) | [GetAbsorptionMax](../libraries/Unit.md#m-getabsorptionmax) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetAbsorptionValue](../libraries/Unit.md#m-getabsorptionvalue) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetActivationState](../libraries/Unit.md#m-getactivationstate) | 2 |  |
| [Unit](../libraries/Unit.md) | [GetAffiliationName](../libraries/Unit.md#m-getaffiliationname) | 2 |  |
| [Unit](../libraries/Unit.md) | [GetCCStateTimeRemaining](../libraries/Unit.md#m-getccstatetimeremaining) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetCastDuration](../libraries/Unit.md#m-getcastduration) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetCastElapsed](../libraries/Unit.md#m-getcastelapsed) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetCastName](../libraries/Unit.md#m-getcastname) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetClusterUnits](../libraries/Unit.md#m-getclusterunits) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetDispositionTo](../libraries/Unit.md#m-getdispositionto) | 2 |  |
| [Unit](../libraries/Unit.md) | [GetHealth](../libraries/Unit.md#m-gethealth) | 4 |  |
| [Unit](../libraries/Unit.md) | [GetLevel](../libraries/Unit.md#m-getlevel) | 2 |  |
| [Unit](../libraries/Unit.md) | [GetLevelDifferential](../libraries/Unit.md#m-getleveldifferential) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetMaxHealth](../libraries/Unit.md#m-getmaxhealth) | 2 |  |
| [Unit](../libraries/Unit.md) | [GetRewardInfo](../libraries/Unit.md#m-getrewardinfo) | 2 |  |
| [Unit](../libraries/Unit.md) | [GetShieldCapacity](../libraries/Unit.md#m-getshieldcapacity) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetShieldCapacityMax](../libraries/Unit.md#m-getshieldcapacitymax) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetTitleOrName](../libraries/Unit.md#m-gettitleorname) | 2 |  |
| [Unit](../libraries/Unit.md) | [GetUnitOwner](../libraries/Unit.md#m-getunitowner) | 1 |  |
| [Unit](../libraries/Unit.md) | [IsCertainDeath](../libraries/Unit.md#m-iscertaindeath) | 1 |  |
| [Unit](../libraries/Unit.md) | [IsDead](../libraries/Unit.md#m-isdead) | 5 |  |
| [Unit](../libraries/Unit.md) | [IsInCCState](../libraries/Unit.md#m-isinccstate) | 1 |  |
| [Unit](../libraries/Unit.md) | [IsInYourGroup](../libraries/Unit.md#m-isinyourgroup) | 2 |  |
| [Unit](../libraries/Unit.md) | [IsPvpFlagged](../libraries/Unit.md#m-ispvpflagged) | 2 |  |
| [Unit](../libraries/Unit.md) | [IsScaled](../libraries/Unit.md#m-isscaled) | 1 |  |
| [Unit](../libraries/Unit.md) | [IsSoftKill](../libraries/Unit.md#m-issoftkill) | 1 |  |
| [Unit](../libraries/Unit.md) | [IsTagged](../libraries/Unit.md#m-istagged) | 1 |  |
| [Unit](../libraries/Unit.md) | [IsTaggedByMe](../libraries/Unit.md#m-istaggedbyme) | 1 |  |
| [Unit](../libraries/Unit.md) | [IsThePlayer](../libraries/Unit.md#m-istheplayer) | 1 |  |
| [Unit](../libraries/Unit.md) | [ShouldShowCastBar](../libraries/Unit.md#m-shouldshowcastbar) | 1 |  |
| [Unit](../libraries/Unit.md) | [ShouldShowNamePlate](../libraries/Unit.md#m-shouldshownameplate) | 3 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenHorz](../libraries/Window.md#m-arrangechildrenhorz) | 3 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 1 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 2 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 3 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 2 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 50 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 4 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 5 |  |
| [Window](../libraries/Window.md) | [GetId](../libraries/Window.md#m-getid) | 17 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 2 |  |
| [Window](../libraries/Window.md) | [GetText](../libraries/Window.md#m-gettext) | 1 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 1 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 12 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 7 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 3 |  |
| [Window](../libraries/Window.md) | [SetAnchorPoints](../libraries/Window.md#m-setanchorpoints) | 7 |  |
| [Window](../libraries/Window.md) | [SetBGColor](../libraries/Window.md#m-setbgcolor) | 2 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 1 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 6 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 7 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 3 |  |
| [Window](../libraries/Window.md) | [SetTextRaw](../libraries/Window.md#m-settextraw) | 1 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 28 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonCheck` (39), `ButtonUncheck` (34), `MouseButtonDown` (3), `MouseButtonUp` (1), `ButtonSignal` (1), `WindowClosed` (1), `SliderBarChanged` (1), `WorldLocationOnScreen` (1), `UnitOcclusionChanged` (1)
