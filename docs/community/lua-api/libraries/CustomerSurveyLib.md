# CustomerSurveyLib

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* library

A library that allows the player to interact with queued customer surveys.

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 2 | 0 | 0 | 1 | 4 | 2 |

## Functions

[GetPending](#fn-getpending) · [GetPendingCount](#fn-getpendingcount)

## Function reference

<a id="fn-getpending"></a>
### GetPending

`CustomerSurveyLib.GetPending(nIndex) → CustomerSurveyTypeLib`

Gets a pending customer survey that the player has not filled out.

| Parameter | Type | Description |
|---|---|---|
| `nIndex` | Integer | The index of the survey that will be returned. If no value is provided, the function will get the first pending survey. |

**Returns** *CustomerSurveyTypeLib* — The pending survey.

*Used by shipped addons:* 3 call sites in 2 addons: [CustomerSurvey](../addons/CustomerSurvey.md) (2), [WelcomeWindow](../addons/WelcomeWindow.md) (1).

<a id="fn-getpendingcount"></a>
### GetPendingCount

`CustomerSurveyLib.GetPendingCount() → Integer`

*Docs flags:* Incomplete

Gets the number of surveys that are waiting to be filled out by the player.

**Returns** *Integer* — The number of surveys that are waiting to be filled out by the player.

*Used by shipped addons:* 1 call site in 1 addon: [CustomerSurvey](../addons/CustomerSurvey.md) (1).

## Enumerations

- **CustomerSurveyLib.CodeEnumSurveyType** — The different types of surveys that the player can receive.: `General`, `Quest`, `PathMission`, `Challenge`
