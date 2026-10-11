# ActionSetLib

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* library

This library contains functions for validating and saving the player's Limited Action Set.

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 6 | 0 | 0 | 2 | 8 | 3 |

## Functions

[IsSlotUnlocked](#fn-isslotunlocked) · [IsSpellCompatibleWithSlot](#fn-isspellcompatiblewithslot) · [IsSpellCompatibleWithActionSet](#fn-isspellcompatiblewithactionset) · [RequestActionSetChanges](#fn-requestactionsetchanges) · [DoesActionSetMeetRequirements](#fn-doesactionsetmeetrequirements) · [GetCurrentActionSet](#fn-getcurrentactionset)

## Function reference

<a id="fn-isslotunlocked"></a>
### IsSlotUnlocked

`ActionSetLib.IsSlotUnlocked(nSlotIdx) → ActionSetLib.CodeEnumLimitedActionSetResult`

Determines if the specified slot is unlocked for the player.

| Parameter | Type | Description |
|---|---|---|
| `nSlotIdx` | Integer | The slot number that the function should check. |

**Returns** *ActionSetLib.CodeEnumLimitedActionSetResult* — This value will be Ok if the slot is unlocked or SlotUnlockPrereqFalse if it is locked.

*Used by shipped addons:* 3 call sites in 2 addons: [ActionBarFrame](../addons/ActionBarFrame.md) (2), [Abilities](../addons/Abilities.md) (1).

<a id="fn-isspellcompatiblewithslot"></a>
### IsSpellCompatibleWithSlot

`ActionSetLib.IsSpellCompatibleWithSlot(idSpell, nSlotIdx) → ActionSetLib.CodeEnumLimitedActionSetResult`

*Docs flags:* Deprecated

Checks to make sure that a spell is compatible with the specified slot in the action bar.

| Parameter | Type | Description |
|---|---|---|
| `idSpell` | Integer | The id number for the spell that the function is validating against the action bar slot. |
| `nSlotIdx` | Integer | The action bar slot that the function is checking the spell against. |

**Returns** *ActionSetLib.CodeEnumLimitedActionSetResult* — The result of the validation. If the spell can be added to the slot, this value is Ok. Otherwise, it contains the error that explains why the spell could not be added to the slot.

*Remarks:* This function does not account for other spells in the current action set. Because of this, it may return a result of Ok when passing in the id of a spell that the player already has on their action bar even though having multiple copies of the same spell on the action bar is not valid.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-isspellcompatiblewithactionset"></a>
### IsSpellCompatibleWithActionSet

`ActionSetLib.IsSpellCompatibleWithActionSet(idSpell, arActionSet) → ActionSetLib.CodeEnumLimitedActionSetResult`

*Docs flags:* Deprecated

Checks to make sure that a spell is compatible with an action set.

| Parameter | Type | Description |
|---|---|---|
| `idSpell` | Integer | The id number of the spell that the UI wants to place in the action set. |
| `arActionSet` | Integer[] | An array of spell ids in the current action set. The array's index lines up with the slot with the same number. |

**Returns** *ActionSetLib.CodeEnumLimitedActionSetResult* — The result of the check. If the spell is valid in the action set, the return value will be Ok. Otherwise, this value will contain the error that would prevent the spell from being added to the action set.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-requestactionsetchanges"></a>
### RequestActionSetChanges

`ActionSetLib.RequestActionSetChanges(arActionSet) → Table`

Attempts to make changes to the current action set.

| Parameter | Type | Description |
|---|---|---|
| `arActionSet` | Integer[] | An array of spell ids that represent the proposed action set. The array's index lines up with the slot number in the action bar. |

**Returns** *Table* — A table that contains the result and other data that is relevant to the result.
  - `eResult` *ActionSetLib.CodeEnumLimitedActionSetResult* — The result of the UI's attempt to change the action set. If the change was successful, this value will be Ok. Otherwise, it will list the error that prevented it from being set.
  - `tTags` *strTag[]* — An array that contains the name of every spell category that was required but was not found in the action set. This table is only relevant if eResult is MissingTag.

*Remarks:* If the result is Ok, then the server will fire the AbilityBookChange and CharacterEldanAugmentationUpdated events.

*Used by shipped addons:* 2 call sites in 2 addons: [Abilities](../addons/Abilities.md) (1), [PathFrame](../addons/PathFrame.md) (1).

<a id="fn-doesactionsetmeetrequirements"></a>
### DoesActionSetMeetRequirements

`ActionSetLib.DoesActionSetMeetRequirements() → ActionSetLib.CodeEnumLimitedActionSetResult`

*Docs flags:* Deprecated, NotStandard

**Returns** *ActionSetLib.CodeEnumLimitedActionSetResult* — Either the reason that the Action Set is invalid, or OK if it is valid.

*Developer note (from the docs):* Not quite sure what this is... We're checking categories to make sure that the Action Set Lib doesn't require certain types of abilities.

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getcurrentactionset"></a>
### GetCurrentActionSet

`ActionSetLib.GetCurrentActionSet() → Integer[]`

Gets a list of the spell ids used in the player's current action set.

**Returns** *Integer[]* — A list of spell ids for the player's current action set. If a slot has no spell assigned to it, the id is 0.

*Used by shipped addons:* 3 call sites in 2 addons: [PathFrame](../addons/PathFrame.md) (2), [Abilities](../addons/Abilities.md) (1).

## Enumerations

- **ActionSetLib.CodeEnumLimitedActionSetResult** — The possible results that the UI can receive when trying to save an Action Set or AMP loadout.: `Ok`, `SlotUnlockPrereqFalse`, `UnknownSpellId`, `UnknownClassId`, `UnknownSpellActionSetCategoryGroupPlacement`, `UnknownSlotActionSetCategoryGroupAllowed`, `InvalidSpellActionSetCategoryGroupPlacement`, `InvalidSlotActionSetCategoryGroupAllowed`, `SlotSpellAnyMatchFail`, `SlotSpellAllMatchFail`, `SlotSpellNoneMatchFail`, `UnknownSpellActionSetGroupMatchType`, `DuplicateSpell`, `SpellActionSetPrereqFalse`, `SpellDependencyAnyMatchFail`, `SpellDependencyAllMatchFail`, `SpellDependencyNoneMatchFail`, `BadSpellInActionSet`, `ActionSetRequirementAnyMatchFail`, `ActionSetRequirementAllMatchFail`, `ActionSetRequirementNoneMatchFail`, `InvalidActionSetSize`, `InvalidUnit`, `InvalidSlot`, `InvalidActionSetTable`, `SpellDependencyMaxMatchFail`, `RestrictedInPVP`, `PlayerIsDead`, `MissingTag`, `InCombat`, `EldanAugmentation_NotEnoughPower`, `EldanAugmentation_LockedInlaid`, `EldanAugmentation_LockedCategoryTier`, `EldanAugmentation_InvalidSeries`, `EldanAugmentation_InvalidId`, `EldanAugmentation_InvalidCategoryId`, `EldanAugmentation_InvalidCategoryTier`, `UpdateSpellInProgress`, `InVoid`, `InvalidSpecIndex`, `InvalidSpellTier`, `InsufficientAbilityPoints`, `EldanAugmentation_VersionMismatch`, `EldanAugmentation_SpecNotFound`, `LASChangeSpellFailed`, `SpecUnlockPrereqFalse`
- **ActionSetLib.CodeEnumShortcutSet** — These values represent what each Action Bar Shortcut is used for.: `VehicleBar`, `PrimaryPetBar`, `PetMiniBar0`, `PetMiniBar1`, `PetMiniBar2`, `PetMiniBar3`, `PetMiniBar4`, `FloatingSpellBar`, `FloatingDynamicSpellBar`, `Count`
