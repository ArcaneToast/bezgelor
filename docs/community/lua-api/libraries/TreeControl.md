# TreeControl

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* window control; inherits Window

*Flags:* Incomplete

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 0 | 26 | 7 | 0 | 171 | 2 |

## Methods

[AddNode](#m-addnode) · [CollapseNode](#m-collapsenode) · [DeleteAll](#m-deleteall) · [DeleteChildren](#m-deletechildren) · [DeleteNode](#m-deletenode) · [ExpandNode](#m-expandnode) · [GetParentNode](#m-getparentnode) · [GetFirstChildNode](#m-getfirstchildnode) · [GetFirstVisibleNode](#m-getfirstvisiblenode) · [GetNextSibling](#m-getnextsibling) · [GetNextVisibleNode](#m-getnextvisiblenode) · [GetNodeText](#m-getnodetext) · [GetSelectedNode](#m-getselectednode) · [GetNodeData](#m-getnodedata) · [HitTest](#m-hittest) · [NodeHasChildren](#m-nodehaschildren) · [SelectNode](#m-selectnode) · [SetColumnWidth](#m-setcolumnwidth) · [SetMinimumNodeHeight](#m-setminimumnodeheight) · [SetNodeImage](#m-setnodeimage) · [SetNodeText](#m-setnodetext) · [SetNodeTextColor](#m-setnodetextcolor) · [GetColumnWidth](#m-getcolumnwidth) · [SetHeaderImage](#m-setheaderimage) · [SetHeaderText](#m-setheadertext) · [SetHeaderTextColor](#m-setheadertextcolor)

*Method usage counts attribute `obj:Method(...)` calls in addons to this type only when the method name is unique to it (or defined on the base `Window`), so counts for common names are omitted.*

## Events fired by this window control

| Event | Description | Trigger confidence | Server message / trigger |
|---|---|---|---|
| [TreeSelectionChanging](../events/T.md#ev-treeselectionchanging) |  | unknown |  |
| [TreeSelectionChanged](../events/T.md#ev-treeselectionchanged) |  | unknown |  |
| [TreeNodeCollapse](../events/T.md#ev-treenodecollapse) |  | unknown |  |
| [TreeNodeExpand](../events/T.md#ev-treenodeexpand) |  | unknown |  |
| [TreeDoubleClick](../events/T.md#ev-treedoubleclick) |  | unknown |  |
| [QueryBeginDragDrop](../events/Q.md#ev-querybegindragdrop) |  | unknown |  |
| [QueryBeginClickStick](../events/Q.md#ev-querybeginclickstick) |  | unknown |  |

## Method reference

<a id="m-addnode"></a>
### AddNode

`TreeControl:AddNode(hParentHandle, strText, strImage?, newLuaData?)`

*Docs flags:* Incomplete

Adds a node to the caller. If newLuaData is set, this will push it on the stack and ref it as well. Does a lua_pushinteger of the node's handle back on the stack as an integer.

| Parameter | Type | Description |
|---|---|---|
| `hParentHandle` | Handle |  |
| `strText` | String |  |
| `strImage` | String |  (default: `""`) |
| `newLuaData` | LuaData |  (default: `LUA_NOREF`) |

*Used by shipped addons:* 2 call sites in 1 addon: `CombatFloaterConfig.lua` (2).

<a id="m-collapsenode"></a>
### CollapseNode

`TreeControl:CollapseNode(hNodeHandle)`

*Docs flags:* Incomplete

Collapses the node in the caller corresponding to hNodeHandle.

| Parameter | Type | Description |
|---|---|---|
| `hNodeHandle` | Handle |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-deleteall"></a>
### DeleteAll

`TreeControl:DeleteAll()`

*Docs flags:* Incomplete

Deletes all of the caller's nodes.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-deletechildren"></a>
### DeleteChildren

`TreeControl:DeleteChildren(hNodeHandle)`

*Docs flags:* Incomplete

Deletes the children of the node corresponding to hNodeHandle.

| Parameter | Type | Description |
|---|---|---|
| `hNodeHandle` | Handle |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-deletenode"></a>
### DeleteNode

`TreeControl:DeleteNode(hNodeHandle)`

*Docs flags:* Incomplete

Deletes the node corresponding to hNodeHandle.

| Parameter | Type | Description |
|---|---|---|
| `hNodeHandle` | Handle |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-expandnode"></a>
### ExpandNode

`TreeControl:ExpandNode(hNodeHandle)`

*Docs flags:* Incomplete

Expands the node corresponding to hNodeHandle.

| Parameter | Type | Description |
|---|---|---|
| `hNodeHandle` | Handle |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getparentnode"></a>
### GetParentNode

`TreeControl:GetParentNode(hNodeHandle)`

*Docs flags:* Incomplete

Does a lua_pushinteger of the parent node's ID as an integer corresponding to hNodeHandle.

| Parameter | Type | Description |
|---|---|---|
| `hNodeHandle` | Handle |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getfirstchildnode"></a>
### GetFirstChildNode

`TreeControl:GetFirstChildNode(hNodeHandle)`

*Docs flags:* Incomplete

Does a lua_pushinteger of the first child node's ID as an integer corresponding to hNodeHandle.

| Parameter | Type | Description |
|---|---|---|
| `hNodeHandle` | Handle |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getfirstvisiblenode"></a>
### GetFirstVisibleNode

`TreeControl:GetFirstVisibleNode(hNodeHandle)`

*Docs flags:* Incomplete

Does a lua_pushinteger of the first visible node's ID as an integer corresponding to hNodeHandle.

| Parameter | Type | Description |
|---|---|---|
| `hNodeHandle` | Handle |  |

*Used by shipped addons:* 1 call site in 1 addon: `CombatFloaterConfig.lua` (1).

<a id="m-getnextsibling"></a>
### GetNextSibling

`TreeControl:GetNextSibling(hNodeHandle)`

*Docs flags:* Incomplete

Does a lua_pushinteger of the next sibling node's ID as an integer corresponding to hNodeHandle.

| Parameter | Type | Description |
|---|---|---|
| `hNodeHandle` | Handle |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getnextvisiblenode"></a>
### GetNextVisibleNode

`TreeControl:GetNextVisibleNode(hNodeHandle)`

*Docs flags:* Incomplete

Does a lua_pushinteger of the next visible node's ID as an integer corresponding to hNodeHandle.

| Parameter | Type | Description |
|---|---|---|
| `hNodeHandle` | Handle |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getnodetext"></a>
### GetNodeText

`TreeControl:GetNodeText(hNodeHandle)`

*Docs flags:* Incomplete

Does a lua_pushstring of the node's text corresponding to hNodeHandle.

| Parameter | Type | Description |
|---|---|---|
| `hNodeHandle` | Handle |  |

*Used by shipped addons:* 1 call site in 1 addon: [HoustonSprEd](../addons/HoustonSprEd.md) (1).

<a id="m-getselectednode"></a>
### GetSelectedNode

`TreeControl:GetSelectedNode()`

*Docs flags:* Incomplete

Does a lua_pushinteger of the node's ID of the selected node.

*Used by shipped addons:* 82 call sites in 1 addon: `CombatFloaterConfig.lua` (82).

<a id="m-getnodedata"></a>
### GetNodeData

`TreeControl:GetNodeData(hNodeHandle)`

*Docs flags:* Incomplete

Does a lua_rawgeti of the node's data corresponding to hNodeHandle.

| Parameter | Type | Description |
|---|---|---|
| `hNodeHandle` | Handle |  |

*Used by shipped addons:* 84 call sites in 1 addon: `CombatFloaterConfig.lua` (84).

<a id="m-hittest"></a>
### HitTest

`TreeControl:HitTest(nXpos, nYpos)`

*Docs flags:* Incomplete

Does a lua_pushinteger of the node's ID at iXpos and iYpos as an integer. Does a lua_pushboolean of the test's result if a button was hit as a boolean.

| Parameter | Type | Description |
|---|---|---|
| `nXpos` | Integer |  |
| `nYpos` | Integer |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-nodehaschildren"></a>
### NodeHasChildren

`TreeControl:NodeHasChildren()`

*Docs flags:* Incomplete

Does a lua_pushboolean of the node's HasChildren corresponding to hNodeHandle. Paramaters: hNodeHandle: Integer

*Used by shipped addons:* not called by any shipped addon.

<a id="m-selectnode"></a>
### SelectNode

`TreeControl:SelectNode(hNodeHandle?)`

*Docs flags:* Incomplete

Selects the node corresponding to hNodeHandle.

| Parameter | Type | Description |
|---|---|---|
| `hNodeHandle` | Handle |  (default: `0`) |

*Used by shipped addons:* 1 call site in 1 addon: `CombatFloaterConfig.lua` (1).

<a id="m-setcolumnwidth"></a>
### SetColumnWidth

`TreeControl:SetColumnWidth(nCol, nWidth)`

*Docs flags:* Incomplete

Sets the caller's nWidth of the column corresponding to iCol.

| Parameter | Type | Description |
|---|---|---|
| `nCol` | Integer |  |
| `nWidth` | Integer |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setminimumnodeheight"></a>
### SetMinimumNodeHeight

`TreeControl:SetMinimumNodeHeight(hNodeHandle, nMinHeight)`

*Docs flags:* Incomplete

Sets the MinimumNodeHeight to iMinHeight of the node corresponding to hNodeHandle.

| Parameter | Type | Description |
|---|---|---|
| `hNodeHandle` | Handle |  |
| `nMinHeight` | Handle |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setnodeimage"></a>
### SetNodeImage

`TreeControl:SetNodeImage(hNodeHandle, strText)`

*Docs flags:* Incomplete

Sets the Image to sText of the node corresponding to hNodeHandle.

| Parameter | Type | Description |
|---|---|---|
| `hNodeHandle` | Handle |  |
| `strText` | String |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setnodetext"></a>
### SetNodeText

`TreeControl:SetNodeText(hNodeHandle, strText)`

*Docs flags:* Incomplete

Sets the Text to sText of the node corresponding to hNodeHandle.

| Parameter | Type | Description |
|---|---|---|
| `hNodeHandle` | Handle |  |
| `strText` | String |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setnodetextcolor"></a>
### SetNodeTextColor

`TreeControl:SetNodeTextColor(hNodeHandle, clr)`

*Docs flags:* Incomplete

Sets the color to clr of the node corresponding to hNodeHandle.

| Parameter | Type | Description |
|---|---|---|
| `hNodeHandle` | Handle |  |
| `clr` | CColor |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getcolumnwidth"></a>
### GetColumnWidth

`TreeControl:GetColumnWidth()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setheaderimage"></a>
### SetHeaderImage

`TreeControl:SetHeaderImage()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setheadertext"></a>
### SetHeaderText

`TreeControl:SetHeaderText()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setheadertextcolor"></a>
### SetHeaderTextColor

`TreeControl:SetHeaderTextColor()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

## Event reference

Full entries (registering addons, server trace) are in [events.md](../events.md).

<a id="ev-treeselectionchanging"></a>
### TreeSelectionChanging

- `hNode` *Handle* 
- `hSelected` *Handle* 
- `bAllowed` *Boolean* 

[Full entry →](../events/T.md#ev-treeselectionchanging)

<a id="ev-treeselectionchanged"></a>
### TreeSelectionChanged

- `hSelected` *Handle* 
- `hPrevSelected` *Handle* 

[Full entry →](../events/T.md#ev-treeselectionchanged)

<a id="ev-treenodecollapse"></a>
### TreeNodeCollapse

- `hNode` *Handle* 

[Full entry →](../events/T.md#ev-treenodecollapse)

<a id="ev-treenodeexpand"></a>
### TreeNodeExpand

- `hNode` *Handle* 

[Full entry →](../events/T.md#ev-treenodeexpand)

<a id="ev-treedoubleclick"></a>
### TreeDoubleClick

- `hNode` *Handle* 

[Full entry →](../events/T.md#ev-treedoubleclick)

<a id="ev-querybegindragdrop"></a>
### QueryBeginDragDrop


[Full entry →](../events/Q.md#ev-querybegindragdrop)

<a id="ev-querybeginclickstick"></a>
### QueryBeginClickStick


[Full entry →](../events/Q.md#ev-querybeginclickstick)
