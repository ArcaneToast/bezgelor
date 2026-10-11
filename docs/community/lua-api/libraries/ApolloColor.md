# ApolloColor

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* object; instance prefix `cr`

ApolloColors are the primary way that the UI uses colors. There are a number predefined colors, which can be found under Virtual colors section of Houston's color chooser. Addon developers can also create their own ApolloColors using a string with the color's ARGB values in hex format.

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 4 | 6 | 0 | 0 | 519 | 77 |

## Functions

[new](#fn-new) · [is](#fn-is) · [SetColor](#fn-setcolor) · [GetColorString](#fn-getcolorstring)

## Methods

[IsSameColorAs](#m-issamecoloras) · [ToTable](#m-totable) · [IsLinked](#m-islinked) · [__eq](#m-eq) · [__gc](#m-gc) · [__index](#m-index)

*Method usage counts attribute `obj:Method(...)` calls in addons to this type only when the method name is unique to it (or defined on the base `Window`), so counts for common names are omitted.*

## Function reference

<a id="fn-new"></a>
### new

`ApolloColor.new()`

*Docs flags:* Incomplete

Creates a new ApolloColor object.

*Remarks:* This can be created using a string with the ApolloColor's name, a string with the color's ARGB values in hex, a table with the color's ARGB values, or a set of integers using the ARGB values.

*Developer note (from the docs):* This is a pain to write simply because there are so many different options for what kinds of variables can be passed in.

*Used by shipped addons:* 519 call sites in 77 addons: [ChatLog](../addons/ChatLog.md) (53), [ProtectedAddons/Options](../addons/ProtectedAddons-Options.md) (42), [GuildRegistration](../addons/GuildRegistration.md) (22), [Nameplates](../addons/Nameplates.md) (22), [GroupFrame](../addons/GroupFrame.md) (20), [TargetFrame](../addons/TargetFrame.md) (17), [Costumes](../addons/Costumes.md) (13), [PreGame/CharacterSelection](../addons/PreGame-CharacterSelection.md) (13), [PreGame/Character](../addons/PreGame-Character.md) (12), [ZoneMap](../addons/ZoneMap.md) (12), [ClassResources](../addons/ClassResources.md) (11), [MarketplaceAuction](../addons/MarketplaceAuction.md) (11) …and 65 more.

<a id="fn-is"></a>
### is

`ApolloColor.is(oVariable) → Boolean`

Validates that the variable passed in is an ApolloColor.

| Parameter | Type | Description |
|---|---|---|
| `oVariable` | Variable | The variable that we are checking. |

**Returns** *Boolean* — Whether the variable is an ApolloColor or not.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-setcolor"></a>
### SetColor

`ApolloColor.SetColor(strColorName, crUpdatedValues) → Boolean`

Sets a named ApolloColor to the value of a CColor.

| Parameter | Type | Description |
|---|---|---|
| `strColorName` | String | The name of the ApolloColor that is being updated. |
| `crUpdatedValues` | CColor | The CColor that the ApolloColor is being updated to. |

**Returns** *Boolean* — Whether the ApolloColor was successfully updated or not.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getcolorstring"></a>
### GetColorString

`ApolloColor.GetColorString()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

## Method reference

<a id="m-issamecoloras"></a>
### IsSameColorAs

`ApolloColor:IsSameColorAs(crChecking) → Boolean`

Checks if two ApolloColors share the same color.

| Parameter | Type | Description |
|---|---|---|
| `crChecking` | ApolloColor | The ApolloColor that we are checking against. |

**Returns** *Boolean* — Whether the ApolloColors share the same color.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-totable"></a>
### ToTable

`ApolloColor:ToTable() → Table`

Returns a table with the ApolloColor's RGBA values.

**Returns** *Table* — The color's RGBA values.
  - `r` *Float* — The color's red value.
  - `g` *Float* — The color's green value.
  - `b` *Float* — The color's blue value.
  - `a` *Float* — The color's alpha value.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-islinked"></a>
### IsLinked

`ApolloColor:IsLinked() → Boolean`

Determines whether the ApolloColor is using a virtual color or not.

**Returns** *Boolean* — Whether the ApolloColor is set to a virtual color or a hardcoded value.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-eq"></a>
### __eq

`ApolloColor:__eq(crChecking) → Boolean`

*Docs flags:* Deprecated, NotStandard

Checks if two ApolloColors are the same.

| Parameter | Type | Description |
|---|---|---|
| `crChecking` | ApolloColor | The ApolloColor that the function will check against. |

**Returns** *Boolean* — Whether the two ApolloColors are equal or not.

*Developer note (from the docs):* Is this necessary when we have the IsSameColorAs function?

*Used by shipped addons:* not called by any shipped addon.

<a id="m-gc"></a>
### __gc

`ApolloColor:__gc()`

*Docs flags:* Deprecated, NotStandard

ApolloColor's garbage collection function. This will delete the ApolloColor from memory.

*Developer note (from the docs):* Do we ever want to explicitly call a garbage collection function in Lua?

*Used by shipped addons:* not called by any shipped addon.

<a id="m-index"></a>
### __index

`ApolloColor:__index(strIndex) → Float`

*Docs flags:* Deprecated, NotStandard

Returns the ApolloColor's value at the specified index.

| Parameter | Type | Description |
|---|---|---|
| `strIndex` | String | The index of the value that should be returned. This will either be "r" for the color's red value, "b" for the color's blue value, "g" for the color's green value, or "a" for the color's alpha value. |

**Returns** *Float* — The color value at the specified index.

*Developer note (from the docs):* Is this necessary when we can convert it to a table?

*Used by shipped addons:* not called by any shipped addon.

## Undocumented functions

These names are missing from the bundled docs but appear in the client binary's Lua registration table for ApolloColor or are called by shipped addons. They are listed in the function reference with the *Undocumented* flag; signatures are unknown, so check shipped addon usage.

[`GetColorString`](#fn-getcolorstring)
