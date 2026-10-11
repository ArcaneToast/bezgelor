# GridWindow

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* window control; inherits Window

*Flags:* Incomplete

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 0 | 40 | 6 | 0 | 368 | 18 |

## Methods

[AddRow](#m-addrow) · [DeleteAll](#m-deleteall) · [DeleteRow](#m-deleterow) · [DeleteRowsByData](#m-deleterowsbydata) · [EnableCell](#m-enablecell) · [EnableRow](#m-enablerow) · [EnsureCellVisible](#m-ensurecellvisible) · [GetColumnCount](#m-getcolumncount) · [GetCurrentColumn](#m-getcurrentcolumn) · [GetCurrentRow](#m-getcurrentrow) · [GetFocusColumn](#m-getfocuscolumn) · [GetFocusRow](#m-getfocusrow) · [GetRowCount](#m-getrowcount) · [HitTest](#m-hittest) · [IsCellSelected](#m-iscellselected) · [SelectCell](#m-selectcell) · [SelectCellByData](#m-selectcellbydata) · [SetColumnText](#m-setcolumntext) · [SetCellData](#m-setcelldata) · [SetCellIconOverlays](#m-setcelliconoverlays) · [SetCellDoc](#m-setcelldoc) · [SetCellImage](#m-setcellimage) · [SetCellText](#m-setcelltext) · [SetCurrentColumn](#m-setcurrentcolumn) · [SetCurrentRow](#m-setcurrentrow) · [SetCellLuaData](#m-setcellluadata) · [GetCellLuaData](#m-getcellluadata) · [GetSortColumn](#m-getsortcolumn) · [GetCellData](#m-getcelldata) · [GetCellText](#m-getcelltext) · [IsSortAscending](#m-issortascending) · [SetColumnWidth](#m-setcolumnwidth) · [SetCellImageColor](#m-setcellimagecolor) · [SetCellSortText](#m-setcellsorttext) · [SetCellBGBase](#m-setcellbgbase) · [SetSortColumn](#m-setsortcolumn) · [SetHeaderBGBase](#m-setheaderbgbase) · [GetColumnWidth](#m-getcolumnwidth) · [AddCol](#m-addcol) · [DeleteAllRowsAndColumns](#m-deleteallrowsandcolumns)

*Method usage counts attribute `obj:Method(...)` calls in addons to this type only when the method name is unique to it (or defined on the base `Window`), so counts for common names are omitted.*

## Events fired by this window control

| Event | Description | Trigger confidence | Server message / trigger |
|---|---|---|---|
| [GridSelChanging](../events/G.md#ev-gridselchanging) |  | unknown |  |
| [GridSelChange](../events/G.md#ev-gridselchange) |  | unknown |  |
| [GridDoubleClick](../events/G.md#ev-griddoubleclick) |  | unknown |  |
| [GridSort](../events/G.md#ev-gridsort) |  | unknown |  |
| [QueryBeginClickStick](../events/Q.md#ev-querybeginclickstick) |  | unknown |  |
| [QueryBeginDragDrop](../events/Q.md#ev-querybegindragdrop) |  | unknown |  |

## Method reference

<a id="m-addrow"></a>
### AddRow

`GridWindow:AddRow(strText, strImage?, newLuaData?)`

*Docs flags:* Incomplete

Adds a row to the caller. If newLuaData is set, this will push it on the stack and ref it as well.

| Parameter | Type | Description |
|---|---|---|
| `strText` | String |  |
| `strImage` | String |  (default: `''`) |
| `newLuaData` | LuaData |  (default: `LUA_NOREF`) |

*Used by shipped addons:* 37 call sites in 18 addons: [Housing](../addons/Housing.md) (6), [ErrorDialog](../addons/ErrorDialog.md) (4), [ArenaTeam](../addons/ArenaTeam.md) (3), [Warparty](../addons/Warparty.md) (3), `CombatFloaterConfig.lua` (3), `PlayerTicket/PlayerTicket.lua` (3), [Communities](../addons/Communities.md) (2), [ProtectedAddons/Options](../addons/ProtectedAddons-Options.md) (2), [Who](../addons/Who.md) (2), [Achievements](../addons/Achievements.md) (1), [Circles](../addons/Circles.md) (1), [GuildContentInfo](../addons/GuildContentInfo.md) (1) …and 6 more.

<a id="m-deleteall"></a>
### DeleteAll

`GridWindow:DeleteAll()`

*Docs flags:* Incomplete

Deletes all rows and resets the count, current selection, the focus, and the tooltip.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-deleterow"></a>
### DeleteRow

`GridWindow:DeleteRow(nRow)`

*Docs flags:* Incomplete

Deletes the row at iRow if found and updates the caller's rowMax.

| Parameter | Type | Description |
|---|---|---|
| `nRow` | UINT |  |

*Used by shipped addons:* 2 call sites in 2 addons: [PreGame/AccountServices](../addons/PreGame-AccountServices.md) (1), [Who](../addons/Who.md) (1).

<a id="m-deleterowsbydata"></a>
### DeleteRowsByData

`GridWindow:DeleteRowsByData(luaData)`

*Docs flags:* Incomplete

Deletes the row that lua_equals luaData if found and updates the caller's rowMax.

| Parameter | Type | Description |
|---|---|---|
| `luaData` | LuaData |  |

*Used by shipped addons:* 2 call sites in 2 addons: [Who](../addons/Who.md) (1), `CombatFloaterConfig.lua` (1).

<a id="m-enablecell"></a>
### EnableCell

`GridWindow:EnableCell(nRow, nCol, newEnable)`

*Docs flags:* Incomplete

Sets the enable of the caller's cell at iRow and iCol to newEnable.

| Parameter | Type | Description |
|---|---|---|
| `nRow` | Integer |  |
| `nCol` | Integer |  |
| `newEnable` | bool |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-enablerow"></a>
### EnableRow

`GridWindow:EnableRow(nRow, newEnable)`

*Docs flags:* Incomplete

Sets all enable of all the caller's cell at iRow to newEnable.

| Parameter | Type | Description |
|---|---|---|
| `nRow` | Integer |  |
| `newEnable` | bool |  |

*Used by shipped addons:* 8 call sites in 3 addons: [Housing](../addons/Housing.md) (4), [ArenaTeam](../addons/ArenaTeam.md) (2), [Warparty](../addons/Warparty.md) (2).

<a id="m-ensurecellvisible"></a>
### EnsureCellVisible

`GridWindow:EnsureCellVisible(nRow, nCol)`

*Docs flags:* Incomplete

Insures the right, left, bottom, and top of the caller's cell at iRow and iCol are visible in the clip area. Updates the HScrollPos and VScrollPos.

| Parameter | Type | Description |
|---|---|---|
| `nRow` | Integer |  |
| `nCol` | Integer |  |

*Used by shipped addons:* 5 call sites in 2 addons: [Housing](../addons/Housing.md) (4), [GuildContentRoster](../addons/GuildContentRoster.md) (1).

<a id="m-getcolumncount"></a>
### GetColumnCount

`GridWindow:GetColumnCount()`

*Docs flags:* Incomplete

Does a lua_pushinteger of the caller's column count as an integer.

*Used by shipped addons:* 1 call site in 1 addon: [PublicEventStats](../addons/PublicEventStats.md) (1).

<a id="m-getcurrentcolumn"></a>
### GetCurrentColumn

`GridWindow:GetCurrentColumn()`

*Docs flags:* Incomplete

Does a lua_pushinteger of the caller's current column as an integer, will do a lua_pushnil if the current column is -1.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getcurrentrow"></a>
### GetCurrentRow

`GridWindow:GetCurrentRow()`

*Docs flags:* Incomplete

Does a lua_pushinteger of the caller's current row as an integer, will do a lua_pushnil if the current row is -1.

*Used by shipped addons:* 43 call sites in 10 addons: [Housing](../addons/Housing.md) (22), [ErrorDialog](../addons/ErrorDialog.md) (5), [Warparty](../addons/Warparty.md) (4), `PlayerTicket/PlayerTicket.lua` (3), [ArenaTeam](../addons/ArenaTeam.md) (2), [Circles](../addons/Circles.md) (2), [Communities](../addons/Communities.md) (2), [GuildContentRoster](../addons/GuildContentRoster.md) (1), [PreGame/AccountServices](../addons/PreGame-AccountServices.md) (1), [Who](../addons/Who.md) (1).

<a id="m-getfocuscolumn"></a>
### GetFocusColumn

`GridWindow:GetFocusColumn()`

*Docs flags:* Incomplete

Does a lua_pushinteger of the caller's focus column as an integer, will do a lua_pushnil if the focus column is -1.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getfocusrow"></a>
### GetFocusRow

`GridWindow:GetFocusRow()`

*Docs flags:* Incomplete

Does a lua_pushinteger of the caller's focus row as an integer, will do a lua_pushnil if the focus row is -1.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getrowcount"></a>
### GetRowCount

`GridWindow:GetRowCount()`

*Docs flags:* Incomplete

Does a lua_pushinteger of the caller's row count as an integer.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-hittest"></a>
### HitTest

`GridWindow:HitTest(ptX, ptY)`

*Docs flags:* Incomplete

Determines if ptX and ptY are a validCell of the caller and determines the iRow and iCol if possible.

| Parameter | Type | Description |
|---|---|---|
| `ptX` | Integer |  |
| `ptY` | Integer |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-iscellselected"></a>
### IsCellSelected

`GridWindow:IsCellSelected(nRow, nCol)`

*Docs flags:* Incomplete

Does a lua_pushboolean if the caller's cell at iRow and iCol is selected.

| Parameter | Type | Description |
|---|---|---|
| `nRow` | Integer |  |
| `nCol` | Integer |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-selectcell"></a>
### SelectCell

`GridWindow:SelectCell(nRow, nCol)`

*Docs flags:* Incomplete

Selects the caller's cell at iRow and iCol.

| Parameter | Type | Description |
|---|---|---|
| `nRow` | Integer |  |
| `nCol` | Integer |  |

*Used by shipped addons:* 2 call sites in 1 addon: `CombatFloaterConfig.lua` (2).

<a id="m-selectcellbydata"></a>
### SelectCellByData

`GridWindow:SelectCellByData(bEqual, bFireEvent)`

*Docs flags:* Incomplete

Scans through the caller's cells trying to match bEqual. If a match is found and bFireEvent is true, the cell is selected.

| Parameter | Type | Description |
|---|---|---|
| `bEqual` | bool |  |
| `bFireEvent` | bool |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setcolumntext"></a>
### SetColumnText

`GridWindow:SetColumnText(nCol, strText)`

*Docs flags:* Incomplete

Sets the column text of the caller's cell at iCol to sText.

| Parameter | Type | Description |
|---|---|---|
| `nCol` | Integer |  |
| `strText` | String |  |

*Used by shipped addons:* 14 call sites in 3 addons: [Housing](../addons/Housing.md) (8), [PreGame/AccountServices](../addons/PreGame-AccountServices.md) (4), `PlayerTicket/PlayerTicket.lua` (2).

<a id="m-setcelldata"></a>
### SetCellData

`GridWindow:SetCellData(nRow, nCol, strText, strImage?, newLuaData?)`

*Docs flags:* Incomplete

Sets the data at the caller's cell at iRow and iCol to sText, sImage, and luaData. If newLuaData is set, this will push it on the stack and ref it as well.

| Parameter | Type | Description |
|---|---|---|
| `nRow` | Integer |  |
| `nCol` | Integer |  |
| `strText` | String |  |
| `strImage` | String |  (default: `''`) |
| `newLuaData` | LuaData |  (default: `LUA_NOREF`) |

*Used by shipped addons:* 4 call sites in 2 addons: [Housing](../addons/Housing.md) (3), `PlayerTicket/PlayerTicket.lua` (1).

<a id="m-setcelliconoverlays"></a>
### SetCellIconOverlays

`GridWindow:SetCellIconOverlays(nRow, nCol, strLeft?, strRight?)`

*Docs flags:* Incomplete

Sets the icon overlay at the caller's cell at iRow and iCol to strLeft and strRight.

| Parameter | Type | Description |
|---|---|---|
| `nRow` | Integer |  |
| `nCol` | Integer |  |
| `strLeft` | String |  (default: `''`) |
| `strRight` | String |  (default: `''`) |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setcelldoc"></a>
### SetCellDoc

`GridWindow:SetCellDoc(nRow, nCol, strText)`

*Docs flags:* Incomplete

Loads an xml document into buffer at sText, then sets the caller's cell at iRow and iCol to the document, creating a new one if not allocated.

| Parameter | Type | Description |
|---|---|---|
| `nRow` | Integer |  |
| `nCol` | Integer |  |
| `strText` | String |  |

*Used by shipped addons:* 41 call sites in 13 addons: [Circles](../addons/Circles.md) (7), [GuildContentRoster](../addons/GuildContentRoster.md) (7), [Communities](../addons/Communities.md) (6), [ArenaTeam](../addons/ArenaTeam.md) (3), [MarketplaceCREDD](../addons/MarketplaceCREDD.md) (3), [MarketplaceCommodity](../addons/MarketplaceCommodity.md) (3), [Warparty](../addons/Warparty.md) (3), [Achievements](../addons/Achievements.md) (2), [Housing](../addons/Housing.md) (2), [PublicEventStats](../addons/PublicEventStats.md) (2), [GuildContentInfo](../addons/GuildContentInfo.md) (1), [PreGame/AccountServices](../addons/PreGame-AccountServices.md) (1) …and 1 more.

<a id="m-setcellimage"></a>
### SetCellImage

`GridWindow:SetCellImage(nRow, nCol, strImage)`

*Docs flags:* Incomplete

Sets the cellimage of the caller's cell at iRow and iCol to sImage.

| Parameter | Type | Description |
|---|---|---|
| `nRow` | Integer |  |
| `nCol` | Integer |  |
| `strImage` | String |  |

*Used by shipped addons:* 17 call sites in 9 addons: [Who](../addons/Who.md) (4), [Housing](../addons/Housing.md) (3), [Achievements](../addons/Achievements.md) (2), [ArenaTeam](../addons/ArenaTeam.md) (2), [Warparty](../addons/Warparty.md) (2), [Circles](../addons/Circles.md) (1), [Communities](../addons/Communities.md) (1), [GuildContentRoster](../addons/GuildContentRoster.md) (1), [ProtectedAddons/Options](../addons/ProtectedAddons-Options.md) (1).

<a id="m-setcelltext"></a>
### SetCellText

`GridWindow:SetCellText(nRow, nCol, strText)`

*Docs flags:* Incomplete

Sets the celltext of the caller's cell at iRow and iCol to sText.

| Parameter | Type | Description |
|---|---|---|
| `nRow` | Integer |  |
| `nCol` | Integer |  |
| `strText` | String |  |

*Used by shipped addons:* 20 call sites in 3 addons: [ProtectedAddons/Options](../addons/ProtectedAddons-Options.md) (13), [Who](../addons/Who.md) (4), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (3).

<a id="m-setcurrentcolumn"></a>
### SetCurrentColumn

`GridWindow:SetCurrentColumn(nCol)`

*Docs flags:* Incomplete

Sets the selection to caller's column at iCol.

| Parameter | Type | Description |
|---|---|---|
| `nCol` | Integer |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setcurrentrow"></a>
### SetCurrentRow

`GridWindow:SetCurrentRow(nRow)`

*Docs flags:* Incomplete

Sets the selection to caller's column at iRow.

| Parameter | Type | Description |
|---|---|---|
| `nRow` | Integer |  |

*Used by shipped addons:* 50 call sites in 10 addons: [Housing](../addons/Housing.md) (30), [Circles](../addons/Circles.md) (3), [ErrorDialog](../addons/ErrorDialog.md) (3), [Warparty](../addons/Warparty.md) (3), `PlayerTicket/PlayerTicket.lua` (3), [Communities](../addons/Communities.md) (2), [GuildContentRoster](../addons/GuildContentRoster.md) (2), [PreGame/AccountServices](../addons/PreGame-AccountServices.md) (2), [ArenaTeam](../addons/ArenaTeam.md) (1), [ProtectedAddons/Options](../addons/ProtectedAddons-Options.md) (1).

<a id="m-setcellluadata"></a>
### SetCellLuaData

`GridWindow:SetCellLuaData()`

*Docs flags:* Incomplete

*Used by shipped addons:* 15 call sites in 9 addons: [Communities](../addons/Communities.md) (3), [Achievements](../addons/Achievements.md) (2), [Circles](../addons/Circles.md) (2), [GuildContentRoster](../addons/GuildContentRoster.md) (2), [ProtectedAddons/Options](../addons/ProtectedAddons-Options.md) (2), [ArenaTeam](../addons/ArenaTeam.md) (1), [PreGame/AccountServices](../addons/PreGame-AccountServices.md) (1), [Warparty](../addons/Warparty.md) (1), [Who](../addons/Who.md) (1).

<a id="m-getcellluadata"></a>
### GetCellLuaData

`GridWindow:GetCellLuaData()`

*Docs flags:* Incomplete

*Used by shipped addons:* 6 call sites in 5 addons: [Who](../addons/Who.md) (2), [Achievements](../addons/Achievements.md) (1), [Communities](../addons/Communities.md) (1), [PreGame/AccountServices](../addons/PreGame-AccountServices.md) (1), [PublicEventStats](../addons/PublicEventStats.md) (1).

<a id="m-getsortcolumn"></a>
### GetSortColumn

`GridWindow:GetSortColumn()`

*Docs flags:* Incomplete

*Used by shipped addons:* 8 call sites in 3 addons: [Who](../addons/Who.md) (4), [PublicEventStats](../addons/PublicEventStats.md) (3), [ProtectedAddons/Options](../addons/ProtectedAddons-Options.md) (1).

<a id="m-getcelldata"></a>
### GetCellData

`GridWindow:GetCellData()`

*Docs flags:* Incomplete

*Used by shipped addons:* 48 call sites in 11 addons: [Housing](../addons/Housing.md) (22), [ErrorDialog](../addons/ErrorDialog.md) (5), [ProtectedAddons/Options](../addons/ProtectedAddons-Options.md) (4), [Warparty](../addons/Warparty.md) (3), `PlayerTicket/PlayerTicket.lua` (3), [Circles](../addons/Circles.md) (2), [Communities](../addons/Communities.md) (2), [GuildContentRoster](../addons/GuildContentRoster.md) (2), [PreGame/AccountServices](../addons/PreGame-AccountServices.md) (2), [PublicEventStats](../addons/PublicEventStats.md) (2), [ArenaTeam](../addons/ArenaTeam.md) (1).

<a id="m-getcelltext"></a>
### GetCellText

`GridWindow:GetCellText()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 2 addons: [ErrorDialog](../addons/ErrorDialog.md) (1), [PreGame/AccountServices](../addons/PreGame-AccountServices.md) (1).

<a id="m-issortascending"></a>
### IsSortAscending

`GridWindow:IsSortAscending()`

*Docs flags:* Incomplete

*Used by shipped addons:* 11 call sites in 5 addons: [Who](../addons/Who.md) (4), [PublicEventStats](../addons/PublicEventStats.md) (3), [Housing](../addons/Housing.md) (2), [ProtectedAddons/Options](../addons/ProtectedAddons-Options.md) (1), `PlayerTicket/PlayerTicket.lua` (1).

<a id="m-setcolumnwidth"></a>
### SetColumnWidth

`GridWindow:SetColumnWidth()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setcellimagecolor"></a>
### SetCellImageColor

`GridWindow:SetCellImageColor()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [ProtectedAddons/Options](../addons/ProtectedAddons-Options.md) (1).

<a id="m-setcellsorttext"></a>
### SetCellSortText

`GridWindow:SetCellSortText()`

*Docs flags:* Incomplete

*Used by shipped addons:* 15 call sites in 6 addons: [PublicEventStats](../addons/PublicEventStats.md) (4), [Who](../addons/Who.md) (4), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (3), [Housing](../addons/Housing.md) (2), [PreGame/AccountServices](../addons/PreGame-AccountServices.md) (1), [ProtectedAddons/Options](../addons/ProtectedAddons-Options.md) (1).

<a id="m-setcellbgbase"></a>
### SetCellBGBase

`GridWindow:SetCellBGBase()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setsortcolumn"></a>
### SetSortColumn

`GridWindow:SetSortColumn()`

*Docs flags:* Incomplete

*Used by shipped addons:* 14 call sites in 6 addons: [Who](../addons/Who.md) (4), [Housing](../addons/Housing.md) (3), [PublicEventStats](../addons/PublicEventStats.md) (3), [ProtectedAddons/Options](../addons/ProtectedAddons-Options.md) (2), [PreGame/AccountServices](../addons/PreGame-AccountServices.md) (1), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (1).

<a id="m-setheaderbgbase"></a>
### SetHeaderBGBase

`GridWindow:SetHeaderBGBase()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getcolumnwidth"></a>
### GetColumnWidth

`GridWindow:GetColumnWidth()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-addcol"></a>
### AddCol

`GridWindow:AddCol()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [PublicEventStats](../addons/PublicEventStats.md) (1).

<a id="m-deleteallrowsandcolumns"></a>
### DeleteAllRowsAndColumns

`GridWindow:DeleteAllRowsAndColumns()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [PublicEventStats](../addons/PublicEventStats.md) (1).

## Event reference

Full entries (registering addons, server trace) are in [events.md](../events.md).

<a id="ev-gridselchanging"></a>
### GridSelChanging

- `iRow` *Integer* 
- `iCol` *Integer* 
- `iCurrRow` *Integer* 
- `iCurrCol` *Integer* 
- `bAllowChange` *Boolean* 

[Full entry →](../events/G.md#ev-gridselchanging)

<a id="ev-gridselchange"></a>
### GridSelChange

- `iRow` *Integer* 
- `iCol` *Integer* 

[Full entry →](../events/G.md#ev-gridselchange)

<a id="ev-griddoubleclick"></a>
### GridDoubleClick

- `iRow` *Integer* 
- `iCol` *Integer* 

[Full entry →](../events/G.md#ev-griddoubleclick)

<a id="ev-gridsort"></a>
### GridSort

- `iCol` *Integer* 

[Full entry →](../events/G.md#ev-gridsort)

<a id="ev-querybeginclickstick"></a>
### QueryBeginClickStick


[Full entry →](../events/Q.md#ev-querybeginclickstick)

<a id="ev-querybegindragdrop"></a>
### QueryBeginDragDrop


[Full entry →](../events/Q.md#ev-querybegindragdrop)
