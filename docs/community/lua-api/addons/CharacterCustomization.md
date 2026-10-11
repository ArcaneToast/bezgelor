# CharacterCustomization

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

In-game appearance and bone (face/body slider) change window, opened by the 'ShowDye' event despite the name.

*Files:* `CharacterCustomization.lua`, `CharacterCustomization.xml`, `toc.xml` · 1125 lines of Lua

## Server-driven state it needs

- ShowDye and HideDye open and close it (fired by the appearance-change interaction)
- PlayerCurrencyChanged and AccountCurrencyChanged recompute the cost; StoreLinksRefresh
- Costume window cost via GetTotalCustomizationCost and GetItemizedCustomizationCost

## Notable logic

- The commit is a protected ActionConfirmButton action (CodeEnumConfirmButtonType.CommitCustomizationChanges), so the client engine sends it, not Lua
- Can be paid with service tokens; the result comes back as ServiceTokenClosed_CharacterCustomization(strParent, eAction, bSuccess)
- Race and gender changes depend on account entitlements and store links (StorefrontLib.IsLinkValid)

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [AccountCurrencyChanged](../events/A.md#ev-accountcurrencychanged) | unknown |  |
| [HideDye](../events/H.md#ev-hidedye) | client (NPC interaction) | NPC interaction: Dye close |
| [PlayerCurrencyChanged](../events/P.md#ev-playercurrencychanged) | unknown |  |
| [ServiceTokenClosed_CharacterCustomization](../events/S.md#ev-servicetokenclosed-charactercustomization) | unknown |  |
| [ShowDye](../events/S.md#ev-showdye) | client (NPC interaction) | NPC interaction: Dye open |
| [StoreLinksRefresh](../events/S.md#ev-storelinksrefresh) | traced (direct) | ServerStoreFinalise |

## Events it fires (Event_FireGenericEvent)

[GenericEvent_ServiceTokenPrompt](../events/G.md#ev-genericevent-servicetokenprompt)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetAccountCurrency](../libraries/AccountItemLib.md#fn-getaccountcurrency) | 1 |  |
| [ActionConfirmButton](../libraries/ActionConfirmButton.md) | [SetActionData](../libraries/ActionConfirmButton.md#m-setactiondata) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 20 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 11 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 6 |  |
| [Button](../libraries/Button.md) | [IsChecked](../libraries/Button.md#m-ischecked) | 4 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 3 |  |
| [Costume](../libraries/Costume.md) | [GetSlotItem](../libraries/Costume.md#m-getslotitem) | 1 |  |
| [Costume](../libraries/Costume.md) | [IsSlotVisible](../libraries/Costume.md#m-isslotvisible) | 1 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [GetTotalCustomizationCost](../libraries/CostumeWindow.md#m-gettotalcustomizationcost) | 4 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [RemoveItem](../libraries/CostumeWindow.md#m-removeitem) | 2 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [ResetAllBones](../libraries/CostumeWindow.md#m-resetallbones) | 2 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [SetCostume](../libraries/CostumeWindow.md#m-setcostume) | 1 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [SetItem](../libraries/CostumeWindow.md#m-setitem) | 1 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [SetModelSequence](../libraries/CostumeWindow.md#m-setmodelsequence) | 1 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [SetSheathed](../libraries/CostumeWindow.md#m-setsheathed) | 1 |  |
| [CostumesLib](../libraries/CostumesLib.md) | [GetCostume](../libraries/CostumesLib.md#fn-getcostume) | 1 |  |
| [CostumesLib](../libraries/CostumesLib.md) | [GetCostumeIndex](../libraries/CostumesLib.md#fn-getcostumeindex) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerCurrency](../libraries/GameLib.md#fn-getplayercurrency) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerUnit](../libraries/GameLib.md#fn-getplayerunit) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [IsCharacterLoaded](../libraries/GameLib.md#fn-ischaracterloaded) | 1 |  |
| [Global](../libraries/Global.md) | [Event_CancelDyeWindow](../libraries/Global.md#fn-event-canceldyewindow) | 1 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 1 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 3 |  |
| [Item](../libraries/Item.md) | [GetDataFromId](../libraries/Item.md#fn-getdatafromid) | 1 |  |
| [Item](../libraries/Item.md) | [GetSlot](../libraries/Item.md#fn-getslot) | 1 |  |
| [Money](../libraries/Money.md) | [GetAccountCurrencyType](../libraries/Money.md#m-getaccountcurrencytype) | 1 |  |
| [Money](../libraries/Money.md) | [GetMoneyType](../libraries/Money.md#m-getmoneytype) | 1 |  |
| [Sound](../libraries/Sound.md) | [Play](../libraries/Sound.md#fn-play) | 1 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [IsLinkValid](../libraries/StorefrontLib.md#fn-islinkvalid) | 1 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [OpenLink](../libraries/StorefrontLib.md#fn-openlink) | 1 |  |
| [Tooltip](../libraries/Tooltip.md) | [GetItemTooltipForm](../libraries/Tooltip.md#fn-getitemtooltipform) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetEquippedItems](../libraries/Unit.md#m-getequippeditems) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetFaction](../libraries/Unit.md#m-getfaction) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetGender](../libraries/Unit.md#m-getgender) | 1 |  |
| [Unit](../libraries/Unit.md) | [GetRaceId](../libraries/Unit.md#m-getraceid) | 1 |  |
| [Window](../libraries/Window.md) | [AddPixie](../libraries/Window.md#m-addpixie) | 2 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenTiles](../libraries/Window.md#m-arrangechildrentiles) | 3 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 12 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 6 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 2 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 8 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 13 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 90 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 1 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 8 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 15 |  |
| [Window](../libraries/Window.md) | [GetHeight](../libraries/Window.md#m-getheight) | 4 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 7 |  |
| [Window](../libraries/Window.md) | [GetOriginalLocation](../libraries/Window.md#m-getoriginallocation) | 2 |  |
| [Window](../libraries/Window.md) | [GetText](../libraries/Window.md#m-gettext) | 2 |  |
| [Window](../libraries/Window.md) | [GetVScrollRange](../libraries/Window.md#m-getvscrollrange) | 1 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 4 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 3 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 1 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 3 |  |
| [Window](../libraries/Window.md) | [SetBGOpacity](../libraries/Window.md#m-setbgopacity) | 1 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 19 |  |
| [Window](../libraries/Window.md) | [SetGlobalRadioSel](../libraries/Window.md#m-setglobalradiosel) | 2 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 1 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 16 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 3 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 3 |  |
| [Window](../libraries/Window.md) | [SetVScrollPos](../libraries/Window.md#m-setvscrollpos) | 1 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 16 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [IsLoaded](../libraries/XmlDoc.md#m-isloaded) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonSignal` (12), `ButtonCheck` (7), `ButtonUncheck` (5), `SliderBarChanged` (1), `CommitCustomizationChangesResult` (1), `EditBoxChanged` (1), `WindowClosed` (1)
