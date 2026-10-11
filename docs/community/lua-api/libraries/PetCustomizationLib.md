# PetCustomizationLib

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* library

*Flags:* Incomplete

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 3 | 0 | 0 | 4 | 11 | 2 |

## Functions

[GetUnlockedPetFlairByType](#fn-getunlockedpetflairbytype) · [GetCustomization](#fn-getcustomization) · [CanCustomize](#fn-cancustomize)

## Function reference

<a id="fn-getunlockedpetflairbytype"></a>
### GetUnlockedPetFlairByType

`PetCustomizationLib.GetUnlockedPetFlairByType()`

*Docs flags:* Incomplete

*Used by shipped addons:* 3 call sites in 2 addons: [PathScientistContent](../addons/PathScientistContent.md) (2), [MountCustomization](../addons/MountCustomization.md) (1).

<a id="fn-getcustomization"></a>
### GetCustomization

`PetCustomizationLib.GetCustomization()`

*Docs flags:* Incomplete

*Used by shipped addons:* 4 call sites in 1 addon: [MountCustomization](../addons/MountCustomization.md) (4).

<a id="fn-cancustomize"></a>
### CanCustomize

`PetCustomizationLib.CanCustomize()`

*Docs flags:* Incomplete

*Used by shipped addons:* 4 call sites in 1 addon: [MountCustomization](../addons/MountCustomization.md) (4).

## Enumerations

- **PetCustomizationLib.MountSlot**: `Front`, `Back`, `Left`, `Right`
- **PetCustomizationLib.HoverboardSlot**: `Front`, `Back`, `Sides`
- **PetCustomizationLib.PetType**: `Scanbot`, `GroundMount`, `HoverBoard`
- **PetCustomizationLib.PetCustomizeResult**: `PetTypeNotSupported`, `InvalidName`, `InvalidSlot`, `UnknownFlairType`, `InvalidFlair`, `NotUnlocked`, `InvalidObject`

## Constants

`PetFlairType_HoverMountSide`, `PetFlairType_ScanBotRom`, `PetFlairType_ScanBotVanity`, `PetFlairType_GroundMountFront`, `PetFlairType_GroundMountBack`, `PetFlairType_GroundMountSide`, `PetFlairType_HoverMountFront`, `PetFlairType_HoverMountBack`, `HoverboardAttachmentPoint`
