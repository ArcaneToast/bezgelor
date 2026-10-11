# ScreenModelActor

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* object

*Flags:* DevOnly, Incomplete

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 3 | 25 | 4 | 0 | 81 | 6 |

## Functions

[GetFaction](#fn-getfaction) · [GetGender](#fn-getgender) · [GetRace](#fn-getrace)

## Methods

[SetPosition](#m-setposition) · [AttachToActor](#m-attachtoactor) · [Animate](#m-animate) · [SetBone](#m-setbone) · [GetBones](#m-getbones) · [SetLook](#m-setlook) · [GetLooks](#m-getlooks) · [AttachCamera](#m-attachcamera) · [SetItemsByCreationId](#m-setitemsbycreationid) · [Remove](#m-remove) · [GetLookIndexes](#m-getlookindexes) · [IsDrawable](#m-isdrawable) · [SetFaction](#m-setfaction) · [GetSliderCodes](#m-getslidercodes) · [SetBySliderCodes](#m-setbyslidercodes) · [SetWeaponSheath](#m-setweaponsheath) · [SetDefaultSequence](#m-setdefaultsequence) · [IsWeaponEquipped](#m-isweaponequipped) · [SetItemsByCreationGearSet](#m-setitemsbycreationgearset) · [ActorMouseEnter](#m-actormouseenter) · [FollowActor](#m-followactor) · [GetPresetSliderCodes](#m-getpresetslidercodes) · [GetAttachPointOnScreen](#m-getattachpointonscreen) · [SetMouseInteraction](#m-setmouseinteraction) · [SetHighlightColor](#m-sethighlightcolor)

*Method usage counts attribute `obj:Method(...)` calls in addons to this type only when the method name is unique to it (or defined on the base `Window`), so counts for common names are omitted.*

## Events fired by this object

| Event | Description | Trigger confidence | Server message / trigger |
|---|---|---|---|
| [AnimationFinished](../events/A.md#ev-animationfinished) |  | client-internal |  |
| [ActorClicked](../events/A.md#ev-actorclicked) |  | client-internal |  |
| [ActorMouseExit](../events/A.md#ev-actormouseexit) |  | client-internal |  |
| [ActorMouseEnter](../events/A.md#ev-actormouseenter) |  | client-internal |  |

## Function reference

<a id="fn-getfaction"></a>
### GetFaction

`ScreenModelActor.GetFaction()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getgender"></a>
### GetGender

`ScreenModelActor.GetGender()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getrace"></a>
### GetRace

`ScreenModelActor.GetRace()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

## Method reference

<a id="m-setposition"></a>
### SetPosition

`ScreenModelActor:SetPosition()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-attachtoactor"></a>
### AttachToActor

`ScreenModelActor:AttachToActor()`

*Docs flags:* Incomplete

*Used by shipped addons:* 4 call sites in 3 addons: [PreGame/Character](../addons/PreGame-Character.md) (2), [PreGame/CharacterSelection](../addons/PreGame-CharacterSelection.md) (1), [PreGame/RealmSelect](../addons/PreGame-RealmSelect.md) (1).

<a id="m-animate"></a>
### Animate

`ScreenModelActor:Animate()`

*Docs flags:* Incomplete

*Used by shipped addons:* 41 call sites in 4 addons: [PreGame/Character](../addons/PreGame-Character.md) (26), [PreGame/CharacterSelection](../addons/PreGame-CharacterSelection.md) (12), [PreGame/RealmSelect](../addons/PreGame-RealmSelect.md) (2), [PreGame/Login](../addons/PreGame-Login.md) (1).

<a id="m-setbone"></a>
### SetBone

`ScreenModelActor:SetBone()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getbones"></a>
### GetBones

`ScreenModelActor:GetBones()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setlook"></a>
### SetLook

`ScreenModelActor:SetLook()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getlooks"></a>
### GetLooks

`ScreenModelActor:GetLooks()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-attachcamera"></a>
### AttachCamera

`ScreenModelActor:AttachCamera()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 3 addons: [PreGame/Character](../addons/PreGame-Character.md) (1), [PreGame/Login](../addons/PreGame-Login.md) (1), [PreGame/RealmSelect](../addons/PreGame-RealmSelect.md) (1).

<a id="m-setitemsbycreationid"></a>
### SetItemsByCreationId

`ScreenModelActor:SetItemsByCreationId()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-remove"></a>
### Remove

`ScreenModelActor:Remove()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 2 addons: [PreGame/Character](../addons/PreGame-Character.md) (1), [Util](../addons/Util.md) (1).

<a id="m-getlookindexes"></a>
### GetLookIndexes

`ScreenModelActor:GetLookIndexes()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-isdrawable"></a>
### IsDrawable

`ScreenModelActor:IsDrawable()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setfaction"></a>
### SetFaction

`ScreenModelActor:SetFaction()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 1 addon: [PreGame/Character](../addons/PreGame-Character.md) (3).

<a id="m-getslidercodes"></a>
### GetSliderCodes

`ScreenModelActor:GetSliderCodes()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setbyslidercodes"></a>
### SetBySliderCodes

`ScreenModelActor:SetBySliderCodes()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setweaponsheath"></a>
### SetWeaponSheath

`ScreenModelActor:SetWeaponSheath()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 2 addons: [PreGame/Character](../addons/PreGame-Character.md) (1), [PreGame/CharacterSelection](../addons/PreGame-CharacterSelection.md) (1).

<a id="m-setdefaultsequence"></a>
### SetDefaultSequence

`ScreenModelActor:SetDefaultSequence()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [PreGame/RealmSelect](../addons/PreGame-RealmSelect.md) (1).

<a id="m-isweaponequipped"></a>
### IsWeaponEquipped

`ScreenModelActor:IsWeaponEquipped()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 1 addon: [ActionBarFrame](../addons/ActionBarFrame.md) (3).

<a id="m-setitemsbycreationgearset"></a>
### SetItemsByCreationGearSet

`ScreenModelActor:SetItemsByCreationGearSet()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [PreGame/Character](../addons/PreGame-Character.md) (1).

<a id="m-actormouseenter"></a>
### ActorMouseEnter

`ScreenModelActor:ActorMouseEnter()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-followactor"></a>
### FollowActor

`ScreenModelActor:FollowActor()`

*Docs flags:* Incomplete

*Used by shipped addons:* 19 call sites in 2 addons: [PreGame/Character](../addons/PreGame-Character.md) (15), [PreGame/CharacterSelection](../addons/PreGame-CharacterSelection.md) (4).

<a id="m-getpresetslidercodes"></a>
### GetPresetSliderCodes

`ScreenModelActor:GetPresetSliderCodes()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getattachpointonscreen"></a>
### GetAttachPointOnScreen

`ScreenModelActor:GetAttachPointOnScreen()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setmouseinteraction"></a>
### SetMouseInteraction

`ScreenModelActor:SetMouseInteraction()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [PreGame/Character](../addons/PreGame-Character.md) (1).

<a id="m-sethighlightcolor"></a>
### SetHighlightColor

`ScreenModelActor:SetHighlightColor()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [PreGame/Character](../addons/PreGame-Character.md) (1).

## Event reference

Full entries (registering addons, server trace) are in [events.md](../events.md).

<a id="ev-animationfinished"></a>
### AnimationFinished


[Full entry →](../events/A.md#ev-animationfinished)

<a id="ev-actorclicked"></a>
### ActorClicked


[Full entry →](../events/A.md#ev-actorclicked)

<a id="ev-actormouseexit"></a>
### ActorMouseExit


[Full entry →](../events/A.md#ev-actormouseexit)

<a id="ev-actormouseenter"></a>
### ActorMouseEnter


[Full entry →](../events/A.md#ev-actormouseenter)

## Undocumented functions

These names are missing from the bundled docs but appear in the client binary's Lua registration table for ScreenModelActor or are called by shipped addons. They are listed in the function reference with the *Undocumented* flag; signatures are unknown, so check shipped addon usage.

[`GetFaction`](#fn-getfaction), [`GetGender`](#fn-getgender), [`GetRace`](#fn-getrace)
