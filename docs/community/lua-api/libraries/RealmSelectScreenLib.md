# RealmSelectScreenLib

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* library

*Flags:* DevOnly, Incomplete

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 6 | 0 | 3 | 0 | 5 | 1 |

## Functions

[GetRealmList](#fn-getrealmlist) · [GetRealmMessages](#fn-getrealmmessages) · [SetCurrentRealm](#fn-setcurrentrealm) · [SelectRealm](#fn-selectrealm) · [ExitToLogin](#fn-exittologin) · [ExitToCharacter](#fn-exittocharacter)

## Events fired by this library

| Event | Description | Trigger confidence | Server message / trigger |
|---|---|---|---|
| [RealmListChanged](../events/R.md#ev-realmlistchanged) |  | inferred from naming | (inferred) ServerRealmList |
| [RealmBroadcast](../events/R.md#ev-realmbroadcast) |  | inferred from naming | (inferred) ServerRealmBroadcast |
| [RealmBack](../events/R.md#ev-realmback) |  | client-internal |  |

## Function reference

<a id="fn-getrealmlist"></a>
### GetRealmList

`RealmSelectScreenLib.GetRealmList()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [PreGame/RealmSelect](../addons/PreGame-RealmSelect.md) (1).

<a id="fn-getrealmmessages"></a>
### GetRealmMessages

`RealmSelectScreenLib.GetRealmMessages()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [PreGame/RealmSelect](../addons/PreGame-RealmSelect.md) (1).

<a id="fn-setcurrentrealm"></a>
### SetCurrentRealm

`RealmSelectScreenLib.SetCurrentRealm()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [PreGame/RealmSelect](../addons/PreGame-RealmSelect.md) (1).

<a id="fn-selectrealm"></a>
### SelectRealm

`RealmSelectScreenLib.SelectRealm()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [PreGame/RealmSelect](../addons/PreGame-RealmSelect.md) (1).

<a id="fn-exittologin"></a>
### ExitToLogin

`RealmSelectScreenLib.ExitToLogin()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-exittocharacter"></a>
### ExitToCharacter

`RealmSelectScreenLib.ExitToCharacter()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [PreGame/RealmSelect](../addons/PreGame-RealmSelect.md) (1).

## Event reference

Full entries (registering addons, server trace) are in [events.md](../events.md).

<a id="ev-realmlistchanged"></a>
### RealmListChanged


[Full entry →](../events/R.md#ev-realmlistchanged)

<a id="ev-realmbroadcast"></a>
### RealmBroadcast


[Full entry →](../events/R.md#ev-realmbroadcast)

<a id="ev-realmback"></a>
### RealmBack


[Full entry →](../events/R.md#ev-realmback)
