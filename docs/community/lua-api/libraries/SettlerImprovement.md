# SettlerImprovement

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* object; instance prefix `set`

*Flags:* Incomplete

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 1 | 11 | 0 | 0 | 11 | 1 |

## Functions

[is](#fn-is)

## Methods

[GetName](#m-getname) · [GetContributionValue](#m-getcontributionvalue) · [GetRemainingTime](#m-getremainingtime) · [IsInfiniteDuration](#m-isinfiniteduration) · [GetCurrentTier](#m-getcurrenttier) · [GetAvenueType](#m-getavenuetype) · [GetPosition](#m-getposition) · [GetImprovements](#m-getimprovements) · [BuildTier](#m-buildtier) · [__eq](#m-eq) · [__gc](#m-gc)

*Method usage counts attribute `obj:Method(...)` calls in addons to this type only when the method name is unique to it (or defined on the base `Window`), so counts for common names are omitted.*

## Function reference

<a id="fn-is"></a>
### is

`SettlerImprovement.is()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

## Method reference

<a id="m-getname"></a>
### GetName

`SettlerImprovement:GetName()`

*Docs flags:* Incomplete

Returns the name for the improvement

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getcontributionvalue"></a>
### GetContributionValue

`SettlerImprovement:GetContributionValue()`

*Docs flags:* Incomplete

Returns the amount the improvement advances it's avenue

*Used by shipped addons:* 2 call sites in 1 addon: [BuildMap](../addons/BuildMap.md) (2).

<a id="m-getremainingtime"></a>
### GetRemainingTime

`SettlerImprovement:GetRemainingTime()`

*Docs flags:* Incomplete

The amount of time before a built improvement despawns

*Used by shipped addons:* 1 call site in 1 addon: [BuildMap](../addons/BuildMap.md) (1).

<a id="m-isinfiniteduration"></a>
### IsInfiniteDuration

`SettlerImprovement:IsInfiniteDuration()`

*Docs flags:* Incomplete

Returns whether or not an improvment has an infinite duration

*Used by shipped addons:* 1 call site in 1 addon: [BuildMap](../addons/BuildMap.md) (1).

<a id="m-getcurrenttier"></a>
### GetCurrentTier

`SettlerImprovement:GetCurrentTier()`

*Docs flags:* Incomplete

Returns the tier of the currently built version of an improvement

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getavenuetype"></a>
### GetAvenueType

`SettlerImprovement:GetAvenueType()`

*Docs flags:* Incomplete

Returns an integer representing the avenue that the improvement contributes to. 0 = Economy 1 = Security 2 = Quality of Life

*Used by shipped addons:* 6 call sites in 1 addon: [BuildMap](../addons/BuildMap.md) (6).

<a id="m-getposition"></a>
### GetPosition

`SettlerImprovement:GetPosition()`

*Docs flags:* Incomplete

Returns a table containing the position of the improvement. If the object does not exist or the location is invalid, this function will return nil.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getimprovements"></a>
### GetImprovements

`SettlerImprovement:GetImprovements()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-buildtier"></a>
### BuildTier

`SettlerImprovement:BuildTier()`

*Docs flags:* Incomplete

*Client binary trace:* sends `ClientPathSettlerImprovementBuildTier` (0x670).

*Used by shipped addons:* 1 call site in 1 addon: [BuildMap](../addons/BuildMap.md) (1).

<a id="m-eq"></a>
### __eq

`SettlerImprovement:__eq()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-gc"></a>
### __gc

`SettlerImprovement:__gc()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.
