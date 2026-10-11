# RecallFrame

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Recall button with a menu of recall destinations (bind point, house, warplot, Illium, Thayd) and service-token skip-cooldown costs.

*Files:* `RecallFrame.lua`, `RecallFrame.xml`, `toc.xml` · 401 lines of Lua

## Server-driven state it needs

- GameLib.HasBindPoint, HousingLib.IsResidenceOwner, warparty membership (GuildLib.GetGuilds), and active Misc spells matching GetTeleportIlliumSpell or GetTeleportThaydSpell
- AbilityBookChange, GuildResult, HousingNeighborhoodRecieved

## Notable logic

- The default recall is stored with GameLib.SetDefaultRecallCommand; entries are spell content buttons showing GetCooldownRemaining and GetSpellServiceTokenCost

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [AbilityBookChange](../events/A.md#ev-abilitybookchange) | traced (direct) | ServerActionSetClearCache, ServerAbilityPoints, ServerSpellUpdate |
| [AccountCurrencyChanged](../events/A.md#ev-accountcurrencychanged) | unknown |  |
| [ActionBarReady](../events/A.md#ev-actionbarready) | addon (Lua generic event) |  |
| [ChangeWorld](../events/C.md#ev-changeworld) | traced (direct) | ServerChangeWorld |
| [CharacterCreated](../events/C.md#ev-charactercreated) | traced (direct) | ServerPlayerCreate |
| [GuildResult](../events/G.md#ev-guildresult) | traced (direct) | ServerGuildBankTabInventory, ServerGuildResult, ServerGuildResult2 |
| [HousingNeighborhoodRecieved](../events/H.md#ev-housingneighborhoodrecieved) | traced (direct) | ServerHousingNeighbourhoods |
| [OptionsUpdated_HUDPreferences](../events/O.md#ev-optionsupdated-hudpreferences) | addon (Lua generic event) |  |
| [PersonaUpdateCharacterStats](../events/P.md#ev-personaupdatecharacterstats) | client-internal |  |
| [Tutorial_RequestUIAnchor](../events/T.md#ev-tutorial-requestuianchor) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[Tutorial_ShowCallout](../events/T.md#ev-tutorial-showcallout)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [AbilityBook](../libraries/AbilityBook.md) | [GetAbilitiesList](../libraries/AbilityBook.md#fn-getabilitieslist) | 4 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetAccountCurrency](../libraries/AccountItemLib.md#fn-getaccountcurrency) | 1 |  |
| [ActionBarButton](../libraries/ActionBarButton.md) | [GetContent](../libraries/ActionBarButton.md#m-getcontent) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [CreateTimer](../libraries/Apollo.md#fn-createtimer) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [GetConsoleVariable](../libraries/Apollo.md#fn-getconsolevariable) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 3 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 10 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterTimerHandler](../libraries/Apollo.md#fn-registertimerhandler) | 1 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 2 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Create](../libraries/ApolloTimer.md#fn-create) | 1 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Stop](../libraries/ApolloTimer.md#m-stop) | 1 |  |
| [Button](../libraries/Button.md) | [AttachWindow](../libraries/Button.md#m-attachwindow) | 1 |  |
| [Button](../libraries/Button.md) | [IsChecked](../libraries/Button.md#m-ischecked) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetDefaultRecallCommand](../libraries/GameLib.md#fn-getdefaultrecallcommand) | 7 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerUnit](../libraries/GameLib.md#fn-getplayerunit) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetTeleportIlliumSpell](../libraries/GameLib.md#fn-getteleportilliumspell) | 3 |  |
| [GameLib](../libraries/GameLib.md) | [GetTeleportThaydSpell](../libraries/GameLib.md#fn-getteleportthaydspell) | 3 |  |
| [GameLib](../libraries/GameLib.md) | [HasBindPoint](../libraries/GameLib.md#fn-hasbindpoint) | 4 |  |
| [GameLib](../libraries/GameLib.md) | [SetDefaultRecallCommand](../libraries/GameLib.md#fn-setdefaultrecallcommand) | 7 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 1 |  |
| [GuildLib](../libraries/GuildLib.md) | [GetGuilds](../libraries/GuildLib.md#fn-getguilds) | 3 |  |
| [HousingLib](../libraries/HousingLib.md) | [IsResidenceOwner](../libraries/HousingLib.md#fn-isresidenceowner) | 3 |  |
| [Spell](../libraries/Spell.md) | [GetBaseSpellId](../libraries/Spell.md#m-getbasespellid) | 6 |  |
| [Spell](../libraries/Spell.md) | [GetCooldownRemaining](../libraries/Spell.md#m-getcooldownremaining) | 2 |  |
| [Spell](../libraries/Spell.md) | [GetSpellServiceTokenCost](../libraries/Spell.md#m-getspellservicetokencost) | 1 |  |
| [Tooltip](../libraries/Tooltip.md) | [GetSpellTooltipForm](../libraries/Tooltip.md#fn-getspelltooltipform) | 1 |  |
| [Unit](../libraries/Unit.md) | [IsInCombat](../libraries/Unit.md#m-isincombat) | 2 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 1 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 1 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 2 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 14 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 1 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 1 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 1 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 1 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 1 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 4 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 1 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 9 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`GenerateTooltip` (3), `ButtonSignal` (2), `ButtonCheck` (1), `ButtonUncheck` (1)
