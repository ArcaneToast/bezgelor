# AlienFxLib

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* object

*Flags:* Incomplete

Integration with Alienware's Alien FX library allowing lua to control hardware lights.

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 12 | 0 | 0 | 1 | 16 | 4 |

## Functions

[CanUse](#fn-canuse) · [IsReady](#fn-isready) · [Reset](#fn-reset) · [GetDeviceCount](#fn-getdevicecount) · [GetDeviceDescription](#fn-getdevicedescription) · [GetLightCount](#fn-getlightcount) · [GetLightDescription](#fn-getlightdescription) · [GetLightLocation](#fn-getlightlocation) · [GetLightColor](#fn-getlightcolor) · [SetLightColor](#fn-setlightcolor) · [SetLocationColor](#fn-setlocationcolor) · [HasDevice](#fn-hasdevice)

## Function reference

<a id="fn-canuse"></a>
### CanUse

`AlienFxLib.CanUse() → Boolean`

*Docs flags:* Incomplete

Can the AlienFx library be used.

**Returns** *Boolean*

*Used by shipped addons:* 4 call sites in 3 addons: [PreGame/CharacterSelection](../addons/PreGame-CharacterSelection.md) (2), [Integrations](../addons/Integrations.md) (1), [PreGame/Character](../addons/PreGame-Character.md) (1).

<a id="fn-isready"></a>
### IsReady

`AlienFxLib.IsReady() → Boolean`

*Docs flags:* Incomplete

Is the Alien Fx library ready to be used.

**Returns** *Boolean*

*Used by shipped addons:* 4 call sites in 3 addons: [PreGame/CharacterSelection](../addons/PreGame-CharacterSelection.md) (2), [Integrations](../addons/Integrations.md) (1), [PreGame/Character](../addons/PreGame-Character.md) (1).

<a id="fn-reset"></a>
### Reset

`AlienFxLib.Reset()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getdevicecount"></a>
### GetDeviceCount

`AlienFxLib.GetDeviceCount() → Integer`

*Docs flags:* Incomplete

How many devices are connected.

**Returns** *Integer*

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getdevicedescription"></a>
### GetDeviceDescription

`AlienFxLib.GetDeviceDescription(nDeviceIndex) → Table`

*Docs flags:* Incomplete

The description and type of the device.

| Parameter | Type | Description |
|---|---|---|
| `nDeviceIndex` | Integer |  |

**Returns** *Table*
  - `strDescription` *String* 
  - `eType` *AlienFxLib.EnumDeviceTypes* 

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getlightcount"></a>
### GetLightCount

`AlienFxLib.GetLightCount(nDeviceIndex) → Integer`

*Docs flags:* Incomplete

How many lights does a device have.

| Parameter | Type | Description |
|---|---|---|
| `nDeviceIndex` | Integer |  |

**Returns** *Integer*

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getlightdescription"></a>
### GetLightDescription

`AlienFxLib.GetLightDescription(nDeviceIndex, nLightIndex) → String`

*Docs flags:* Incomplete

Get the description of a light.

| Parameter | Type | Description |
|---|---|---|
| `nDeviceIndex` | Integer |  |
| `nLightIndex` | Integer |  |

**Returns** *String*

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getlightlocation"></a>
### GetLightLocation

`AlienFxLib.GetLightLocation(nDeviceIndex, nLightIndex) → Table`

*Docs flags:* Incomplete

Get a lights x,y,z physical position, in centimeters, of any given light relative to the lower, left, rear corner of the device's bounding box.

| Parameter | Type | Description |
|---|---|---|
| `nDeviceIndex` | Integer |  |
| `nLightIndex` | Integer |  |

**Returns** *Table*
  - `nX` *Integer* 
  - `nY` *Integer* 
  - `nZ` *Integer* 

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getlightcolor"></a>
### GetLightColor

`AlienFxLib.GetLightColor(nDeviceIndex, nLightIndex) → CColor`

*Docs flags:* Incomplete

What color is a certain light currently displaying.

| Parameter | Type | Description |
|---|---|---|
| `nDeviceIndex` | Integer |  |
| `nLightIndex` | Integer |  |

**Returns** *CColor*

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-setlightcolor"></a>
### SetLightColor

`AlienFxLib.SetLightColor(nDeviceIndex, nLightIndex, crLightColor)`

*Docs flags:* Incomplete

| Parameter | Type | Description |
|---|---|---|
| `nDeviceIndex` | Integer |  |
| `nLightIndex` | Integer |  |
| `crLightColor` | CColor |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-setlocationcolor"></a>
### SetLocationColor

`AlienFxLib.SetLocationColor(nLocationMask, crLightColor)`

*Docs flags:* Incomplete

Sets all lights for a location mask to a certain color.

| Parameter | Type | Description |
|---|---|---|
| `nLocationMask` | Integer | Is a 32-bit mask that denotes one or more light positions in terms of the device's bounding box. There are 27 bits for each smaller cube within this bounding box, divided evenly. |
| `crLightColor` | CColor |  |

*Used by shipped addons:* 7 call sites in 3 addons: [PreGame/CharacterSelection](../addons/PreGame-CharacterSelection.md) (4), [Integrations](../addons/Integrations.md) (2), [PreGame/Character](../addons/PreGame-Character.md) (1).

<a id="fn-hasdevice"></a>
### HasDevice

`AlienFxLib.HasDevice()`

*Docs flags:* Undocumented

*Used by shipped addons:* 1 call site in 1 addon: [ProtectedAddons/Options](../addons/ProtectedAddons-Options.md) (1).

## Undocumented functions

These names are missing from the bundled docs but appear in the client binary's Lua registration table for AlienFxLib or are called by shipped addons. They are listed in the function reference with the *Undocumented* flag; signatures are unknown, so check shipped addon usage.

[`HasDevice`](#fn-hasdevice)

## Enumerations

- **AlienFxLib.EnumDeviceTypes**: `Unknown`, `Notebook`, `Desktop`, `Server`, `Display`, `Mouse`, `Keyboard`, `Gamepad`, `Speaker`, `Other`
