# PreGameLib

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* library

*Flags:* DevOnly, Incomplete

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 41 | 0 | 3 | 19 | 120 | 7 |

## Functions

[IsDemo](#fn-isdemo) · [GetDemoType](#fn-getdemotype) · [SetMusic](#fn-setmusic) · [GetTimeBasedSeed](#fn-gettimebasedseed) · [InvokeOptions](#fn-invokeoptions) · [GetVersionString](#fn-getversionstring) · [Event_FireGenericEvent](#fn-event-firegenericevent) · [String_GetWeaselString](#fn-string-getweaselstring) · [GetLastRealmMessages](#fn-getlastrealmmessages) · [GetCredits](#fn-getcredits) · [GetRandomName](#fn-getrandomname) · [GetGameMode](#fn-getgamemode) · [OnEULA](#fn-oneula) · [OnEULAAccept](#fn-oneulaaccept) · [OnEULADecline](#fn-oneuladecline) · [OnCredits](#fn-oncredits) · [HideCredits](#fn-hidecredits) · [GetTextTypeMaxLength](#fn-gettexttypemaxlength) · [GetTextTypeMinLength](#fn-gettexttypeminlength) · [OnEULAClose](#fn-oneulaclose) · [OnIpVerifyOkay](#fn-onipverifyokay) · [OnIpVerifyWebsite](#fn-onipverifywebsite) · [OnLoginEscape](#fn-onloginescape) · [OnLoginOptions](#fn-onloginoptions) · [OnLoginReturn](#fn-onloginreturn) · [OnLoginSaveCheck](#fn-onloginsavecheck) · [OnLoginTab](#fn-onlogintab) · [OnOtpAuthBackspace](#fn-onotpauthbackspace) · [OnOtpAuthCancel](#fn-onotpauthcancel) · [OnOtpAuthInputA](#fn-onotpauthinputa) · [OnOtpAuthInputB](#fn-onotpauthinputb) · [OnOtpAuthInputC](#fn-onotpauthinputc) · [OnOtpAuthInputD](#fn-onotpauthinputd) · [OnOtpAuthInputE](#fn-onotpauthinpute) · [OnOtpAuthInputF](#fn-onotpauthinputf) · [OnOtpAuthInputG](#fn-onotpauthinputg) · [OnOtpAuthInputH](#fn-onotpauthinputh) · [OnOtpAuthInputI](#fn-onotpauthinputi) · [OnOtpAuthInputJ](#fn-onotpauthinputj) · [OnOtpAuthSubmit](#fn-onotpauthsubmit) · [OnSaveIpCheck](#fn-onsaveipcheck)

## Events fired by this library

| Event | Description | Trigger confidence | Server message / trigger |
|---|---|---|---|
| [NetworkStatus](../events/N.md#ev-networkstatus) |  | client-internal |  |
| [ShowCredits](../events/S.md#ev-showcredits) | Fired in response to PreGameLib.GetCredits(). | client-internal |  |
| [HideCredits](../events/H.md#ev-hidecredits) |  | client-internal |  |

## Related global events

The client documents most events in a single global namespace. These are associated with PreGameLib by name or because one of its functions fires them in the client binary.

| Event | Description | Trigger confidence | Server message / trigger |
|---|---|---|---|
| [OpenOptions](../events/O.md#ev-openoptions) |  | client-internal |  |
| [TriggerDemoOptions](../events/T.md#ev-triggerdemooptions) |  | client-internal |  |

## Function reference

<a id="fn-isdemo"></a>
### IsDemo

`PreGameLib.IsDemo()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [PreGame/RealmSelect](../addons/PreGame-RealmSelect.md) (1).

<a id="fn-getdemotype"></a>
### GetDemoType

`PreGameLib.GetDemoType()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-setmusic"></a>
### SetMusic

`PreGameLib.SetMusic()`

*Docs flags:* Incomplete

*Used by shipped addons:* 6 call sites in 4 addons: [PreGame/Character](../addons/PreGame-Character.md) (2), [PreGame/CharacterSelection](../addons/PreGame-CharacterSelection.md) (2), [PreGame/Login](../addons/PreGame-Login.md) (1), [PreGame/RealmSelect](../addons/PreGame-RealmSelect.md) (1).

<a id="fn-gettimebasedseed"></a>
### GetTimeBasedSeed

`PreGameLib.GetTimeBasedSeed()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 3 addons: [PreGame/Character](../addons/PreGame-Character.md) (1), [PreGame/Login](../addons/PreGame-Login.md) (1), [PreGame/RealmSelect](../addons/PreGame-RealmSelect.md) (1).

<a id="fn-invokeoptions"></a>
### InvokeOptions

`PreGameLib.InvokeOptions()`

*Docs flags:* Incomplete

*Client binary trace:* fires [HideCredits](../events/H.md#ev-hidecredits), [TriggerDemoOptions](../events/T.md#ev-triggerdemooptions), [OpenOptions](../events/O.md#ev-openoptions).

*Used by shipped addons:* 1 call site in 1 addon: [PreGame/Character](../addons/PreGame-Character.md) (1).

<a id="fn-getversionstring"></a>
### GetVersionString

`PreGameLib.GetVersionString()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [PreGame/Login](../addons/PreGame-Login.md) (1).

<a id="fn-event-firegenericevent"></a>
### Event_FireGenericEvent

`PreGameLib.Event_FireGenericEvent()`

*Docs flags:* Incomplete

*Used by shipped addons:* 30 call sites in 3 addons: [PreGame/Microstore](../addons/PreGame-Microstore.md) (12), [PreGame/Character](../addons/PreGame-Character.md) (9), [PreGame/CharacterSelection](../addons/PreGame-CharacterSelection.md) (9).

<a id="fn-string-getweaselstring"></a>
### String_GetWeaselString

`PreGameLib.String_GetWeaselString()`

*Docs flags:* Incomplete

*Used by shipped addons:* 62 call sites in 5 addons: [PreGame/Character](../addons/PreGame-Character.md) (21), [PreGame/Microstore](../addons/PreGame-Microstore.md) (16), [PreGame/AccountServices](../addons/PreGame-AccountServices.md) (13), [PreGame/CharacterSelection](../addons/PreGame-CharacterSelection.md) (11), [PreGame/RealmSelect](../addons/PreGame-RealmSelect.md) (1).

<a id="fn-getlastrealmmessages"></a>
### GetLastRealmMessages

`PreGameLib.GetLastRealmMessages()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 3 addons: [PreGame/Character](../addons/PreGame-Character.md) (1), [PreGame/Login](../addons/PreGame-Login.md) (1), [PreGame/RealmSelect](../addons/PreGame-RealmSelect.md) (1).

<a id="fn-getcredits"></a>
### GetCredits

`PreGameLib.GetCredits()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [PreGame/Credits](../addons/PreGame-Credits.md) (1).

<a id="fn-getrandomname"></a>
### GetRandomName

`PreGameLib.GetRandomName()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 3 addons: [PreGame/AccountServices](../addons/PreGame-AccountServices.md) (1), [PreGame/Character](../addons/PreGame-Character.md) (1), [PreGame/CharacterSelection](../addons/PreGame-CharacterSelection.md) (1).

<a id="fn-getgamemode"></a>
### GetGameMode

`PreGameLib.GetGameMode()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [PreGame/Character](../addons/PreGame-Character.md) (1).

<a id="fn-oneula"></a>
### OnEULA

`PreGameLib.OnEULA()`

*Docs flags:* Incomplete

*Client binary trace:* fires [HideCredits](../events/H.md#ev-hidecredits).

*Used by shipped addons:* 1 call site in 1 addon: [PreGame/Character](../addons/PreGame-Character.md) (1).

<a id="fn-oneulaaccept"></a>
### OnEULAAccept

`PreGameLib.OnEULAAccept()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-oneuladecline"></a>
### OnEULADecline

`PreGameLib.OnEULADecline()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-oncredits"></a>
### OnCredits

`PreGameLib.OnCredits()`

*Docs flags:* Incomplete

*Client binary trace:* fires [ShowCredits](../events/S.md#ev-showcredits).

*Used by shipped addons:* 1 call site in 1 addon: [PreGame/Character](../addons/PreGame-Character.md) (1).

<a id="fn-hidecredits"></a>
### HideCredits

`PreGameLib.HideCredits()`

*Docs flags:* Incomplete

*Client binary trace:* fires [HideCredits](../events/H.md#ev-hidecredits).

*Used by shipped addons:* 3 call sites in 1 addon: [PreGame/CharacterSelection](../addons/PreGame-CharacterSelection.md) (3).

<a id="fn-gettexttypemaxlength"></a>
### GetTextTypeMaxLength

`PreGameLib.GetTextTypeMaxLength()`

*Docs flags:* Undocumented

*Used by shipped addons:* 2 call sites in 1 addon: [PreGame/Character](../addons/PreGame-Character.md) (2).

<a id="fn-gettexttypeminlength"></a>
### GetTextTypeMinLength

`PreGameLib.GetTextTypeMinLength()`

*Docs flags:* Undocumented

*Used by shipped addons:* 1 call site in 1 addon: [PreGame/Character](../addons/PreGame-Character.md) (1).

<a id="fn-oneulaclose"></a>
### OnEULAClose

`PreGameLib.OnEULAClose()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-onipverifyokay"></a>
### OnIpVerifyOkay

`PreGameLib.OnIpVerifyOkay()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-onipverifywebsite"></a>
### OnIpVerifyWebsite

`PreGameLib.OnIpVerifyWebsite()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-onloginescape"></a>
### OnLoginEscape

`PreGameLib.OnLoginEscape()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-onloginoptions"></a>
### OnLoginOptions

`PreGameLib.OnLoginOptions()`

*Docs flags:* Undocumented

*Client binary trace:* fires [HideCredits](../events/H.md#ev-hidecredits), [TriggerDemoOptions](../events/T.md#ev-triggerdemooptions), [OpenOptions](../events/O.md#ev-openoptions).

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-onloginreturn"></a>
### OnLoginReturn

`PreGameLib.OnLoginReturn()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-onloginsavecheck"></a>
### OnLoginSaveCheck

`PreGameLib.OnLoginSaveCheck()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-onlogintab"></a>
### OnLoginTab

`PreGameLib.OnLoginTab()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-onotpauthbackspace"></a>
### OnOtpAuthBackspace

`PreGameLib.OnOtpAuthBackspace()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-onotpauthcancel"></a>
### OnOtpAuthCancel

`PreGameLib.OnOtpAuthCancel()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-onotpauthinputa"></a>
### OnOtpAuthInputA

`PreGameLib.OnOtpAuthInputA()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-onotpauthinputb"></a>
### OnOtpAuthInputB

`PreGameLib.OnOtpAuthInputB()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-onotpauthinputc"></a>
### OnOtpAuthInputC

`PreGameLib.OnOtpAuthInputC()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-onotpauthinputd"></a>
### OnOtpAuthInputD

`PreGameLib.OnOtpAuthInputD()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-onotpauthinpute"></a>
### OnOtpAuthInputE

`PreGameLib.OnOtpAuthInputE()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-onotpauthinputf"></a>
### OnOtpAuthInputF

`PreGameLib.OnOtpAuthInputF()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-onotpauthinputg"></a>
### OnOtpAuthInputG

`PreGameLib.OnOtpAuthInputG()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-onotpauthinputh"></a>
### OnOtpAuthInputH

`PreGameLib.OnOtpAuthInputH()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-onotpauthinputi"></a>
### OnOtpAuthInputI

`PreGameLib.OnOtpAuthInputI()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-onotpauthinputj"></a>
### OnOtpAuthInputJ

`PreGameLib.OnOtpAuthInputJ()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-onotpauthsubmit"></a>
### OnOtpAuthSubmit

`PreGameLib.OnOtpAuthSubmit()`

*Docs flags:* Undocumented

*Client binary trace:* fires [NetworkStatus](../events/N.md#ev-networkstatus).

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-onsaveipcheck"></a>
### OnSaveIpCheck

`PreGameLib.OnSaveIpCheck()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

## Event reference

Full entries (registering addons, server trace) are in [events.md](../events.md).

<a id="ev-networkstatus"></a>
### NetworkStatus


[Full entry →](../events/N.md#ev-networkstatus)

<a id="ev-showcredits"></a>
### ShowCredits

Fired in response to PreGameLib.GetCredits().


[Full entry →](../events/S.md#ev-showcredits)

<a id="ev-hidecredits"></a>
### HideCredits


[Full entry →](../events/H.md#ev-hidecredits)

## Undocumented functions

These names are missing from the bundled docs but appear in the client binary's Lua registration table for PreGameLib or are called by shipped addons. They are listed in the function reference with the *Undocumented* flag; signatures are unknown, so check shipped addon usage.

[`GetTextTypeMaxLength`](#fn-gettexttypemaxlength), [`GetTextTypeMinLength`](#fn-gettexttypeminlength), [`OnEULAClose`](#fn-oneulaclose), [`OnIpVerifyOkay`](#fn-onipverifyokay), [`OnIpVerifyWebsite`](#fn-onipverifywebsite), [`OnLoginEscape`](#fn-onloginescape), [`OnLoginOptions`](#fn-onloginoptions), [`OnLoginReturn`](#fn-onloginreturn), [`OnLoginSaveCheck`](#fn-onloginsavecheck), [`OnLoginTab`](#fn-onlogintab), [`OnOtpAuthBackspace`](#fn-onotpauthbackspace), [`OnOtpAuthCancel`](#fn-onotpauthcancel), [`OnOtpAuthInputA`](#fn-onotpauthinputa), [`OnOtpAuthInputB`](#fn-onotpauthinputb), [`OnOtpAuthInputC`](#fn-onotpauthinputc), [`OnOtpAuthInputD`](#fn-onotpauthinputd), [`OnOtpAuthInputE`](#fn-onotpauthinpute), [`OnOtpAuthInputF`](#fn-onotpauthinputf), [`OnOtpAuthInputG`](#fn-onotpauthinputg), [`OnOtpAuthInputH`](#fn-onotpauthinputh), [`OnOtpAuthInputI`](#fn-onotpauthinputi), [`OnOtpAuthInputJ`](#fn-onotpauthinputj), [`OnOtpAuthSubmit`](#fn-onotpauthsubmit), [`OnSaveIpCheck`](#fn-onsaveipcheck)

## Enumerations

- **PreGameLib.CodeEnumMusic**: `Auth`, `CharacterCreate`, `CharacterDelete`, `CharacterSelect`, `Login`, `Realm`, `Default`
- **PreGameLib.CodeEnumGender**: `Male`, `Female`, `Unisex`
- **PreGameLib.CodeEnumFaction**: `Dominion`, `Exile`
- **PreGameLib.CodeEnumRace**: `Human`, `Granok`, `Aurin`, `Draken`, `Mechari`, `Mordesh`, `Chua`
- **PreGameLib.CodeEnumClass**: `Warrior`, `Engineer`, `Esper`, `Medic`, `Stalker`, `Spellslinger`
- **PreGameLib.CodeEnumPlayerPathType**: `Explorer`, `Scientist`, `Settler`, `Soldier`
- **PreGameLib.CodeEnumCreationGearSet**: `Low`, `Mid`, `High`
- **PreGameLib.CodeEnumRealmPopulation**: `Low`, `Medium`, `High`, `Full`
- **PreGameLib.CodeEnumRealmPVPType**: `PVE`, `PVP`
- **PreGameLib.CodeEnumRealmStatus**: `Unknown`, `Offline`, `Down`, `Standby`, `Up`
- **PreGameLib.CodeEnumCharacterModifyResults**: `DeleteOk`, `DeleteFailed`, `DeleteFailed_GuildMaster`, `CreateOk`, `CreateFailed`, `CreateFailed_Items`, `CreateFailed_UniqueName`, `CreateFailed_ActionBar`, `CreateFailed_Quests`, `CreateFailed_AccountFull`, `CreateFailed_InvalidName`, `CreateFailed_Faction`, `CreateFailed_Internal`, `RenameFailed`, `RenameFailed_Internal`, `RenameFailed_InvalidName`, `RenameFailed_UniqueName`, `RenameFailed_NoRename`, `RenameOk`, `RenameFailed_NoCurrency`, `RealmTransferFailed_InvalidRealm`, `RealmTransferOk`, `RealmTransferFailed_ServerDown`, `RealmTransferFailed_CharacterOnline`, `RealmTransferFailed_InvalidCharacter`, `RealmTransferFailed_CharacterLocked`, `RealmTransferFailed_NoCurrency`, `RealmTransferFailed_DbError`, `RealmTransferFailed_HasAuction`, `RealmTransferFailed_InGuild`, `RealmTransferFailed_HasCREDDExchange`, `RealmTransferFailed_CharacterBusy`, `RealmTransferFailed_HasMail`, `RealmTransferFailed_ServerFull`, `RedeemCREDDFailed_NoCREDD`, `RedeemCREDDFailed_NoEntitlement`, `RedeemCREDDFailed_Internal`, `RedeemCREDDOk`, `RedeemCREDDFailed_InvalidCREDD`, `RedeemCREDDFailed_PlatformError`, `RedeemCREDDFailed_PlatformPermaFail`, `RedeemCREDDFailed_PlatformTempFail`, `DeleteFailed_CharacterOnline`, `RenameFailed_CharacterOnline`, `CreateFailed_CharacterOnline`, `RealmTransferFailed_NoSubscription`, `RealmTransferFailed_Internal`, `RealmTransferFailed_Money`, `RealmTransferFailed_CharacterCooldown`, `RenameFailed_GameSessionMissing`, `RealmTransferFailed_HasSavedInstance`, `UndeleteOk`, `UndeleteFailed`
- **PreGameLib.CodeEnumCharacterSelectResults**: `FailedRename`, `Failed`, `FailedDisabled`, `FailedCharacterInWorld`
- **PreGameLib.CodeEnumAccountCurrency**: `None`, `CREDD`, `RealmTransfer`, `NameChange`, `Essence`, `MysticShiny`, `Omnibits`, `NCoins`, `Loyalty`, `ServiceToken`
- **PreGameLib.CodeEnumAccountOperationResult**: `Ok`, `GenericFail`, `DBError`, `MTXError`, `InvalidOffer`, `InvalidPrice`, `NotEnoughCurrency`, `NeedTransaction`, `InvalidAccountItem`, `InvalidPendingItem`, `InvalidInventoryItem`, `NoConnection`, `NoCharacter`, `AlreadyClaimed`, `MaxEntitlementCount`, `NoRegift`, `NoGifting`, `InvalidFriend`, `InvalidCoupon`, `CannotReturn`, `Prereq`, `CREDDExchangeNotLoaded`, `NoCREDD`, `NoMatchingOrder`, `InvalidCREDDOrder`, `Cooldown`, `MissingEntitlement`, `AlreadyClaimedMultiRedeem`
- **PreGameLib.CodeEnumAccountOperation**: `MTXPurchase`, `ClaimPending`, `ReturnPending`, `TakeItem`, `GiftItem`, `RedeemCoupon`, `GetCREDDExchangeInfo`, `SellCREDD`, `BuyCREDD`, `CancelCREDDOrder`, `ExpireCREDDOrder`, `SellCREDDComplete`, `BuyCREDDComplete`, `CREDDRedeem`, `RequestDailyLoginRewards`
- **PreGameLib.CodeEnumModelAttachment**: `SpellMisc01`, `PropMisc01`, `FXMisc01`, `FXMisc02`, `FXMisc03`, `FXMisc04`, `FXMisc05`, `FXMisc06`, `FXMisc07`, `Passenger01`, `Passenger02`, `Passenger03`, `Passenger04`, `Passenger05`, `Passenger06`, `Passenger07`, `Passenger08`, `Passenger09`, `Passenger10`, `Head`
- **PreGameLib.CodeEnumCharacterCreationStart**: `Arkship`, `Demo01`, `Demo02`, `Nexus`, `PreTutorial`, `CostumeOnly`
- **PreGameLib.CodeEnumGameMode**: `West`, `China`
- **PreGameLib.CodeEnumModelSequence**: `APState0Idle`, `APState1Idle`, `APState2Idle`, `PistolsReady`, `ClawsReady`, `HeavyGunReady`, `TwoHReady`, `EsperReady`, `ShockPaddlesReady`, `PistolsStand`, `ClawsStand`, `TwoHGunStand`, `TwoHStand`, `DefaultStand`, `ShockPaddlesStand`, `DefaultStartScreenLoop01`, `DefaultExileStartScreenLoop01`, `DefaultDominionStartScreenLoop01`
