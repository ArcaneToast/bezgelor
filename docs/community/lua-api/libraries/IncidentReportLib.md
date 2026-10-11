# IncidentReportLib

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* object

*Flags:* Incomplete

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 1 | 11 | 0 | 2 | 9 | 1 |

## Functions

[is](#fn-is)

## Methods

[GetDescription](#m-getdescription) · [GetReason](#m-getreason) · [GetSource](#m-getsource) · [GetName](#m-getname) · [SetName](#m-setname) · [GetAvailableReasons](#m-getavailablereasons) · [SetReason](#m-setreason) · [SetPermanentIgnore](#m-setpermanentignore) · [GetPermanentIgnore](#m-getpermanentignore) · [__gc](#m-gc) · [__eq](#m-eq)

*Method usage counts attribute `obj:Method(...)` calls in addons to this type only when the method name is unique to it (or defined on the base `Window`), so counts for common names are omitted.*

## Function reference

<a id="fn-is"></a>
### is

`IncidentReportLib.is()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

## Method reference

<a id="m-getdescription"></a>
### GetDescription

`IncidentReportLib:GetDescription()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getreason"></a>
### GetReason

`IncidentReportLib:GetReason()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getsource"></a>
### GetSource

`IncidentReportLib:GetSource()`

*Docs flags:* Incomplete

*Used by shipped addons:* 6 call sites in 1 addon: [ReportPlayer](../addons/ReportPlayer.md) (6).

<a id="m-getname"></a>
### GetName

`IncidentReportLib:GetName()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setname"></a>
### SetName

`IncidentReportLib:SetName()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getavailablereasons"></a>
### GetAvailableReasons

`IncidentReportLib:GetAvailableReasons()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setreason"></a>
### SetReason

`IncidentReportLib:SetReason()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [ReportPlayer](../addons/ReportPlayer.md) (1).

<a id="m-setpermanentignore"></a>
### SetPermanentIgnore

`IncidentReportLib:SetPermanentIgnore()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [ReportPlayer](../addons/ReportPlayer.md) (2).

<a id="m-getpermanentignore"></a>
### GetPermanentIgnore

`IncidentReportLib:GetPermanentIgnore()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-gc"></a>
### __gc

`IncidentReportLib:__gc()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-eq"></a>
### __eq

`IncidentReportLib:__eq()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

## Enumerations

- **IncidentReportLib.CodeEnumReportPlayerReason**: `Spam`, `Bot`, `Cheat`, `AFK`
- **IncidentReportLib.CodeEnumReportPlayerSource**: `Default`, `Mail`, `FriendRequest`, `PartyRequest`, `InWorld`, `Chat`, `GuildRequest`, `PvpMatch`, `TradeRequest`, `AccountFriendRequest`, `NeighborRequest`, `Overturn`
