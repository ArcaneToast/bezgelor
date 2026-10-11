# AccountInventory

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Lightweight, always-loaded companion to the protected account inventory. It owns the Interface Menu entry and alert badge and forwards toggle requests to GameLib.OpenAccountInventory().

*Files:* `AccountInventory.lua`, `toc.xml` · 215 lines of Lua

## Server-driven state it needs

- Pending account item groups and account items (to count alerts)
- Events: AccountPendingItemsUpdate, AccountInventoryUpdate, UpdateInventory, AccountOperationResults, entitlement updates, AccountInventoryWindowShow/ToggleAccountInventoryWindow

## Notable logic

- Alert count = total items across all pending groups + 1 per account item whose item id is 44359 (the 'boom box'). The badge highlights when a boom box has cooldown == 0 or the count changed since last time.
- Posts AccountOperationResults failures (not Ok) to the system channel using the same CREDDExchangeLib result-to-string table.
- OnRestore checks tSavedData.tLocation (never saved), so nLastAccountBoundCount is never restored.
- OnEntitlementUpdate references window refs that this addon never creates (copied code); it returns early because wndMain is nil.

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [AccountEntitlementUpdate](../events/A.md#ev-accountentitlementupdate) | traced (direct) | ServerAccountEntitlements, ServerAccountEntitlement, ServerEntitlement |
| [AccountInventoryUpdate](../events/A.md#ev-accountinventoryupdate) | unknown |  |
| [AccountInventoryWindowShow](../events/A.md#ev-accountinventorywindowshow) | client-internal |  |
| [AccountOperationResults](../events/A.md#ev-accountoperationresults) | traced (direct) | ServerAccountOperationResult |
| [AccountPendingItemsUpdate](../events/A.md#ev-accountpendingitemsupdate) | traced (direct) | ServerPendingAccountItemAdd, ServerPendingAccountItemsAdd, ServerPendingAccountItemGroupRemove |
| [CharacterEntitlementUpdate](../events/C.md#ev-characterentitlementupdate) | traced (indirect) | ServerEntitlement, ServerPlayerCreate |
| [GenericEvent_ToggleAccountInventory](../events/G.md#ev-genericevent-toggleaccountinventory) | addon (Lua generic event) |  |
| [InterfaceMenuListHasLoaded](../events/I.md#ev-interfacemenulisthasloaded) | addon (Lua generic event) |  |
| [ToggleAccountInventoryWindow](../events/T.md#ev-toggleaccountinventorywindow) | client-internal |  |
| [UpdateInventory](../events/U.md#ev-updateinventory) | unknown |  |

## Events it fires (Event_FireGenericEvent)

[GenericEvent_SystemChannelMessage](../events/G.md#ev-genericevent-systemchannelmessage), [InterfaceMenuList_AlertAddOn](../events/I.md#ev-interfacemenulist-alertaddon), [InterfaceMenuList_NewAddOn](../events/I.md#ev-interfacemenulist-newaddon)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetAccountItems](../libraries/AccountItemLib.md#fn-getaccountitems) | 1 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetEntitlementCount](../libraries/AccountItemLib.md#fn-getentitlementcount) | 1 |  |
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetPendingAccountItemGroups](../libraries/AccountItemLib.md#fn-getpendingaccountitemgroups) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 5 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 10 |  |
| [GameLib](../libraries/GameLib.md) | [OpenAccountInventory](../libraries/GameLib.md#fn-openaccountinventory) | 1 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 4 |  |
| [Item](../libraries/Item.md) | [GetItemId](../libraries/Item.md#fn-getitemid) | 1 |  |
| [Money](../libraries/Money.md) | [GetDenomInfo](../libraries/Money.md#m-getdenominfo) | 1 |  |
| [Money](../libraries/Money.md) | [SetAccountCurrencyType](../libraries/Money.md#m-setaccountcurrencytype) | 1 |  |
| [Money](../libraries/Money.md) | [new](../libraries/Money.md#fn-new) | 1 |  |
| [Window](../libraries/Window.md) | [GetHeight](../libraries/Window.md#m-getheight) | 1 |  |
| [Window](../libraries/Window.md) | [GetOriginalLocation](../libraries/Window.md#m-getoriginallocation) | 1 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 2 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 1 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 2 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 2 |  |
| [WindowLocation](../libraries/WindowLocation.md) | [GetOffsets](../libraries/WindowLocation.md#m-getoffsets) | 1 |  |
