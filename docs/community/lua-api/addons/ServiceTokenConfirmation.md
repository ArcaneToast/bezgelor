# ServiceTokenConfirmation

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Shared confirmation pop-up for paying with Service Tokens (or other currency). Other addons call it through GenericEvent_ServiceTokenPrompt. It also prompts automatically when a spell is cast with a service-token cost.

*Files:* `ServiceTokenConfirmation.lua`, `ServiceTokenConfirmation.xml`, `toc.xml` · 222 lines of Lua

## Server-driven state it needs

- Account currency balances (ServiceToken) and player currency; spell service-token cost and cooldown
- Events: SpellCastWithServiceToken(spellId), GenericEvent_ServiceTokenPrompt(tData), AccountCurrencyChanged, StoreLinksRefresh, CostumeSaveResult

## Notable logic

- tData supplies monCost, strConfirmation, tActionData (a confirm-button action, e.g. CastSpellService, SaveCostumeChanges, UnlockPath, ChangePath), wndParent and strEventName. The confirm button performs the actual action.
- If the balance is short and the currency is ServiceToken, it swaps Confirm for a Buy button (StoreLink ServiceTokens). Other currencies just disable Confirm.
- For SpellCastWithServiceToken it polls every 0.25s and auto-closes when the spell's GetCooldownRemaining() reaches 0.
- On close it fires the caller's strEventName(parentName, actionType, bSuccess). It closes on any CostumeSaveResult.

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [AccountCurrencyChanged](../events/A.md#ev-accountcurrencychanged) | unknown |  |
| [CostumeSaveResult](../events/C.md#ev-costumesaveresult) | traced (direct) | ServerCostumeSaveResult |
| [GenericEvent_ServiceTokenPrompt](../events/G.md#ev-genericevent-servicetokenprompt) | addon (Lua generic event) |  |
| [SpellCastWithServiceToken](../events/S.md#ev-spellcastwithservicetoken) | traced (indirect) | ServerSpellCastResult |
| [StoreLinksRefresh](../events/S.md#ev-storelinksrefresh) | traced (direct) | ServerStoreFinalise |

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetAccountCurrency](../libraries/AccountItemLib.md#fn-getaccountcurrency) | 2 |  |
| [ActionConfirmButton](../libraries/ActionConfirmButton.md) | [SetActionData](../libraries/ActionConfirmButton.md#m-setactiondata) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 5 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 2 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Create](../libraries/ApolloTimer.md#fn-create) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Start](../libraries/ApolloTimer.md#m-start) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Stop](../libraries/ApolloTimer.md#m-stop) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerCurrency](../libraries/GameLib.md#fn-getplayercurrency) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [GetSpell](../libraries/GameLib.md#fn-getspell) | 3 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 1 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 1 |  |
| [Money](../libraries/Money.md) | [GetAccountCurrencyType](../libraries/Money.md#m-getaccountcurrencytype) | 3 |  |
| [Money](../libraries/Money.md) | [GetMoneyType](../libraries/Money.md#m-getmoneytype) | 2 |  |
| [Sound](../libraries/Sound.md) | [Play](../libraries/Sound.md#fn-play) | 1 |  |
| [Spell](../libraries/Spell.md) | [GetCooldownRemaining](../libraries/Spell.md#m-getcooldownremaining) | 1 |  |
| [Spell](../libraries/Spell.md) | [GetSpellServiceTokenCost](../libraries/Spell.md#m-getspellservicetokencost) | 1 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [IsLinkValid](../libraries/StorefrontLib.md#fn-islinkvalid) | 1 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [OpenLink](../libraries/StorefrontLib.md#fn-openlink) | 1 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 1 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 2 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 3 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 17 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 2 |  |
| [Window](../libraries/Window.md) | [GetParent](../libraries/Window.md#m-getparent) | 1 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 1 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 1 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 2 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 6 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonSignal` (3), `ServiceTokenCastResult` (1), `RuneSlotAdded` (1), `RuneSlotCleared` (1), `RuneSlotRerolled` (1), `CommitCustomizationChangesResult` (1), `PathChangeResult` (1), `PathUnlockResult` (1), `CommunityRenameResult` (1), `WindowClosed` (1)
