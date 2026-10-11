# AbilityVendor

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Class trainer window that lists unlearned Assault/Support/Utility abilities (tier 1) with level requirement and training cost, plus an AMP respec entry.

*Files:* `AbilityVendor.lua`, `AbilityVendor.xml`, `toc.xml` · 254 lines of Lua

## Server-driven state it needs

- ToggleAbilitiesWindow(bAtVendor): the window opens only when bAtVendor is true (trainer interaction); the same event also drives the Abilities builder
- AbilityBook.GetAbilitiesList(SpellTag) entries with bIsActive, tTiers[1].bCanPurchase, nLevelReq, nTrainingCost
- PlayerLevelChange, PlayerCurrencyChanged, CharacterEldanAugmentationsUpdated trigger redraws

## Notable logic

- Buying calls AbilityBook.ActivateSpell(id, true); buttons are disabled client-side when level or money is too low
- The AMP respec entry needs level 6+ and spent AMP points (GetTotalPower ~= GetAvailablePower); it calls UpdateEldanAugmentationSpec(currentSpec, 0, {}) and then CommitEldanAugmentationSpec

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [AbilitiesWindowClose](../events/A.md#ev-abilitieswindowclose) | client (NPC interaction) | NPC interaction: Trainer close |
| [CharacterEldanAugmentationsUpdated](../events/C.md#ev-charactereldanaugmentationsupdated) | traced (direct) | ServerAmpPowerUpdate, ServerAmpList, Msg_0x6DF |
| [PlayerCurrencyChanged](../events/P.md#ev-playercurrencychanged) | unknown |  |
| [PlayerLevelChange](../events/P.md#ev-playerlevelchange) | traced (direct) | ServerEntityStatUpdateFloat, ServerEntityStatUpdateInteger |
| [ToggleAbilitiesWindow](../events/T.md#ev-toggleabilitieswindow) | client (NPC interaction) | NPC interaction: Trainer open |

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [AbilityBook](../libraries/AbilityBook.md) | [ActivateSpell](../libraries/AbilityBook.md#fn-activatespell) | 1 | ClientAbilityBookActivateSpell |
| [AbilityBook](../libraries/AbilityBook.md) | [CommitEldanAugmentationSpec](../libraries/AbilityBook.md#fn-commiteldanaugmentationspec) | 1 |  |
| [AbilityBook](../libraries/AbilityBook.md) | [GetAbilitiesList](../libraries/AbilityBook.md#fn-getabilitieslist) | 3 |  |
| [AbilityBook](../libraries/AbilityBook.md) | [GetAvailablePower](../libraries/AbilityBook.md#fn-getavailablepower) | 1 |  |
| [AbilityBook](../libraries/AbilityBook.md) | [GetCurrentSpec](../libraries/AbilityBook.md#fn-getcurrentspec) | 1 |  |
| [AbilityBook](../libraries/AbilityBook.md) | [GetTotalPower](../libraries/AbilityBook.md#fn-gettotalpower) | 1 |  |
| [AbilityBook](../libraries/AbilityBook.md) | [UpdateEldanAugmentationSpec](../libraries/AbilityBook.md#fn-updateeldanaugmentationspec) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 6 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 3 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 5 |  |
| [Button](../libraries/Button.md) | [IsChecked](../libraries/Button.md#m-ischecked) | 1 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerCurrency](../libraries/GameLib.md#fn-getplayercurrency) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerLevel](../libraries/GameLib.md#fn-getplayerlevel) | 2 |  |
| [Global](../libraries/Global.md) | [Event_CancelTraining](../libraries/Global.md#fn-event-canceltraining) | 1 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 3 |  |
| [Tooltip](../libraries/Tooltip.md) | [GetSpellTooltipForm](../libraries/Tooltip.md#fn-getspelltooltipform) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 1 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 1 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 1 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 1 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 5 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 19 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 2 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 9 |  |
| [Window](../libraries/Window.md) | [GetLocation](../libraries/Window.md#m-getlocation) | 2 |  |
| [Window](../libraries/Window.md) | [GetVScrollPos](../libraries/Window.md#m-getvscrollpos) | 1 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 5 |  |
| [Window](../libraries/Window.md) | [MoveToLocation](../libraries/Window.md#m-movetolocation) | 1 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 6 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 1 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 5 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 1 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 1 |  |
| [Window](../libraries/Window.md) | [SetVScrollPos](../libraries/Window.md#m-setvscrollpos) | 1 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 3 |  |
| [WindowLocation](../libraries/WindowLocation.md) | [new](../libraries/WindowLocation.md#fn-new) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonSignal` (2), `ButtonCheck` (2), `ButtonUncheck` (2), `WindowClosed` (1)
