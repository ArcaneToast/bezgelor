# MiniMapWindow

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* window control; inherits Window

*Flags:* Incomplete

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 0 | 25 | 0 | 0 | 11 | 1 |

## Methods

[AddObject](#m-addobject) · [AddUnit](#m-addunit) · [AddQuestIndicator](#m-addquestindicator) · [AddPathIndicator](#m-addpathindicator) · [ZoomIn](#m-zoomin) · [ZoomOut](#m-zoomout) · [GetObjectsAtPoint](#m-getobjectsatpoint) · [RemoveObject](#m-removeobject) · [RemoveUnit](#m-removeunit) · [ClientPointToWorldLoc](#m-clientpointtoworldloc) · [SetMapOrientation](#m-setmaporientation) · [AddLine](#m-addline) · [RemoveLine](#m-removeline) · [GetLineInfo](#m-getlineinfo) · [RemoveAllLines](#m-removealllines) · [CreateOverlayType](#m-createoverlaytype) · [RemoveAllObjects](#m-removeallobjects) · [SetZoomLevel](#m-setzoomlevel) · [GetZoomLevel](#m-getzoomlevel) · [RemoveObjectsByType](#m-removeobjectsbytype) · [RemoveObjectsByUserData](#m-removeobjectsbyuserdata) · [HideObjectsByType](#m-hideobjectsbytype) · [HideObjectsByUserData](#m-hideobjectsbyuserdata) · [ShowObjectsByType](#m-showobjectsbytype) · [ShowObjectsByUserData](#m-showobjectsbyuserdata)

*Method usage counts attribute `obj:Method(...)` calls in addons to this type only when the method name is unique to it (or defined on the base `Window`), so counts for common names are omitted.*

## Method reference

<a id="m-addobject"></a>
### AddObject

`MiniMapWindow:AddObject(eType, tLoc, strName, tInfo, tFlags, oUnit)`

*Docs flags:* Incomplete

Does a lua_pushinteger describing the result of the AddObject call.

| Parameter | Type | Description |
|---|---|---|
| `eType` | Integer |  |
| `tLoc` | Table | Contains the x, y, and z coordinates for the object to be placed Fields: `nX` Integer; `nY` Integer; `nZ` Integer |
| `strName` | String | The name of the object |
| `tInfo` | MMODisplayInfo | Determines what the object will look like on the minimap |
| `tFlags` | Table | A set of flags determining how the object should be drawn |
| `oUnit` | Object | The game object that is tied to the object on the minimap |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-addunit"></a>
### AddUnit

`MiniMapWindow:AddUnit(pUnit, iInfo, tCheckFlag)`

*Docs flags:* Incomplete

Does a lua_pushinteger describing the result of the AddUnit call.

| Parameter | Type | Description |
|---|---|---|
| `pUnit` | CUnit |  |
| `iInfo` | MMODisplayInfo |  |
| `tCheckFlag` | Table | Used immediately in a CheckFlag call |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-addquestindicator"></a>
### AddQuestIndicator

`MiniMapWindow:AddQuestIndicator(pQuest, strNum?, iInfo, tCheckFlag)`

*Docs flags:* Incomplete

| Parameter | Type | Description |
|---|---|---|
| `pQuest` | LuaQuest |  |
| `strNum` | String |  (default: `""`) |
| `iInfo` | MMODisplayInfo |  |
| `tCheckFlag` | Used immediate in a CheckFlag call |  |

*Used by shipped addons:* 2 call sites in 1 addon: [MiniMap](../addons/MiniMap.md) (2).

<a id="m-addpathindicator"></a>
### AddPathIndicator

`MiniMapWindow:AddPathIndicator()`

*Docs flags:* Incomplete

No implementation yet

*Used by shipped addons:* 1 call site in 1 addon: [MiniMap](../addons/MiniMap.md) (1).

<a id="m-zoomin"></a>
### ZoomIn

`MiniMapWindow:ZoomIn()`

*Docs flags:* Incomplete

Runs the caller's Zoom In method.

*Used by shipped addons:* 1 call site in 1 addon: [MiniMap](../addons/MiniMap.md) (1).

<a id="m-zoomout"></a>
### ZoomOut

`MiniMapWindow:ZoomOut()`

*Docs flags:* Incomplete

Runs the caller's Zoom Out method.

*Used by shipped addons:* 1 call site in 1 addon: [MiniMap](../addons/MiniMap.md) (1).

<a id="m-getobjectsatpoint"></a>
### GetObjectsAtPoint

`MiniMapWindow:GetObjectsAtPoint(nPointX, nPointY)`

*Docs flags:* Incomplete

Returns the results of PushObjectsAtPoint nPointX and nPointY.

| Parameter | Type | Description |
|---|---|---|
| `nPointX` | Integer |  |
| `nPointY` | Integer |  |

*Used by shipped addons:* 1 call site in 1 addon: [MiniMap](../addons/MiniMap.md) (1).

<a id="m-removeobject"></a>
### RemoveObject

`MiniMapWindow:RemoveObject(nObjectId)`

*Docs flags:* Incomplete

| Parameter | Type | Description |
|---|---|---|
| `nObjectId` | Integer |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-removeunit"></a>
### RemoveUnit

`MiniMapWindow:RemoveUnit(pUnitHandle)`

*Docs flags:* Incomplete

| Parameter | Type | Description |
|---|---|---|
| `pUnitHandle` | CUnitHandle |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-clientpointtoworldloc"></a>
### ClientPointToWorldLoc

`MiniMapWindow:ClientPointToWorldLoc(nPointX, nPointY)`

*Docs flags:* Incomplete

Does a lua_newtable with x, y, and z.

| Parameter | Type | Description |
|---|---|---|
| `nPointX` | Integer |  |
| `nPointY` | Integer |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setmaporientation"></a>
### SetMapOrientation

`MiniMapWindow:SetMapOrientation(nOrient)`

*Docs flags:* Incomplete

| Parameter | Type | Description |
|---|---|---|
| `nOrient` | EMiniMapOrientation |  |

*Used by shipped addons:* 3 call sites in 1 addon: [MiniMap](../addons/MiniMap.md) (3).

<a id="m-addline"></a>
### AddLine

`MiniMapWindow:AddLine()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-removeline"></a>
### RemoveLine

`MiniMapWindow:RemoveLine()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getlineinfo"></a>
### GetLineInfo

`MiniMapWindow:GetLineInfo()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-removealllines"></a>
### RemoveAllLines

`MiniMapWindow:RemoveAllLines()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-createoverlaytype"></a>
### CreateOverlayType

`MiniMapWindow:CreateOverlayType()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-removeallobjects"></a>
### RemoveAllObjects

`MiniMapWindow:RemoveAllObjects()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setzoomlevel"></a>
### SetZoomLevel

`MiniMapWindow:SetZoomLevel()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [MiniMap](../addons/MiniMap.md) (1).

<a id="m-getzoomlevel"></a>
### GetZoomLevel

`MiniMapWindow:GetZoomLevel()`

*Docs flags:* Incomplete

*Used by shipped addons:* 1 call site in 1 addon: [MiniMap](../addons/MiniMap.md) (1).

<a id="m-removeobjectsbytype"></a>
### RemoveObjectsByType

`MiniMapWindow:RemoveObjectsByType()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-removeobjectsbyuserdata"></a>
### RemoveObjectsByUserData

`MiniMapWindow:RemoveObjectsByUserData()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-hideobjectsbytype"></a>
### HideObjectsByType

`MiniMapWindow:HideObjectsByType()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-hideobjectsbyuserdata"></a>
### HideObjectsByUserData

`MiniMapWindow:HideObjectsByUserData()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-showobjectsbytype"></a>
### ShowObjectsByType

`MiniMapWindow:ShowObjectsByType()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-showobjectsbyuserdata"></a>
### ShowObjectsByUserData

`MiniMapWindow:ShowObjectsByUserData()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.
