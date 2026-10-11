# GuildBank

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Guild bank window (vault tabs, cash deposit/withdraw, tab management and perks, per-rank tab permissions, logs). Opened from the guild bank NPC.

*Files:* `GuildBank.lua`, `GuildBank.xml`, `toc.xml` · 1366 lines of Lua

## Server-driven state it needs

- GuildBankerOpen(unitBank) is fired by the client on interaction type 0x48 GuildBank. GuildBankerClose fires on ServerInteractionChange (traced).
- The player must be in a GuildType_Guild with a valid GetRanks()[GetMyRank()]. Otherwise the UI posts 'not in a guild' and calls Event_CancelGuildBank / Event_CancelWarpartyBank.
- Rank data must include arBankTab[nTab] {bVisible, bDeposit, idWithdrawLimit} plus bBankTabRename, bSpendInfluence and bBankTabLog. GuildLib.GetBankWithdrawLimits() provides the limit table.
- guild:OpenBankTab(n) -> GuildBankTab(guild, nTab) (inferred; ServerGuildBankTabInventory traces only to GuildResult). Item changes arrive as GuildBankItem (ServerGuildBankInventoryCount, traced at depth 2). ServerGuildBankTabRename -> GuildBankTabRename and ServerGuildBankWithdraw -> GuildBankWithdraw (traced).
- guild:GetMoney(), GetInfluence(), GetBankTabCount(), GetBankTabName(n), GetBankMoneyWithdrawnToday() and GetBankTabItemWithdrawnToday(). Updates arrive via GuildInfluenceAndMoney (not traced; the trace shows ServerGuildInfluenceAndMoney -> GuildWarCoinsChanged).

## Notable logic

- Checking a tab calls OpenBankTab, and the UI waits for GuildBankTab before drawing it. GetBankTab(nTab) reads the client cache only and never contacts the server. Unchecking a tab calls CloseBankTab().
- When bVisible is false for the player's rank on that tab, the UI shows MainBankNoVisibility instead of the items.
- Moving items: BeginBankItemTransfer(item, count) then EndBankItemTransfer(tab, slot). BeginBankItemTransfer returns nil for guild types without a bank. Right-click withdraw uses MoveBankItemToInventory(item).
- Cash uses DepositMoney(mon) and WithdrawMoney(mon), bounded by the player's GetMoneyTradeLimit and the rank money limits. Logs use RequestBankLogs, RequestMoneyLogs and RequestRepairLogs, which reply with GuildBankLog(guild, arLogs).
- Management covers RenameBankTab, SetBankTabPermissions, SetRankBankMoneyLimit(ToAll), SetRankBankRepairLimit(ToAll), and PurchasePerk for new bank tabs (GuildBankTabCount / GuildPerkUnlocked refresh the view).
- GuildRankChange redraws the permissions grid. GuildChange closes the window.

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [GuildBankItem](../events/G.md#ev-guildbankitem) | traced (indirect) | ServerGuildBankInventoryCount |
| [GuildBankLog](../events/G.md#ev-guildbanklog) | traced (direct) | ServerGuildEventLog |
| [GuildBankTab](../events/G.md#ev-guildbanktab) | inferred from naming | ServerGuildBankTabCount, ServerGuildBankTabRename, ServerGuildBankTabInventory |
| [GuildBankTabCount](../events/G.md#ev-guildbanktabcount) | traced (direct) | ServerGuildBankTabCount |
| [GuildBankTabRename](../events/G.md#ev-guildbanktabrename) | traced (direct) | ServerGuildBankTabRename |
| [GuildBankWithdraw](../events/G.md#ev-guildbankwithdraw) | traced (direct) | ServerGuildBankWithdraw |
| [GuildBankerClose](../events/G.md#ev-guildbankerclose) | client (NPC interaction) | NPC interaction: GuildBank close |
| [GuildBankerOpen](../events/G.md#ev-guildbankeropen) | client (NPC interaction) | NPC interaction: GuildBank open |
| [GuildChange](../events/G.md#ev-guildchange) | traced (direct) | ServerGuildRemove, ServerGuildJoin, ServerGuildInit |
| [GuildInfluenceAndMoney](../events/G.md#ev-guildinfluenceandmoney) | inferred from naming | ServerGuildInfluenceAndMoney |
| [GuildPerkUnlocked](../events/G.md#ev-guildperkunlocked) | traced (direct) | ServerGuildPerkUnlocked |
| [GuildRankChange](../events/G.md#ev-guildrankchange) | traced (direct) | ServerGuildRankChange |
| [MoneyTradeLimitChanged](../events/M.md#ev-moneytradelimitchanged) | unknown |  |
| [PlayerCurrencyChanged](../events/P.md#ev-playercurrencychanged) | unknown |  |
| [WindowManagementReady](../events/W.md#ev-windowmanagementready) | addon (Lua generic event) |  |

## Events it fires (Event_FireGenericEvent)

[GuildBank_ShowPersonalInventory](../events/G.md#ev-guildbank-showpersonalinventory), [WindowManagementAdd](../events/W.md#ev-windowmanagementadd), [WindowManagementRegister](../events/W.md#ev-windowmanagementregister)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [AccountItemLib](../libraries/AccountItemLib.md) | [GetPremiumSystem](../libraries/AccountItemLib.md#fn-getpremiumsystem) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [BeginDragDrop](../libraries/Apollo.md#fn-begindragdrop) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 57 |  |
| [Apollo](../libraries/Apollo.md) | [IsShiftKeyDown](../libraries/Apollo.md#fn-isshiftkeydown) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 6 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 15 |  |
| [Apollo](../libraries/Apollo.md) | [StringLength](../libraries/Apollo.md#fn-stringlength) | 7 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 2 |  |
| [ApolloTimer](../libraries/ApolloTimer.md) | [Create](../libraries/ApolloTimer.md#fn-create) | 1 |  |
| [Button](../libraries/Button.md) | [AttachWindow](../libraries/Button.md#m-attachwindow) | 5 |  |
| [Button](../libraries/Button.md) | [IsChecked](../libraries/Button.md#m-ischecked) | 2 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 12 |  |
| [CashWindow](../libraries/CashWindow.md) | [SetAmountLimit](../libraries/CashWindow.md#m-setamountlimit) | 3 |  |
| [ChatSystemLib](../libraries/ChatSystemLib.md) | [PostOnChannel](../libraries/ChatSystemLib.md#fn-postonchannel) | 1 |  |
| [EditBox](../libraries/EditBox.md) | [SetSel](../libraries/EditBox.md#m-setsel) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetMoneyTradeLimit](../libraries/GameLib.md#fn-getmoneytradelimit) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerCurrency](../libraries/GameLib.md#fn-getplayercurrency) | 2 |  |
| [GameLib](../libraries/GameLib.md) | [IsTextValid](../libraries/GameLib.md#fn-istextvalid) | 1 |  |
| [Global](../libraries/Global.md) | [Event_CancelGuildBank](../libraries/Global.md#fn-event-cancelguildbank) | 2 |  |
| [Global](../libraries/Global.md) | [Event_CancelWarpartyBank](../libraries/Global.md#fn-event-cancelwarpartybank) | 2 |  |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 3 |  |
| [Global](../libraries/Global.md) | [String_GetWeaselString](../libraries/Global.md#fn-string-getweaselstring) | 18 |  |
| [GuildLib](../libraries/GuildLib.md) | [GetBankWithdrawLimits](../libraries/GuildLib.md#fn-getbankwithdrawlimits) | 1 |  |
| [GuildLib](../libraries/GuildLib.md) | [GetGuilds](../libraries/GuildLib.md#fn-getguilds) | 2 |  |
| [GuildTypeLib](../libraries/GuildTypeLib.md) | [SetRankBankMoneyLimitToAll](../libraries/GuildTypeLib.md#m-setrankbankmoneylimittoall) | 1 | ClientGuildOperation |
| [Item](../libraries/Item.md) | [GetEquippedItemForItemType](../libraries/Item.md#fn-getequippeditemforitemtype) | 1 |  |
| [Item](../libraries/Item.md) | [GetItemFromInventoryLoc](../libraries/Item.md#fn-getitemfrominventoryloc) | 1 |  |
| [Item](../libraries/Item.md) | [GetItemQuality](../libraries/Item.md#fn-getitemquality) | 2 |  |
| [Item](../libraries/Item.md) | [GetStackCount](../libraries/Item.md#fn-getstackcount) | 2 |  |
| [Item](../libraries/Item.md) | [IsAlwaysTradeable](../libraries/Item.md#m-isalwaystradeable) | 1 |  |
| [MLWindow](../libraries/MLWindow.md) | [SetDoc](../libraries/MLWindow.md#m-setdoc) | 1 |  |
| [Money](../libraries/Money.md) | [AppendToTooltip](../libraries/Money.md#m-appendtotooltip) | 3 |  |
| [Tooltip](../libraries/Tooltip.md) | [GetItemTooltipForm](../libraries/Tooltip.md#fn-getitemtooltipform) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenTiles](../libraries/Window.md#m-arrangechildrentiles) | 2 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 1 |  |
| [Window](../libraries/Window.md) | [Close](../libraries/Window.md#m-close) | 1 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 3 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 2 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 28 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 209 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 6 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 67 |  |
| [Window](../libraries/Window.md) | [GetHeight](../libraries/Window.md#m-getheight) | 1 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 8 |  |
| [Window](../libraries/Window.md) | [GetOriginalLocation](../libraries/Window.md#m-getoriginallocation) | 1 |  |
| [Window](../libraries/Window.md) | [GetParent](../libraries/Window.md#m-getparent) | 4 |  |
| [Window](../libraries/Window.md) | [GetSprite](../libraries/Window.md#m-getsprite) | 3 |  |
| [Window](../libraries/Window.md) | [GetText](../libraries/Window.md#m-gettext) | 2 |  |
| [Window](../libraries/Window.md) | [Invoke](../libraries/Window.md#m-invoke) | 1 |  |
| [Window](../libraries/Window.md) | [IsEnabled](../libraries/Window.md#m-isenabled) | 1 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 1 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 28 |  |
| [Window](../libraries/Window.md) | [IsVisible](../libraries/Window.md#m-isvisible) | 2 |  |
| [Window](../libraries/Window.md) | [RecalculateContentExtents](../libraries/Window.md#m-recalculatecontentextents) | 1 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 1 |  |
| [Window](../libraries/Window.md) | [SetBGColor](../libraries/Window.md#m-setbgcolor) | 4 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 34 |  |
| [Window](../libraries/Window.md) | [SetFocus](../libraries/Window.md#m-setfocus) | 2 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 11 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 27 |  |
| [Window](../libraries/Window.md) | [SetTooltip](../libraries/Window.md#m-settooltip) | 3 |  |
| [Window](../libraries/Window.md) | [SetTooltipDoc](../libraries/Window.md#m-settooltipdoc) | 1 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 44 |  |
| [WindowLocation](../libraries/WindowLocation.md) | [GetOffsets](../libraries/WindowLocation.md#m-getoffsets) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [AppendText](../libraries/XmlDoc.md#m-appendtext) | 9 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [new](../libraries/XmlDoc.md#fn-new) | 1 |  |

## Window events used in its forms

`ButtonCheck` (17), `ButtonUncheck` (17), `ButtonSignal` (17), `MouseEnter` (6), `AmountChanged` (3), `MouseExit` (2), `WindowClosed` (1), `ButtonDown` (1), `QueryDragDrop` (1), `DragDrop` (1), `QueryBeginDragDrop` (1), `MouseButtonDown` (1), `DragDropClear` (1), `DragDropCancel` (1), `DragDropEnd` (1), `EditBoxChanged` (1)
