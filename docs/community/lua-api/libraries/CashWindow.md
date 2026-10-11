# CashWindow

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* window control; inherits Window

*Flags:* Incomplete

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 0 | 10 | 1 | 0 | 90 | 20 |

## Methods

[GetAmount](#m-getamount) · [GetCurrency](#m-getcurrency) · [SetAmount](#m-setamount) · [SetMoneySystem](#m-setmoneysystem) · [GetAMLDocForAmount](#m-getamldocforamount) · [GetAMLDocForPrice](#m-getamldocforprice) · [SetAmountLimit](#m-setamountlimit) · [GetAmountLimit](#m-getamountlimit) · [SetExchangeItem](#m-setexchangeitem) · [GetDisplayWidth](#m-getdisplaywidth)

*Method usage counts attribute `obj:Method(...)` calls in addons to this type only when the method name is unique to it (or defined on the base `Window`), so counts for common names are omitted.*

## Events fired by this window control

| Event | Description | Trigger confidence | Server message / trigger |
|---|---|---|---|
| [CashWindowAmountChanged](../events/C.md#ev-cashwindowamountchanged) |  | unknown |  |

## Method reference

<a id="m-getamount"></a>
### GetAmount

`CashWindow:GetAmount()`

*Docs flags:* Incomplete

Does a lua_pushinteger of the caller's amount.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getcurrency"></a>
### GetCurrency

`CashWindow:GetCurrency()`

*Docs flags:* Incomplete

Returns a new LuaGameTypes_Money of the caller's value.

*Used by shipped addons:* 7 call sites in 3 addons: [MarketplaceCREDD](../addons/MarketplaceCREDD.md) (3), [CommDisplay](../addons/CommDisplay.md) (2), [Housing](../addons/Housing.md) (2).

<a id="m-setamount"></a>
### SetAmount

`CashWindow:SetAmount(nAmount, bInstant)`

*Docs flags:* Incomplete

| Parameter | Type | Description |
|---|---|---|
| `nAmount` | Integer |  |
| `bInstant` | Boolean |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setmoneysystem"></a>
### SetMoneySystem

`CashWindow:SetMoneySystem(nWhich)`

*Docs flags:* Incomplete

| Parameter | Type | Description |
|---|---|---|
| `nWhich` | ECurrencyType |  |

*Used by shipped addons:* 57 call sites in 13 addons: [Housing](../addons/Housing.md) (34), [Vendor](../addons/Vendor.md) (6), [Achievements](../addons/Achievements.md) (2), [CommDisplay](../addons/CommDisplay.md) (2), [Dialog](../addons/Dialog.md) (2), [GuildRegistration](../addons/GuildRegistration.md) (2), [Tradeskills](../addons/Tradeskills.md) (2), [XPBar](../addons/XPBar.md) (2), [Mail](../addons/Mail.md) (1), [MatchMaker](../addons/MatchMaker.md) (1), [PrimalMatrix](../addons/PrimalMatrix.md) (1), [WarpartyBank](../addons/WarpartyBank.md) (1) …and 1 more.

<a id="m-getamldocforamount"></a>
### GetAMLDocForAmount

`CashWindow:GetAMLDocForAmount(nAmount, bUseZeroes, clr, strFont)`

*Docs flags:* Incomplete

Does a lua_pushwstring of the result of the caller's GenerateAMLDoc specified by nAmount, bUseZeroes, clr, and strFont.

| Parameter | Type | Description |
|---|---|---|
| `nAmount` | Integer |  |
| `bUseZeroes` | Boolean |  |
| `clr` | CColor |  |
| `strFont` | String |  |

*Used by shipped addons:* 10 call sites in 3 addons: [Housing](../addons/Housing.md) (6), [MarketplaceCREDD](../addons/MarketplaceCREDD.md) (2), [MarketplaceCommodity](../addons/MarketplaceCommodity.md) (2).

<a id="m-getamldocforprice"></a>
### GetAMLDocForPrice

`CashWindow:GetAMLDocForPrice(nAmount1, nCurrencyType1, nAmount2, nCurrencyType2, bDisabled, strFont?)`

*Docs flags:* Incomplete

Does a lua_pushwstring of the result of the caller's GenerateAMLDoc specified by the parameters. The price is calculated with the first four integers.

| Parameter | Type | Description |
|---|---|---|
| `nAmount1` | Integer |  |
| `nCurrencyType1` | Integer |  |
| `nAmount2` | Integer |  |
| `nCurrencyType2` | Integer |  |
| `bDisabled` | Boolean |  |
| `strFont` | String |  (default: `"Default"`) |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setamountlimit"></a>
### SetAmountLimit

`CashWindow:SetAmountLimit()`

*Docs flags:* Incomplete

*Used by shipped addons:* 10 call sites in 5 addons: [GuildBank](../addons/GuildBank.md) (3), [MarketplaceAuction](../addons/MarketplaceAuction.md) (2), [MarketplaceCREDD](../addons/MarketplaceCREDD.md) (2), [Trading](../addons/Trading.md) (2), [Mail](../addons/Mail.md) (1).

<a id="m-getamountlimit"></a>
### GetAmountLimit

`CashWindow:GetAmountLimit()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setexchangeitem"></a>
### SetExchangeItem

`CashWindow:SetExchangeItem()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getdisplaywidth"></a>
### GetDisplayWidth

`CashWindow:GetDisplayWidth()`

*Docs flags:* Incomplete

*Used by shipped addons:* 6 call sites in 5 addons: [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (2), [Housing](../addons/Housing.md) (1), [PreGame/Microstore](../addons/PreGame-Microstore.md) (1), [PrimalMatrix](../addons/PrimalMatrix.md) (1), [XPBar](../addons/XPBar.md) (1).

## Event reference

Full entries (registering addons, server trace) are in [events.md](../events.md).

<a id="ev-cashwindowamountchanged"></a>
### CashWindowAmountChanged


[Full entry →](../events/C.md#ev-cashwindowamountchanged)
