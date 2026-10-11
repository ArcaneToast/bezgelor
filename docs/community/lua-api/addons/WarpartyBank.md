# WarpartyBank

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Warparty bank: tabs, item moves, permissions and war-coin display. It reuses the guild bank form.

*Files:* `WarpartyBank.lua`, `WarpartyBank.xml`, `toc.xml` · 684 lines of Lua

## Server-driven state it needs

- WarPartyBankerOpen is fired by the client on interaction type 0x49 (traced). The player must be in a GuildType_WarParty: Initialize(nil) would hit a Lua error on guildOwner:GetPerks().
- guild:GetWarCoins() shows the war coins (GroupCurrency WarCoins). It is refreshed on GuildInfluenceAndMoney.
- It uses the same tab protocol as GuildBank: OpenBankTab, then GuildBankTab and GuildBankItem

## Notable logic

- The vault and permissions buttons are enabled only if GetBankTabCount() > 0. Bank tabs are perks bought with PurchasePerk.
- There is no cash withdraw or deposit; the cash screen only shows war coins.
- Closes on GuildBankerClose (shared with the guild bank).

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [GuildBankItem](../events/G.md#ev-guildbankitem) | traced (indirect) | ServerGuildBankInventoryCount |
| [GuildBankLog](../events/G.md#ev-guildbanklog) | traced (direct) | ServerGuildEventLog |
| [GuildBankTab](../events/G.md#ev-guildbanktab) | inferred from naming | ServerGuildBankTabCount, ServerGuildBankTabRename, ServerGuildBankTabInventory |
| [GuildBankTabCount](../events/G.md#ev-guildbanktabcount) | traced (direct) | ServerGuildBankTabCount |
| [GuildBankTabRename](../events/G.md#ev-guildbanktabrename) | traced (direct) | ServerGuildBankTabRename |
| [GuildBankerClose](../events/G.md#ev-guildbankerclose) | client (NPC interaction) | NPC interaction: GuildBank close |
| [GuildInfluenceAndMoney](../events/G.md#ev-guildinfluenceandmoney) | inferred from naming | ServerGuildInfluenceAndMoney |
| [GuildRankChange](../events/G.md#ev-guildrankchange) | traced (direct) | ServerGuildRankChange |
| [PlayerCurrencyChanged](../events/P.md#ev-playercurrencychanged) | unknown |  |
| [WarPartyBankerOpen](../events/W.md#ev-warpartybankeropen) | client (NPC interaction) | NPC interaction: WarPartyBank open |
| [WindowManagementReady](../events/W.md#ev-windowmanagementready) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[WindowManagementAdd](../events/W.md#ev-windowmanagementadd), [WindowManagementRegister](../events/W.md#ev-windowmanagementregister)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [BeginDragDrop](../libraries/Apollo.md#fn-begindragdrop) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 22 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 4 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 11 |  |
| [Apollo](../libraries/Apollo.md) | [StringLength](../libraries/Apollo.md#fn-stringlength) | 4 |  |
| [Button](../libraries/Button.md) | [AttachWindow](../libraries/Button.md#m-attachwindow) | 2 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 2 |  |
| [CashWindow](../libraries/CashWindow.md) | [SetMoneySystem](../libraries/CashWindow.md#m-setmoneysystem) | 1 |  |
| [EditBox](../libraries/EditBox.md) | [SetSel](../libraries/EditBox.md#m-setsel) | 1 |  |
| [Global](../libraries/Global.md) | [Event_CancelWarpartyBank](../libraries/Global.md#fn-event-cancelwarpartybank) | 1 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 2 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 7 |  |
| [GuildLib](../libraries/GuildLib.md) | [GetGuilds](../libraries/GuildLib.md#fn-getguilds) | 1 |  |
| [Item](../libraries/Item.md) | [GetEquippedItemForItemType](../libraries/Item.md#fn-getequippeditemforitemtype) | 1 |  |
| [Item](../libraries/Item.md) | [GetStackCount](../libraries/Item.md#fn-getstackcount) | 1 |  |
| [Tooltip](../libraries/Tooltip.md) | [GetItemTooltipForm](../libraries/Tooltip.md#fn-getitemtooltipform) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenTiles](../libraries/Window.md#m-arrangechildrentiles) | 2 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 1 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 3 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 2 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 8 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 100 |  |
| [Window](../libraries/Window.md) | [FindChildByUserData](../libraries/Window.md#m-findchildbyuserdata) | 3 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 2 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 42 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 2 |  |
| [Window](../libraries/Window.md) | [GetParent](../libraries/Window.md#m-getparent) | 1 |  |
| [Window](../libraries/Window.md) | [GetText](../libraries/Window.md#m-gettext) | 2 |  |
| [Window](../libraries/Window.md) | [IsEnabled](../libraries/Window.md#m-isenabled) | 2 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 1 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 19 |  |
| [Window](../libraries/Window.md) | [IsVisible](../libraries/Window.md#m-isvisible) | 2 |  |
| [Window](../libraries/Window.md) | [RecalculateContentExtents](../libraries/Window.md#m-recalculatecontentextents) | 1 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 18 |  |
| [Window](../libraries/Window.md) | [SetFocus](../libraries/Window.md#m-setfocus) | 2 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 9 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 9 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 1 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 18 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonSignal` (7), `ButtonUncheck` (2), `ButtonCheck` (2), `WindowClosed` (1), `QueryDragDrop` (1), `DragDrop` (1), `QueryBeginDragDrop` (1), `MouseButtonDown` (1), `DragDropCancel` (1), `DragDropEnd` (1)
