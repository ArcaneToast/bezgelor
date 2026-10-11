# Money

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* object; instance prefix `mon`

*Flags:* Incomplete

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 6 | 19 | 0 | 2 | 203 | 31 |

## Functions

[is](#fn-is) · [new](#fn-new) · [CanAfford](#fn-canafford) · [IsAccountCurrencyType](#fn-isaccountcurrencytype) · [IsAltType](#fn-isalttype) · [IsExchangeType](#fn-isexchangetype)

## Methods

[AddToTooltip](#m-addtotooltip) · [AppendToTooltip](#m-appendtotooltip) · [GetMoneyString](#m-getmoneystring) · [GetTypeString](#m-gettypestring) · [GetMoneyType](#m-getmoneytype) · [SetMoneyType](#m-setmoneytype) · [GetDenomInfo](#m-getdenominfo) · [GetDenomAmounts](#m-getdenomamounts) · [GetAmount](#m-getamount) · [SetAmount](#m-setamount) · [IsZero](#m-iszero) · [GetAltType](#m-getalttype) · [SetAltType](#m-setalttype) · [Multiply](#m-multiply) · [__eq](#m-eq) · [GetExchangeItem](#m-getexchangeitem) · [SetExchangeItem](#m-setexchangeitem) · [GetAccountCurrencyType](#m-getaccountcurrencytype) · [SetAccountCurrencyType](#m-setaccountcurrencytype)

*Method usage counts attribute `obj:Method(...)` calls in addons to this type only when the method name is unique to it (or defined on the base `Window`), so counts for common names are omitted.*

## Function reference

<a id="fn-is"></a>
### is

`Money.is()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-new"></a>
### new

`Money.new()`

*Docs flags:* Incomplete

*Used by shipped addons:* 36 call sites in 13 addons: [Dialog](../addons/Dialog.md) (6), [PreGame/Microstore](../addons/PreGame-Microstore.md) (6), [PrimalMatrix](../addons/PrimalMatrix.md) (5), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (5), [Contracts](../addons/Contracts.md) (3), [QuestLog](../addons/QuestLog.md) (3), [Costumes](../addons/Costumes.md) (2), [AbilityAMPs](../addons/AbilityAMPs.md) (1), [AccountInventory](../addons/AccountInventory.md) (1), [ChatLog](../addons/ChatLog.md) (1), [ProtectedAddons/AccountInventory](../addons/ProtectedAddons-AccountInventory.md) (1), [Vendor](../addons/Vendor.md) (1) …and 1 more.

<a id="fn-canafford"></a>
### CanAfford

`Money.CanAfford()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-isaccountcurrencytype"></a>
### IsAccountCurrencyType

`Money.IsAccountCurrencyType()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-isalttype"></a>
### IsAltType

`Money.IsAltType()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-isexchangetype"></a>
### IsExchangeType

`Money.IsExchangeType()`

*Docs flags:* Undocumented

*Used by shipped addons:* not called by any shipped addon.

## Method reference

<a id="m-addtotooltip"></a>
### AddToTooltip

`Money:AddToTooltip(self, strText, strColor?, strSize?, strAlign?)`

*Docs flags:* Incomplete

| Parameter | Type | Description |
|---|---|---|
| `self` | XmlDocumentRef |  |
| `strText` | String |  |
| `strColor` | String |  (default: `FFFFFFFF`) |
| `strSize` | String |  (default: `Header4`) |
| `strAlign` | String |  (default: `Left`) |

*Used by shipped addons:* 7 call sites in 2 addons: [Housing](../addons/Housing.md) (6), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (1).

<a id="m-appendtotooltip"></a>
### AppendToTooltip

`Money:AppendToTooltip(self)`

*Docs flags:* Incomplete

| Parameter | Type | Description |
|---|---|---|
| `self` | XmlDocumentRef |  |

*Used by shipped addons:* 7 call sites in 2 addons: [ToolTips](../addons/ToolTips.md) (4), [GuildBank](../addons/GuildBank.md) (3).

<a id="m-getmoneystring"></a>
### GetMoneyString

`Money:GetMoneyString(bSkipZeros?)`

*Docs flags:* Incomplete

Does a lua_pushwstring of the localized money amount.

| Parameter | Type | Description |
|---|---|---|
| `bSkipZeros` | Boolean |  (default: `true`) |

*Used by shipped addons:* 43 call sites in 16 addons: [Dialog](../addons/Dialog.md) (7), [ProtectedAddons/AccountInventory](../addons/ProtectedAddons-AccountInventory.md) (6), [ChatLog](../addons/ChatLog.md) (5), [Contracts](../addons/Contracts.md) (5), [CommDisplay](../addons/CommDisplay.md) (3), [QuestLog](../addons/QuestLog.md) (3), [Challenges](../addons/Challenges.md) (2), [MatchMaker](../addons/MatchMaker.md) (2), [Vendor](../addons/Vendor.md) (2), [WelcomeWindow](../addons/WelcomeWindow.md) (2), [AbilityAMPs](../addons/AbilityAMPs.md) (1), [Housing](../addons/Housing.md) (1) …and 4 more.

<a id="m-gettypestring"></a>
### GetTypeString

`Money:GetTypeString()`

*Docs flags:* Incomplete

Does a lua_pushwstring of the localized id type.

*Used by shipped addons:* 13 call sites in 5 addons: [PrimalMatrix](../addons/PrimalMatrix.md) (7), [MatchMaker](../addons/MatchMaker.md) (3), [FloatText](../addons/FloatText.md) (1), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (1), [WelcomeWindow](../addons/WelcomeWindow.md) (1).

<a id="m-getmoneytype"></a>
### GetMoneyType

`Money:GetMoneyType()`

*Docs flags:* Incomplete

Does a lua_pushinteger of the type.

*Used by shipped addons:* 19 call sites in 12 addons: [Vendor](../addons/Vendor.md) (3), [FloatText](../addons/FloatText.md) (2), [Housing](../addons/Housing.md) (2), [Mail](../addons/Mail.md) (2), [ServiceTokenConfirmation](../addons/ServiceTokenConfirmation.md) (2), [TaxiMap](../addons/TaxiMap.md) (2), [CharacterCustomization](../addons/CharacterCustomization.md) (1), [Costumes](../addons/Costumes.md) (1), [LootNotificationWindow](../addons/LootNotificationWindow.md) (1), [MatchMaker](../addons/MatchMaker.md) (1), [ProtectedAddons/Gacha](../addons/ProtectedAddons-Gacha.md) (1), [Tradeskills](../addons/Tradeskills.md) (1).

<a id="m-setmoneytype"></a>
### SetMoneyType

`Money:SetMoneyType(nNewType)`

*Docs flags:* Incomplete

Sets the type to an enum ECurrencyType specified by nNewType.

| Parameter | Type | Description |
|---|---|---|
| `nNewType` | Integer for enum ECurrencyType. A mapping is available earlier in the page. |  |

*Used by shipped addons:* 4 call sites in 3 addons: [Dialog](../addons/Dialog.md) (2), [Contracts](../addons/Contracts.md) (1), [QuestLog](../addons/QuestLog.md) (1).

<a id="m-getdenominfo"></a>
### GetDenomInfo

`Money:GetDenomInfo()`

*Docs flags:* Incomplete

Does a lua_newtable with an index, amount, name, rate, textWidth, and sprite.

*Used by shipped addons:* 27 call sites in 9 addons: [PrimalMatrix](../addons/PrimalMatrix.md) (7), [Contracts](../addons/Contracts.md) (4), [Dialog](../addons/Dialog.md) (4), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (4), [PreGame/Microstore](../addons/PreGame-Microstore.md) (3), [QuestLog](../addons/QuestLog.md) (2), [AccountInventory](../addons/AccountInventory.md) (1), [ProtectedAddons/AccountInventory](../addons/ProtectedAddons-AccountInventory.md) (1), [WelcomeWindow](../addons/WelcomeWindow.md) (1).

<a id="m-getdenomamounts"></a>
### GetDenomAmounts

`Money:GetDenomAmounts()`

*Docs flags:* Incomplete

Does a lua_newtable with an index and the denom amounts.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getamount"></a>
### GetAmount

`Money:GetAmount()`

*Docs flags:* Incomplete

Does a lua_pushinteger of the amount specified by currencyValue.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setamount"></a>
### SetAmount

`Money:SetAmount(nNewAmount)`

*Docs flags:* Incomplete

| Parameter | Type | Description |
|---|---|---|
| `nNewAmount` | Integer |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-iszero"></a>
### IsZero

`Money:IsZero()`

*Docs flags:* Incomplete

Does a lua_pushboolean if the amount equals 0 specified by currencyValue.

*Used by shipped addons:* 4 call sites in 2 addons: [Mail](../addons/Mail.md) (3), [ProtectedAddons/AccountInventory](../addons/ProtectedAddons-AccountInventory.md) (1).

<a id="m-getalttype"></a>
### GetAltType

`Money:GetAltType()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [Vendor](../addons/Vendor.md) (2).

<a id="m-setalttype"></a>
### SetAltType

`Money:SetAltType()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-multiply"></a>
### Multiply

`Money:Multiply()`

*Docs flags:* Incomplete

*Used by shipped addons:* 10 call sites in 3 addons: [Vendor](../addons/Vendor.md) (5), [ToolTips](../addons/ToolTips.md) (4), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (1).

<a id="m-eq"></a>
### __eq

`Money:__eq()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getexchangeitem"></a>
### GetExchangeItem

`Money:GetExchangeItem()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setexchangeitem"></a>
### SetExchangeItem

`Money:SetExchangeItem()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getaccountcurrencytype"></a>
### GetAccountCurrencyType

`Money:GetAccountCurrencyType()`

*Docs flags:* Incomplete

*Used by shipped addons:* 12 call sites in 8 addons: [ServiceTokenConfirmation](../addons/ServiceTokenConfirmation.md) (3), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (2), [TaxiMap](../addons/TaxiMap.md) (2), [CharacterCustomization](../addons/CharacterCustomization.md) (1), [Costumes](../addons/Costumes.md) (1), [GuildRegistration](../addons/GuildRegistration.md) (1), [PreGame/Character](../addons/PreGame-Character.md) (1), [Vendor](../addons/Vendor.md) (1).

<a id="m-setaccountcurrencytype"></a>
### SetAccountCurrencyType

`Money:SetAccountCurrencyType()`

*Docs flags:* Incomplete

*Used by shipped addons:* 19 call sites in 9 addons: [PreGame/Microstore](../addons/PreGame-Microstore.md) (6), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (5), [Dialog](../addons/Dialog.md) (2), [AccountInventory](../addons/AccountInventory.md) (1), [ChatLog](../addons/ChatLog.md) (1), [Contracts](../addons/Contracts.md) (1), [Costumes](../addons/Costumes.md) (1), [ProtectedAddons/AccountInventory](../addons/ProtectedAddons-AccountInventory.md) (1), [QuestLog](../addons/QuestLog.md) (1).

## Undocumented functions

These names are missing from the bundled docs but appear in the client binary's Lua registration table for Money or are called by shipped addons. They are listed in the function reference with the *Undocumented* flag; signatures are unknown, so check shipped addon usage.

[`CanAfford`](#fn-canafford), [`IsAccountCurrencyType`](#fn-isaccountcurrencytype), [`IsAltType`](#fn-isalttype), [`IsExchangeType`](#fn-isexchangetype)

## Enumerations

- **Money.CodeEnumCurrencyType**: `Credits`, `Renown`, `ElderGems`, `CraftingVouchers`, `Prestige`, `GroupCurrency`, `ShadeSilver`, `Glory`, `ProtoCoins`
- **Money.CodeEnumGroupCurrencyType**: `None`, `WarCoins`
