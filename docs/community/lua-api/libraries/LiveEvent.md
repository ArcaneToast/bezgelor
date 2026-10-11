# LiveEvent

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* object

*Flags:* Incomplete

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 5 | 15 | 0 | 3 | 4 | 1 |

## Functions

[is](#fn-is) · [GetActivePublicEvent](#fn-getactivepublicevent) · [GetButtonIcon](#fn-getbuttonicon) · [GetDisplayItems](#fn-getdisplayitems) · [GetStartLocation](#fn-getstartlocation)

## Methods

[GetId](#m-getid) · [GetEventType](#m-geteventtype) · [GetMaxValue](#m-getmaxvalue) · [ShouldSucceedOnExpire](#m-shouldsucceedonexpire) · [GetEventCategory](#m-geteventcategory) · [GetParent](#m-getparent) · [GetSummary](#m-getsummary) · [__eq](#m-eq) · [__gc](#m-gc) · [GetName](#m-getname) · [GetIcon](#m-geticon) · [GetTitleSprite](#m-gettitlesprite) · [GetBackgroundSprite](#m-getbackgroundsprite) · [GetEarnedCurrencyType](#m-getearnedcurrencytype) · [GetEarnedCurrencyTooltip](#m-getearnedcurrencytooltip)

*Method usage counts attribute `obj:Method(...)` calls in addons to this type only when the method name is unique to it (or defined on the base `Window`), so counts for common names are omitted.*

## Function reference

<a id="fn-is"></a>
### is

`LiveEvent.is()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getactivepublicevent"></a>
### GetActivePublicEvent

`LiveEvent.GetActivePublicEvent()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getbuttonicon"></a>
### GetButtonIcon

`LiveEvent.GetButtonIcon()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getdisplayitems"></a>
### GetDisplayItems

`LiveEvent.GetDisplayItems()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getstartlocation"></a>
### GetStartLocation

`LiveEvent.GetStartLocation()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

## Method reference

<a id="m-getid"></a>
### GetId

`LiveEvent:GetId()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-geteventtype"></a>
### GetEventType

`LiveEvent:GetEventType()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getmaxvalue"></a>
### GetMaxValue

`LiveEvent:GetMaxValue()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-shouldsucceedonexpire"></a>
### ShouldSucceedOnExpire

`LiveEvent:ShouldSucceedOnExpire()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-geteventcategory"></a>
### GetEventCategory

`LiveEvent:GetEventCategory()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getparent"></a>
### GetParent

`LiveEvent:GetParent()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getsummary"></a>
### GetSummary

`LiveEvent:GetSummary()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-eq"></a>
### __eq

`LiveEvent:__eq()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-gc"></a>
### __gc

`LiveEvent:__gc()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getname"></a>
### GetName

`LiveEvent:GetName()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-geticon"></a>
### GetIcon

`LiveEvent:GetIcon()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-gettitlesprite"></a>
### GetTitleSprite

`LiveEvent:GetTitleSprite()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getbackgroundsprite"></a>
### GetBackgroundSprite

`LiveEvent:GetBackgroundSprite()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [WelcomeWindow](../addons/WelcomeWindow.md) (1).

<a id="m-getearnedcurrencytype"></a>
### GetEarnedCurrencyType

`LiveEvent:GetEarnedCurrencyType()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [WelcomeWindow](../addons/WelcomeWindow.md) (2).

<a id="m-getearnedcurrencytooltip"></a>
### GetEarnedCurrencyTooltip

`LiveEvent:GetEarnedCurrencyTooltip()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [WelcomeWindow](../addons/WelcomeWindow.md) (1).

## Undocumented functions

These names are missing from the bundled docs but appear in the client binary's Lua registration table for LiveEvent or are called by shipped addons. They are listed in the function reference with the *Undocumented* flag; signatures are unknown, so check shipped addon usage.

[`GetActivePublicEvent`](#fn-getactivepublicevent), [`GetButtonIcon`](#fn-getbuttonicon), [`GetDisplayItems`](#fn-getdisplayitems), [`GetStartLocation`](#fn-getstartlocation)

## Enumerations

- **LiveEvent.LiveEventCategory**: `RealmFlag`, `Generic`, `WorldStory`, `Holiday`, `OneTime`, `Bonus`
- **LiveEvent.LiveEventFlags**: `ShowCompletedObjectives`, `Hidden`, `CompleteOnMaxCountReached`, `SuccessOnExpire`, `CompleteOnExpire`, `BonusEvent`, `AllowCrossRealm`
- **LiveEvent.LiveEventType**: `Count`, `Bitfield`
