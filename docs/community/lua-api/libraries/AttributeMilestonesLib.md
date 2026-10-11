# AttributeMilestonesLib

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* library

This library contains functions for viewing a character's Attribute Milestones. These milestones are reached when the player's attribute reaches a specific threshold.

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 1 | 0 | 0 | 1 | 0 | 0 |

## Functions

[GetAttributeMilestoneInfo](#fn-getattributemilestoneinfo)

## Function reference

<a id="fn-getattributemilestoneinfo"></a>
### GetAttributeMilestoneInfo

`AttributeMilestonesLib.GetAttributeMilestoneInfo(eClass) → Table`

Gets information on all of the Attribute Milestones for the given class.

| Parameter | Type | Description |
|---|---|---|
| `eClass` | GameLib.CodeEnumClass | The function will return the Attribute Milestones for this class. |

**Returns** *Table* — The Attribute Milestones and stat gains for the class.
  - `eResult` *AttributeMilestonesLib.CodeEnumAttributeMilestoneResult* — This value will contain any errors found when trying to get a class' Milestone info. If this value is not "Ok", then no other values will be found in the table.
  - `tMilestones` *Table* — A table that contains all of the milestones for the class.

*Remarks:* Major milestones are an outdated concept. Any milestones where bIsMini is false should be ignored for the time being.

*Developer note (from the docs):* Do we still care about mini vs major milestones?

*Used by shipped addons:* not called by any shipped addon.

## Enumerations

- **AttributeMilestonesLib.CodeEnumAttributeMilestoneResult** — The possible results when attempting to get an Attribute Milestone's info.: `Ok`, `InvalidUnit`, `UnknownClassId`
