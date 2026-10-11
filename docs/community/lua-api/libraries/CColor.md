# CColor

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* object; instance prefix `cc`

CColors are an older way of using colors in addons. All colors are in ARGB format, with all values being between 0.0 and 1.0. While this functionality is not yet depricated, it may be in the future. We highly recommend that developers use ApolloColors instead.

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 3 | 11 | 0 | 0 | 185 | 26 |

## Functions

[new](#fn-new) · [is](#fn-is) · [Complement](#fn-complement)

## Methods

[Saturate](#m-saturate) · [Complement](#m-complement) · [__unm](#m-unm) · [__eq](#m-eq) · [__tostring](#m-tostring) · [__add](#m-add) · [__div](#m-div) · [__mul](#m-mul) · [__sub](#m-sub) · [__index](#m-index) · [__newindex](#m-newindex)

*Method usage counts attribute `obj:Method(...)` calls in addons to this type only when the method name is unique to it (or defined on the base `Window`), so counts for common names are omitted.*

## Function reference

<a id="fn-new"></a>
### new

`CColor.new(r, g, b, a) → CColor`

Creates a new CColor using the specified values.

| Parameter | Type | Description |
|---|---|---|
| `r` | Float | The red value of the color. |
| `g` | Float | The green value of the color. |
| `b` | Float | The blue value of the color. |
| `a` | Float | The alpha value of the color. This value defaults to 1.0 if no alpha value is passed in. |

**Returns** *CColor* — A CColor with the rgba values that were passed in.

*Used by shipped addons:* 185 call sites in 26 addons: [ZoneMap](../addons/ZoneMap.md) (50), [MiniMap](../addons/MiniMap.md) (24), [Housing](../addons/Housing.md) (18), [TaxiMap](../addons/TaxiMap.md) (11), [ChatLog](../addons/ChatLog.md) (9), [PreGame/CharacterSelection](../addons/PreGame-CharacterSelection.md) (8), [PreGame/RealmSelect](../addons/PreGame-RealmSelect.md) (8), [Mail](../addons/Mail.md) (5), [PathSettlerContent](../addons/PathSettlerContent.md) (5), [BuildMap](../addons/BuildMap.md) (4), [Datachron](../addons/Datachron.md) (4), [GuildContentPerks](../addons/GuildContentPerks.md) (4) …and 14 more.

<a id="fn-is"></a>
### is

`CColor.is(oVariable) → Boolean`

Detects whether a variable is a CColor or not.

| Parameter | Type | Description |
|---|---|---|
| `oVariable` | Variable | The variable that the function will check. |

**Returns** *Boolean* — Whether the variable is a CColor or not.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-complement"></a>
### Complement

`CColor.Complement(ccBaseColor) → CColor`

Returns a CColor that complements the color that is passed in.

| Parameter | Type | Description |
|---|---|---|
| `ccBaseColor` | CColor | The color that the complement is made from. |

**Returns** *CColor* — A color that complements the one that was passed in.

*Remarks:* The values of the CColor that is returned are all 1.0 - value.

*Used by shipped addons:* not called by any shipped addon.

## Method reference

<a id="m-saturate"></a>
### Saturate

`CColor:Saturate() → CColor`

Locks the values in the color to values between 0.0 and 1.0.

**Returns** *CColor* — A new color that has been bound to values between 0.0 and 1.0.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-complement"></a>
### Complement

`CColor:Complement() → CColor`

Creates a new CColor that is complementary to the one that calls this function.

**Returns** *CColor* — A color that complements the one that called the function.

*Remarks:* The values of the CColor that is returned are all 1.0 - value.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-unm"></a>
### __unm

`CColor:__unm() → CColor`

*Docs flags:* Deprecated

Multiplies each of the CColor's color values by -1.

**Returns** *CColor* — The new CColor created by the function.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-eq"></a>
### __eq

`CColor:__eq(ccCompare) → Boolean`

*Docs flags:* Deprecated

Checks if a CColor matches this CColor.

| Parameter | Type | Description |
|---|---|---|
| `ccCompare` | CColor | The CColor that is being compared to the one that called the function. |

**Returns** *Boolean* — Whether the two CColors matched or not.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-tostring"></a>
### __tostring

`CColor:__tostring() → String`

*Docs flags:* Deprecated

Converts a CColor to a string with the CColor's values

**Returns** *String* — A string with the CColor's values. The string's format is "CColor(alpha,red,green,blue)

*Used by shipped addons:* not called by any shipped addon.

<a id="m-add"></a>
### __add

`CColor:__add(ccModifier) → CColor`

*Docs flags:* Deprecated

Adds another CColor's values to the CColor that called this function.

| Parameter | Type | Description |
|---|---|---|
| `ccModifier` | CColor | The CColor that the current CColor will be modified by. |

**Returns** *CColor* — The sum of the two CColors.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-div"></a>
### __div

`CColor:__div(fScale) → CColor`

*Docs flags:* Deprecated

Scales each value in the CColor by the given amount.

| Parameter | Type | Description |
|---|---|---|
| `fScale` | Float | The amount that each value in the CColor will be scaled by. |

**Returns** *CColor* — The modified CColor.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-mul"></a>
### __mul

`CColor:__mul(fScale, ccMultiplier) → CColor`

*Docs flags:* Deprecated

Scales the values in the CColor by the value passed in.

| Parameter | Type | Description |
|---|---|---|
| `fScale` | Float | The amount that each value in the CColor will be scaled by. Only a float or CColor needs to be passed in. |
| `ccMultiplier` | CColor | The CColor that the source color is multiplied by. Each value is multiplied by the corresponding value, so red x red, blue x blue, etc. Only a float or CColor should be passed in to the function, not both. |

**Returns** *CColor* — The result of multiplying the original CColor with the value that was passed in.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-sub"></a>
### __sub

`CColor:__sub(ccSubtractor) → CColor`

*Docs flags:* Deprecated

Subtracts a CColor's values from the CColor that called the function.

| Parameter | Type | Description |
|---|---|---|
| `ccSubtractor` | CColor | The color values of the CColor that called the function are subtracted by this CColor's color values. |

**Returns** *CColor* — The CColor made up of the difference of the two CColors.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-index"></a>
### __index

`CColor:__index(strIndex)`

*Docs flags:* Deprecated

Gets the CColor's value for one of its primary colors or alpha.

| Parameter | Type | Description |
|---|---|---|
| `strIndex` | String | The index of the value that the function will return. This can be: "r" = red value "b" = blue value "g" = green value "a" = alpha value |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-newindex"></a>
### __newindex

`CColor:__newindex(strIndex, fValue) → String`

*Docs flags:* Deprecated

Sets one of the CColor's color values.

| Parameter | Type | Description |
|---|---|---|
| `strIndex` | String | The color value that the function will update. "r" = red "g" = green "b" = blue "a" = alpha |
| `fValue` | Float | The color's new value. |

**Returns** *String* — An error string is sent if an invalid index is used. Otherwise, this function has no return value.

*Used by shipped addons:* not called by any shipped addon.
