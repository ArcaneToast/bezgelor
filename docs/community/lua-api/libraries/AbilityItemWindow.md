# AbilityItemWindow

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* window control; inherits Window

*Flags:* Incomplete

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 9 | 6 | 1 | 0 | 28 | 1 |

## Functions

[GetCurrentZoneIndex](#fn-getcurrentzoneindex) · [GetFrameType](#fn-getframetype) · [GetItem](#fn-getitem) · [GetZoneCount](#fn-getzonecount) · [GetZoneInfo](#fn-getzoneinfo) · [IsShowLabelsOn](#fn-isshowlabelson) · [SetContentId](#fn-setcontentid) · [SetZone](#fn-setzone) · [ShowLabels](#fn-showlabels)

## Methods

[GetAbilityId](#m-getabilityid) · [SetAbilityId](#m-setabilityid) · [GetAbilityDescription](#m-getabilitydescription) · [GetAbilityName](#m-getabilityname) · [SetSelected](#m-setselected) · [GetAbilityTierId](#m-getabilitytierid)

*Method usage counts attribute `obj:Method(...)` calls in addons to this type only when the method name is unique to it (or defined on the base `Window`), so counts for common names are omitted.*

## Events fired by this window control

| Event | Description | Trigger confidence | Server message / trigger |
|---|---|---|---|
| [AbilitySelected](../events/A.md#ev-abilityselected) |  | unknown |  |

## Function reference

<a id="fn-getcurrentzoneindex"></a>
### GetCurrentZoneIndex

`AbilityItemWindow.GetCurrentZoneIndex()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getframetype"></a>
### GetFrameType

`AbilityItemWindow.GetFrameType()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getitem"></a>
### GetItem

`AbilityItemWindow.GetItem()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getzonecount"></a>
### GetZoneCount

`AbilityItemWindow.GetZoneCount()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getzoneinfo"></a>
### GetZoneInfo

`AbilityItemWindow.GetZoneInfo()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-isshowlabelson"></a>
### IsShowLabelsOn

`AbilityItemWindow.IsShowLabelsOn()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-setcontentid"></a>
### SetContentId

`AbilityItemWindow.SetContentId()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-setzone"></a>
### SetZone

`AbilityItemWindow.SetZone()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-showlabels"></a>
### ShowLabels

`AbilityItemWindow.ShowLabels()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

## Method reference

<a id="m-getabilityid"></a>
### GetAbilityId

`AbilityItemWindow:GetAbilityId()`

*Docs flags:* Incomplete

Does a lua_pushinteger of the caller's m_iSpellId.

*Used by shipped addons:* 12 call sites in 1 addon: [Abilities](../addons/Abilities.md) (12).

<a id="m-setabilityid"></a>
### SetAbilityId

`AbilityItemWindow:SetAbilityId(nSpellId?)`

*Docs flags:* Incomplete

Sets the caller's ability id to nSpellId.

| Parameter | Type | Description |
|---|---|---|
| `nSpellId` | Integer |  (default: `-1`) |

*Used by shipped addons:* 13 call sites in 1 addon: [Abilities](../addons/Abilities.md) (13).

<a id="m-getabilitydescription"></a>
### GetAbilityDescription

`AbilityItemWindow:GetAbilityDescription()`

*Docs flags:* Incomplete

Does a lua_pushwstring of the ability's description from the tool tip id, or "" if the ability is not found.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getabilityname"></a>
### GetAbilityName

`AbilityItemWindow:GetAbilityName()`

*Docs flags:* Incomplete

Does a lua_pushwstring of the ability's name from the name id, or "" if the ability is not found.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setselected"></a>
### SetSelected

`AbilityItemWindow:SetSelected(bSelected)`

*Docs flags:* Incomplete

Sets the caller's m_bSelected boolean to bSelected.

| Parameter | Type | Description |
|---|---|---|
| `bSelected` | Boolean |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getabilitytierid"></a>
### GetAbilityTierId

`AbilityItemWindow:GetAbilityTierId()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 1 addon: [Abilities](../addons/Abilities.md) (3).

## Event reference

Full entries (registering addons, server trace) are in [events.md](../events.md).

<a id="ev-abilityselected"></a>
### AbilitySelected


[Full entry →](../events/A.md#ev-abilityselected)

## Undocumented functions

These names are missing from the bundled docs but appear in the client binary's Lua registration table for AbilityItemWindow or are called by shipped addons. They are listed in the function reference with the *Undocumented* flag; signatures are unknown, so check shipped addon usage.

[`GetCurrentZoneIndex`](#fn-getcurrentzoneindex), [`GetFrameType`](#fn-getframetype), [`GetItem`](#fn-getitem), [`GetZoneCount`](#fn-getzonecount), [`GetZoneInfo`](#fn-getzoneinfo), [`IsShowLabelsOn`](#fn-isshowlabelson), [`SetContentId`](#fn-setcontentid), [`SetZone`](#fn-setzone), [`ShowLabels`](#fn-showlabels)
