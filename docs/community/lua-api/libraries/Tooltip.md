# Tooltip

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* library

*Flags:* Incomplete

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 7 | 0 | 0 | 0 | 114 | 60 |

## Functions

[GetItemTooltipForm](#fn-getitemtooltipform) · [GenerateSpellTooltipForm](#fn-generatespelltooltipform) · [GenerateUnitTooltipForm](#fn-generateunittooltipform) · [GetBuffTooltipForm](#fn-getbufftooltipform) · [GetHousingBuffTooltipForm](#fn-gethousingbufftooltipform) · [GetSpellTooltipForm](#fn-getspelltooltipform) · [GetSignatureTooltipForm](#fn-getsignaturetooltipform)

## Function reference

<a id="fn-getitemtooltipform"></a>
### GetItemTooltipForm

`Tooltip.GetItemTooltipForm()`

*Docs flags:* Incomplete

*Used by shipped addons:* 82 call sites in 50 addons: [ActionBarFrame](../addons/ActionBarFrame.md) (3), [Costumes](../addons/Costumes.md) (3), [Crafting](../addons/Crafting.md) (3), [Inventory](../addons/Inventory.md) (3), [Mail](../addons/Mail.md) (3), [MatchMaker](../addons/MatchMaker.md) (3), [Tradeskills](../addons/Tradeskills.md) (3), [ActionBarShortcut](../addons/ActionBarShortcut.md) (2), [Character](../addons/Character.md) (2), [ChatLog](../addons/ChatLog.md) (2), [CommDisplay](../addons/CommDisplay.md) (2), [ContractTracker](../addons/ContractTracker.md) (2) …and 38 more.

<a id="fn-generatespelltooltipform"></a>
### GenerateSpellTooltipForm

`Tooltip.GenerateSpellTooltipForm()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-generateunittooltipform"></a>
### GenerateUnitTooltipForm

`Tooltip.GenerateUnitTooltipForm()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-getbufftooltipform"></a>
### GetBuffTooltipForm

`Tooltip.GetBuffTooltipForm()`

*Docs flags:* DevOnly, Incomplete

*Used by shipped addons:* 2 call sites in 2 addons: [CastBar](../addons/CastBar.md) (1), [TargetFrame](../addons/TargetFrame.md) (1).

<a id="fn-gethousingbufftooltipform"></a>
### GetHousingBuffTooltipForm

`Tooltip.GetHousingBuffTooltipForm()`

*Docs flags:* DevOnly, Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [Housing](../addons/Housing.md) (2).

<a id="fn-getspelltooltipform"></a>
### GetSpellTooltipForm

`Tooltip.GetSpellTooltipForm()`

*Docs flags:* DevOnly, Incomplete

*Used by shipped addons:* 23 call sites in 16 addons: [NonCombatSpellbook](../addons/NonCombatSpellbook.md) (4), [ActionBarFrame](../addons/ActionBarFrame.md) (3), [Abilities](../addons/Abilities.md) (2), [PathFrame](../addons/PathFrame.md) (2), [AbilityVendor](../addons/AbilityVendor.md) (1), [ActionBarShortcut](../addons/ActionBarShortcut.md) (1), [Challenges](../addons/Challenges.md) (1), [ContractTracker](../addons/ContractTracker.md) (1), [PathTracker](../addons/PathTracker.md) (1), [PlayerPath](../addons/PlayerPath.md) (1), [PubliceventTracker](../addons/PubliceventTracker.md) (1), [QuestTracker](../addons/QuestTracker.md) (1) …and 4 more.

<a id="fn-getsignaturetooltipform"></a>
### GetSignatureTooltipForm

`Tooltip.GetSignatureTooltipForm()`

*Docs flags:* Undocumented

*Used by shipped addons:* 5 call sites in 5 addons: [Challenges](../addons/Challenges.md) (1), [MarketplaceAuction](../addons/MarketplaceAuction.md) (1), [MarketplaceCommodity](../addons/MarketplaceCommodity.md) (1), [MatchMaker](../addons/MatchMaker.md) (1), [SocialPanel](../addons/SocialPanel.md) (1).

## Undocumented functions

These names are missing from the bundled docs but appear in the client binary's Lua registration table for Tooltip or are called by shipped addons. They are listed in the function reference with the *Undocumented* flag; signatures are unknown, so check shipped addon usage.

[`GetSignatureTooltipForm`](#fn-getsignaturetooltipform)

## Constants

`TooltipWidth`, `TooltipLeftColumn`, `TooltipRightColumn`, `TooltipGenerateType_Default`, `TooltipGenerateType_Grid`, `TooltipGenerateType_ItemData`, `TooltipGenerateType_ItemInstance`, `TooltipGenerateType_Spell`, `TooltipGenerateType_GameCommand`, `TooltipGenerateType_Map`, `TooltipGenerateType_UnitOrProp`, `TooltipGenerateType_Macro`, `TooltipGenerateType_Reputation`, `TooltipGenerateType_Money`, `TooltipGenerateType_TradeSkill`, `TooltipGenerateType_Xp`, `TooltipGenerateType_PetCommand`
