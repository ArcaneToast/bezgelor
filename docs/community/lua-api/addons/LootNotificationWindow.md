# LootNotificationWindow

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Two HUD floaters. LootStack shows the player's own looted items and credits. LootNotifications shows items looted by other units.

*Files:* `LootNotifications.lua`, `LootNotifications.xml`, `LootStack.lua`, `LootStack.xml`, `toc.xml` · 519 lines of Lua

## Server-driven state it needs

- ChannelUpdate_Loot(eType as GameLib.ChannelUpdateLootType Item/Currency, tEventArgs: itemNew, nCount, monNew, unitLooter)

## Notable logic

- Trace: 0x111 ServerItemAdd -> ChannelUpdate_Loot (depth 3).
- LootStack sums only Money.CodeEnumCurrencyType.Credits into the cash floater. Other currencies are ignored.
- Item entries with nCount 0 are dropped. Items that pass CanTakeFromSupplySatchel fire LootStackItemSentToTradeskillBag.
- LootNotifications ignores events without unitLooter.

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [ChannelUpdate_Loot](../events/C.md#ev-channelupdate-loot) | traced (indirect) | ServerChannelUpdateLoot, ServerItemAdd, ServerItemStackCountUpdate |
| [WindowManagementReady](../events/W.md#ev-windowmanagementready) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[LootStackItemSentToTradeskillBag](../events/L.md#ev-lootstackitemsenttotradeskillbag), [WindowManagementAdd](../events/W.md#ev-windowmanagementadd), [WindowManagementRegister](../events/W.md#ev-windowmanagementregister)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 6 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 3 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 4 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Create](../libraries/ApolloTimer.md#fn-create) | 3 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Start](../libraries/ApolloTimer.md#m-start) | 5 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Stop](../libraries/ApolloTimer.md#m-stop) | 5 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [RemoveItem](../libraries/CostumeWindow.md#m-removeitem) | 6 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [SetItem](../libraries/CostumeWindow.md#m-setitem) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetGameTime](../libraries/GameLib.md#fn-getgametime) | 6 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 5 |  |
| [Global](../libraries/Global.md) | [Print](../libraries/Global.md#fn-print) | 1 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 2 |  |
| [Item](../libraries/Item.md) | [CanTakeFromSupplySatchel](../libraries/Item.md#fn-cantakefromsupplysatchel) | 1 |  |
| [Item](../libraries/Item.md) | [GetEquippedItemForItemType](../libraries/Item.md#fn-getequippeditemforitemtype) | 2 |  |
| [Item](../libraries/Item.md) | [GetGivenQuest](../libraries/Item.md#fn-getgivenquest) | 1 |  |
| [Item](../libraries/Item.md) | [GetItemQuality](../libraries/Item.md#fn-getitemquality) | 2 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetAML](../libraries/MLWindow.md#m-setaml) | 1 |  |
| [Money](../libraries/Money.md) | [GetMoneyType](../libraries/Money.md#m-getmoneytype) | 1 |  |
| [Tooltip](../libraries/Tooltip.md) | [GetItemTooltipForm](../libraries/Tooltip.md#fn-getitemtooltipform) | 2 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 2 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 15 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 4 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 4 |  |
| [Window](../libraries/Window.md) | [GetWindowSubclass](../libraries/Window.md#m-getwindowsubclass) | 1 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 2 |  |
| [Window](../libraries/Window.md) | [IsStyleOn](../libraries/Window.md#m-isstyleon) | 1 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 2 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 2 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 2 |  |
| [Window](../libraries/Window.md) | [SetStyle](../libraries/Window.md#m-setstyle) | 1 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 3 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 2 |  |
| [Window](../libraries/Window.md) | [SetTooltipDoc](../libraries/Window.md#m-settooltipdoc) | 3 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 6 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 2 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 2 |  |

## Window events used in its forms

`GenerateTooltip` (5), `MouseEnter` (2), `MouseExit` (2)
