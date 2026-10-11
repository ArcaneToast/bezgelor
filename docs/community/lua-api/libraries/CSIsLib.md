# CSIsLib

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* library

Allows the UI to interact with Client Side Interaction minigames, such as patern matching and timed clicking.

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 7 | 0 | 0 | 0 | 39 | 1 |

## Functions

[GetActiveCSI](#fn-getactivecsi) · [StartActiveCSI](#fn-startactivecsi) · [CancelActiveCSI](#fn-cancelactivecsi) · [IsCSIRunning](#fn-iscsirunning) · [CSIProcessInteraction](#fn-csiprocessinteraction) · [SelectCSIOption](#fn-selectcsioption) · [GetTimeRemainingForActiveCSI](#fn-gettimeremainingforactivecsi)

## Function reference

<a id="fn-getactivecsi"></a>
### GetActiveCSI

`CSIsLib.GetActiveCSI() → Table`

Gets a table containing information on the active CSI. Returns nil if there is no active CSI.

**Returns** *Table* — A table containing information on the current Client Side Interaction.
  - `eType` *CSIsLib.ClientSideInteractionType* — The type of CSI that is active.
  - `strContext` *String* — A string containing the text that should be displayed for the current CSI.
  - `nThreshold` *Integer* — The number of misses allowed for this CSI before the user fails. This variable only exists for Metronome CSIs.

*Used by shipped addons:* 15 call sites in 1 addon: [CSI](../addons/CSI.md) (15).

<a id="fn-startactivecsi"></a>
### StartActiveCSI

`CSIsLib.StartActiveCSI()`

Starts the currently active CSI.

*Used by shipped addons:* 4 call sites in 1 addon: [CSI](../addons/CSI.md) (4).

<a id="fn-cancelactivecsi"></a>
### CancelActiveCSI

`CSIsLib.CancelActiveCSI()`

Stops the current Client Side Interaction

*Used by shipped addons:* 1 call site in 1 addon: [CSI](../addons/CSI.md) (1).

<a id="fn-iscsirunning"></a>
### IsCSIRunning

`CSIsLib.IsCSIRunning() → Boolean`

Determines if the active CSI has been started.

**Returns** *Boolean* — Whether the active CSI is running or not.

*Used by shipped addons:* 12 call sites in 1 addon: [CSI](../addons/CSI.md) (12).

<a id="fn-csiprocessinteraction"></a>
### CSIProcessInteraction

`CSIsLib.CSIProcessInteraction(mouseDown)`

Processes the user's input for the Client Side Interaction. Different types of Client Side Interactions behave differently

| Parameter | Type | Description |
|---|---|---|
| `mouseDown` | Boolean | Determines how to update the Client Side Interaction. For Yes/No Interactions: true indicates that the user clicked yes, false indicates no For PressAndHold: true indicates that the button was pressed down, false indicates that the button is up For RapidTapping: true indicates that the button was p… |

*Used by shipped addons:* 4 call sites in 1 addon: [CSI](../addons/CSI.md) (4).

<a id="fn-selectcsioption"></a>
### SelectCSIOption

`CSIsLib.SelectCSIOption(option)`

*Docs flags:* Incomplete

Enters the user's input for the current Client Side Interaction. This includes final keypad entries for the Keypad interactions and the Id of the buttons pressed in Memory interactions

| Parameter | Type | Description |
|---|---|---|
| `option` | Integer | The number that was input for the Client Side Interaction. This includes the number for keypad entries and the Id number for Memory selections |

*Used by shipped addons:* 2 call sites in 1 addon: [CSI](../addons/CSI.md) (2).

<a id="fn-gettimeremainingforactivecsi"></a>
### GetTimeRemainingForActiveCSI

`CSIsLib.GetTimeRemainingForActiveCSI() → Float`

Gets the time remaining before the user fails the current CSI.

**Returns** *Float* — The time remaining before the user fails, in seconds

*Used by shipped addons:* 1 call site in 1 addon: [CSI](../addons/CSI.md) (1).

## Constants

`ClientSideInteractionType_Memory`, `ClientSideInteractionType_PressAndHold`, `ClientSideInteractionType_RapidTapping`, `ClientSideInteractionType_RapidTappingInverse`, `ClientSideInteractionType_PrecisionTapping`, `ClientSideInteractionType_Metronome`, `ClientSideInteractionType_YesNo`, `ClientSideInteractionType_Keypad`
