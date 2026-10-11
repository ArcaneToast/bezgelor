# CharacterScreenLib

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* library

*Flags:* DevOnly

A library that is used during the character creation and character select. This library is not publicly available.

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 32 | 0 | 17 | 1 | 66 | 3 |

## Functions

[ExitToRealmSelect](#fn-exittorealmselect) · [ExitToLogin](#fn-exittologin) · [WasDisconnectedForLag](#fn-wasdisconnectedforlag) · [CreateCharacter](#fn-createcharacter) · [DeleteCharacter](#fn-deletecharacter) · [SelectCharacter](#fn-selectcharacter) · [RenameCharacter](#fn-renamecharacter) · [GetCharacterCreation](#fn-getcharactercreation) · [GetRaceName](#fn-getracename) · [GetClassName](#fn-getclassname) · [GetPlayerPaths](#fn-getplayerpaths) · [IsCharacterNameValid](#fn-ischaracternamevalid) · [GetCharacterCreationIdsByValues](#fn-getcharactercreationidsbyvalues) · [ApplyCharacterToActor](#fn-applycharactertoactor) · [ApplyCharacterToCostumeWindow](#fn-applycharactertocostumewindow) · [GetRealmInfo](#fn-getrealminfo) · [GetRealmTransferDestinations](#fn-getrealmtransferdestinations) · [GetNumCharacterReservations](#fn-getnumcharacterreservations) · [RealmTransfer](#fn-realmtransfer) · [GetSubscriptionExpired](#fn-getsubscriptionexpired) · [GetGameTimeHoursRemaining](#fn-getgametimehoursremaining) · [IsCharacterNamePartValid](#fn-ischaracternamepartvalid) · [GetBaseCharacterSlots](#fn-getbasecharacterslots) · [GetGameMode](#fn-getgamemode) · [GetDeletedCharacterInfo](#fn-getdeletedcharacterinfo) · [InitiatePTRCharacterCopy](#fn-initiateptrcharactercopy) · [GetCharacterCreationById](#fn-getcharactercreationbyid) · [GetFactionRestriction](#fn-getfactionrestriction) · [GetFreeLevel50sRemaining](#fn-getfreelevel50sremaining) · [GetMaxCharacterLevelAchieved](#fn-getmaxcharacterlevelachieved) · [HasReceivedCharacterList](#fn-hasreceivedcharacterlist) · [IsCharacterCreationStartAllowed](#fn-ischaractercreationstartallowed)

## Events fired by this library

| Event | Description | Trigger confidence | Server message / trigger |
|---|---|---|---|
| [CharacterList](../events/C.md#ev-characterlist) |  | inferred from naming | (inferred) ServerCharacterList, ServerGenericUnlockCharacterList |
| [CharacterCreateFailed](../events/C.md#ev-charactercreatefailed) | Fires whenever the server rejected the player's attempt at character creation. | inferred from naming | (inferred) ServerCharacterCreate |
| [CharacterDelete](../events/C.md#ev-characterdelete) |  | inferred from naming | (inferred) ServerCharacterDeleteResult, ServerCharacterDeletedInfo |
| [CharacterRename](../events/C.md#ev-characterrename) |  | inferred from naming | (inferred) ServerCharacterRenameResult |
| [CharacterSelectFail](../events/C.md#ev-characterselectfail) |  | inferred from naming | (inferred) ServerCharacterSelectFail |
| [QueueStatus](../events/Q.md#ev-queuestatus) |  | inferred from naming | (inferred) ServerMatchingQueueStatus, ServerQueueStatus |
| [RealmTransferFlags](../events/R.md#ev-realmtransferflags) |  | client-internal |  |
| [TransferDestinationRealmList](../events/T.md#ev-transferdestinationrealmlist) |  | inferred from naming | (inferred) ServerRealmList, ServerTransferDestinationRealmList |
| [RealmTrasnferResult](../events/R.md#ev-realmtrasnferresult) |  | unknown |  |
| [QueueFinished](../events/Q.md#ev-queuefinished) |  | inferred from naming | (inferred) ServerQueueFinish |
| [SubscriptionExpired](../events/S.md#ev-subscriptionexpired) |  | client-internal |  |
| [GameTimeHoursRemaining](../events/G.md#ev-gametimehoursremaining) |  | client-internal |  |
| [RealmTransferResult](../events/R.md#ev-realmtransferresult) |  | inferred from naming | (inferred) ServerRealmTransferResult |
| [RealmBroadcast](../events/R.md#ev-realmbroadcast) |  | inferred from naming | (inferred) ServerRealmBroadcast |
| [CharacterDisabled](../events/C.md#ev-characterdisabled) |  | inferred from naming | (inferred) ServerCharacterDisabled |
| [CharacterBack](../events/C.md#ev-characterback) |  | client-internal |  |
| [PTRCharacterCopyQueued](../events/P.md#ev-ptrcharactercopyqueued) |  | inferred from naming | (inferred) ServerPtrCharacterCopyQueued |

## Function reference

<a id="fn-exittorealmselect"></a>
### ExitToRealmSelect

`CharacterScreenLib.ExitToRealmSelect()`

*Docs flags:* DevOnly, Incomplete

*Used by shipped addons:* 3 call sites in 2 addons: [PreGame/Character](../addons/PreGame-Character.md) (2), [PreGame/CharacterSelection](../addons/PreGame-CharacterSelection.md) (1).

<a id="fn-exittologin"></a>
### ExitToLogin

`CharacterScreenLib.ExitToLogin()`

*Docs flags:* DevOnly, Incomplete

*Used by shipped addons:* 3 call sites in 1 addon: [PreGame/Character](../addons/PreGame-Character.md) (3).

<a id="fn-wasdisconnectedforlag"></a>
### WasDisconnectedForLag

`CharacterScreenLib.WasDisconnectedForLag()`

*Docs flags:* DevOnly, Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [PreGame/Character](../addons/PreGame-Character.md) (1).

<a id="fn-createcharacter"></a>
### CreateCharacter

`CharacterScreenLib.CreateCharacter()`

*Docs flags:* DevOnly, Incomplete

*Used by shipped addons:* 3 call sites in 1 addon: [PreGame/Character](../addons/PreGame-Character.md) (3).

<a id="fn-deletecharacter"></a>
### DeleteCharacter

`CharacterScreenLib.DeleteCharacter()`

*Docs flags:* DevOnly, Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [PreGame/CharacterSelection](../addons/PreGame-CharacterSelection.md) (1).

<a id="fn-selectcharacter"></a>
### SelectCharacter

`CharacterScreenLib.SelectCharacter()`

*Docs flags:* DevOnly, Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [PreGame/CharacterSelection](../addons/PreGame-CharacterSelection.md) (1).

<a id="fn-renamecharacter"></a>
### RenameCharacter

`CharacterScreenLib.RenameCharacter()`

*Docs flags:* DevOnly, Incomplete

*Used by shipped addons:* 3 call sites in 2 addons: [PreGame/AccountServices](../addons/PreGame-AccountServices.md) (2), [PreGame/CharacterSelection](../addons/PreGame-CharacterSelection.md) (1).

<a id="fn-getcharactercreation"></a>
### GetCharacterCreation

`CharacterScreenLib.GetCharacterCreation()`

*Docs flags:* DevOnly, Incomplete

*Used by shipped addons:* 3 call sites in 1 addon: [PreGame/Character](../addons/PreGame-Character.md) (3).

<a id="fn-getracename"></a>
### GetRaceName

`CharacterScreenLib.GetRaceName()`

*Docs flags:* DevOnly, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getclassname"></a>
### GetClassName

`CharacterScreenLib.GetClassName()`

*Docs flags:* DevOnly, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getplayerpaths"></a>
### GetPlayerPaths

`CharacterScreenLib.GetPlayerPaths()`

*Docs flags:* DevOnly, Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [PreGame/Character](../addons/PreGame-Character.md) (1).

<a id="fn-ischaracternamevalid"></a>
### IsCharacterNameValid

`CharacterScreenLib.IsCharacterNameValid()`

*Docs flags:* DevOnly, Incomplete

*Used by shipped addons:* 4 call sites in 3 addons: [PreGame/Character](../addons/PreGame-Character.md) (2), [PreGame/AccountServices](../addons/PreGame-AccountServices.md) (1), [PreGame/CharacterSelection](../addons/PreGame-CharacterSelection.md) (1).

<a id="fn-getcharactercreationidsbyvalues"></a>
### GetCharacterCreationIdsByValues

`CharacterScreenLib.GetCharacterCreationIdsByValues()`

*Docs flags:* DevOnly, Incomplete

*Used by shipped addons:* 4 call sites in 1 addon: [PreGame/Character](../addons/PreGame-Character.md) (4).

<a id="fn-applycharactertoactor"></a>
### ApplyCharacterToActor

`CharacterScreenLib.ApplyCharacterToActor()`

*Docs flags:* DevOnly, Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [PreGame/Character](../addons/PreGame-Character.md) (1).

<a id="fn-applycharactertocostumewindow"></a>
### ApplyCharacterToCostumeWindow

`CharacterScreenLib.ApplyCharacterToCostumeWindow()`

*Docs flags:* DevOnly, Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [PreGame/CharacterSelection](../addons/PreGame-CharacterSelection.md) (1).

<a id="fn-getrealminfo"></a>
### GetRealmInfo

`CharacterScreenLib.GetRealmInfo()`

*Docs flags:* DevOnly, Incomplete

*Used by shipped addons:* 10 call sites in 3 addons: [PreGame/CharacterSelection](../addons/PreGame-CharacterSelection.md) (4), [PreGame/AccountServices](../addons/PreGame-AccountServices.md) (3), [PreGame/Character](../addons/PreGame-Character.md) (3).

<a id="fn-getrealmtransferdestinations"></a>
### GetRealmTransferDestinations

`CharacterScreenLib.GetRealmTransferDestinations()`

*Docs flags:* DevOnly, Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [PreGame/AccountServices](../addons/PreGame-AccountServices.md) (2).

<a id="fn-getnumcharacterreservations"></a>
### GetNumCharacterReservations

`CharacterScreenLib.GetNumCharacterReservations()`

*Docs flags:* DevOnly, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-realmtransfer"></a>
### RealmTransfer

`CharacterScreenLib.RealmTransfer()`

*Docs flags:* DevOnly, Incomplete

*Used by shipped addons:* 3 call sites in 1 addon: [PreGame/AccountServices](../addons/PreGame-AccountServices.md) (3).

<a id="fn-getsubscriptionexpired"></a>
### GetSubscriptionExpired

`CharacterScreenLib.GetSubscriptionExpired()`

*Docs flags:* Deprecated, DevOnly, Incomplete

*Used by shipped addons:* 3 call sites in 1 addon: [PreGame/Character](../addons/PreGame-Character.md) (3).

<a id="fn-getgametimehoursremaining"></a>
### GetGameTimeHoursRemaining

`CharacterScreenLib.GetGameTimeHoursRemaining()`

*Docs flags:* Deprecated, DevOnly, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-ischaracternamepartvalid"></a>
### IsCharacterNamePartValid

`CharacterScreenLib.IsCharacterNamePartValid()`

*Docs flags:* Incomplete

*Used by shipped addons:* 8 call sites in 3 addons: [PreGame/Character](../addons/PreGame-Character.md) (4), [PreGame/AccountServices](../addons/PreGame-AccountServices.md) (2), [PreGame/CharacterSelection](../addons/PreGame-CharacterSelection.md) (2).

<a id="fn-getbasecharacterslots"></a>
### GetBaseCharacterSlots

`CharacterScreenLib.GetBaseCharacterSlots()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [PreGame/CharacterSelection](../addons/PreGame-CharacterSelection.md) (1).

<a id="fn-getgamemode"></a>
### GetGameMode

`CharacterScreenLib.GetGameMode()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [PreGame/CharacterSelection](../addons/PreGame-CharacterSelection.md) (1).

<a id="fn-getdeletedcharacterinfo"></a>
### GetDeletedCharacterInfo

`CharacterScreenLib.GetDeletedCharacterInfo()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-initiateptrcharactercopy"></a>
### InitiatePTRCharacterCopy

`CharacterScreenLib.InitiatePTRCharacterCopy()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [PreGame/AccountServices](../addons/PreGame-AccountServices.md) (1).

<a id="fn-getcharactercreationbyid"></a>
### GetCharacterCreationById

`CharacterScreenLib.GetCharacterCreationById()`

*Docs flags:* Undocumented

*Used by shipped addons:* 1 call site in 1 addon: [PreGame/Character](../addons/PreGame-Character.md) (1).

<a id="fn-getfactionrestriction"></a>
### GetFactionRestriction

`CharacterScreenLib.GetFactionRestriction()`

*Docs flags:* Undocumented

*Used by shipped addons:* 1 call site in 1 addon: [PreGame/CharacterSelection](../addons/PreGame-CharacterSelection.md) (1).

<a id="fn-getfreelevel50sremaining"></a>
### GetFreeLevel50sRemaining

`CharacterScreenLib.GetFreeLevel50sRemaining()`

*Docs flags:* Undocumented

*Used by shipped addons:* 3 call sites in 2 addons: [PreGame/Character](../addons/PreGame-Character.md) (2), [PreGame/CharacterSelection](../addons/PreGame-CharacterSelection.md) (1).

<a id="fn-getmaxcharacterlevelachieved"></a>
### GetMaxCharacterLevelAchieved

`CharacterScreenLib.GetMaxCharacterLevelAchieved()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-hasreceivedcharacterlist"></a>
### HasReceivedCharacterList

`CharacterScreenLib.HasReceivedCharacterList()`

*Docs flags:* Undocumented

*Used by shipped addons:* 2 call sites in 2 addons: [PreGame/Character](../addons/PreGame-Character.md) (1), [PreGame/CharacterSelection](../addons/PreGame-CharacterSelection.md) (1).

<a id="fn-ischaractercreationstartallowed"></a>
### IsCharacterCreationStartAllowed

`CharacterScreenLib.IsCharacterCreationStartAllowed()`

*Docs flags:* Undocumented

*Used by shipped addons:* 1 call site in 1 addon: [PreGame/Character](../addons/PreGame-Character.md) (1).

## Event reference

Full entries (registering addons, server trace) are in [events.md](../events.md).

<a id="ev-characterlist"></a>
### CharacterList


[Full entry →](../events/C.md#ev-characterlist)

<a id="ev-charactercreatefailed"></a>
### CharacterCreateFailed

Fires whenever the server rejected the player's attempt at character creation.


[Full entry →](../events/C.md#ev-charactercreatefailed)

<a id="ev-characterdelete"></a>
### CharacterDelete


[Full entry →](../events/C.md#ev-characterdelete)

<a id="ev-characterrename"></a>
### CharacterRename


[Full entry →](../events/C.md#ev-characterrename)

<a id="ev-characterselectfail"></a>
### CharacterSelectFail


[Full entry →](../events/C.md#ev-characterselectfail)

<a id="ev-queuestatus"></a>
### QueueStatus


[Full entry →](../events/Q.md#ev-queuestatus)

<a id="ev-realmtransferflags"></a>
### RealmTransferFlags


[Full entry →](../events/R.md#ev-realmtransferflags)

<a id="ev-transferdestinationrealmlist"></a>
### TransferDestinationRealmList


[Full entry →](../events/T.md#ev-transferdestinationrealmlist)

<a id="ev-realmtrasnferresult"></a>
### RealmTrasnferResult


[Full entry →](../events/R.md#ev-realmtrasnferresult)

<a id="ev-queuefinished"></a>
### QueueFinished


[Full entry →](../events/Q.md#ev-queuefinished)

<a id="ev-subscriptionexpired"></a>
### SubscriptionExpired


[Full entry →](../events/S.md#ev-subscriptionexpired)

<a id="ev-gametimehoursremaining"></a>
### GameTimeHoursRemaining


[Full entry →](../events/G.md#ev-gametimehoursremaining)

<a id="ev-realmtransferresult"></a>
### RealmTransferResult


[Full entry →](../events/R.md#ev-realmtransferresult)

<a id="ev-realmbroadcast"></a>
### RealmBroadcast


[Full entry →](../events/R.md#ev-realmbroadcast)

<a id="ev-characterdisabled"></a>
### CharacterDisabled


[Full entry →](../events/C.md#ev-characterdisabled)

<a id="ev-characterback"></a>
### CharacterBack


[Full entry →](../events/C.md#ev-characterback)

<a id="ev-ptrcharactercopyqueued"></a>
### PTRCharacterCopyQueued


[Full entry →](../events/P.md#ev-ptrcharactercopyqueued)

## Undocumented functions

These names are missing from the bundled docs but appear in the client binary's Lua registration table for CharacterScreenLib or are called by shipped addons. They are listed in the function reference with the *Undocumented* flag; signatures are unknown, so check shipped addon usage.

[`GetCharacterCreationById`](#fn-getcharactercreationbyid), [`GetFactionRestriction`](#fn-getfactionrestriction), [`GetFreeLevel50sRemaining`](#fn-getfreelevel50sremaining), [`GetMaxCharacterLevelAchieved`](#fn-getmaxcharacterlevelachieved), [`HasReceivedCharacterList`](#fn-hasreceivedcharacterlist), [`IsCharacterCreationStartAllowed`](#fn-ischaractercreationstartallowed)

## Enumerations

- **CharacterScreenLib.CodeEnumGameMode**: `West`, `China`
