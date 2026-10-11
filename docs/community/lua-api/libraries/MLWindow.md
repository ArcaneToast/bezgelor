# MLWindow

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* window control; inherits Window

*Flags:* Incomplete

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 0 | 8 | 1 | 0 | 449 | 59 |

## Methods

[GetContentSize](#m-getcontentsize) · [SetAML](#m-setaml) · [SetDoc](#m-setdoc) · [SetHeightToContentHeight](#m-setheighttocontentheight) · [BeginDoogie](#m-begindoogie) · [PauseDoogie](#m-pausedoogie) · [StopDoogie](#m-stopdoogie) · [IsReadyToDraw](#m-isreadytodraw)

*Method usage counts attribute `obj:Method(...)` calls in addons to this type only when the method name is unique to it (or defined on the base `Window`), so counts for common names are omitted.*

## Events fired by this window control

| Event | Description | Trigger confidence | Server message / trigger |
|---|---|---|---|
| [MLNodeClick](../events/M.md#ev-mlnodeclick) |  | unknown |  |

## Method reference

<a id="m-getcontentsize"></a>
### GetContentSize

`MLWindow:GetContentSize()`

*Docs flags:* Incomplete

Does lua_pushintegers of the caller's size.x and size.y as integers.

*Used by shipped addons:* 6 call sites in 3 addons: [Challenges](../addons/Challenges.md) (3), [PrimalMatrix](../addons/PrimalMatrix.md) (2), [CommDisplay](../addons/CommDisplay.md) (1).

<a id="m-setaml"></a>
### SetAML

`MLWindow:SetAML(strAMLString)`

*Docs flags:* Incomplete

Sets the caller's m_doc's text to a UTF8ToUCS2 conversion of sAMLString.

| Parameter | Type | Description |
|---|---|---|
| `strAMLString` | String |  |

*Used by shipped addons:* 222 call sites in 53 addons: [ToolTips](../addons/ToolTips.md) (35), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (18), [QuestLog](../addons/QuestLog.md) (17), [PreGame/Character](../addons/PreGame-Character.md) (14), [PreGame/CharacterSelection](../addons/PreGame-CharacterSelection.md) (12), [Housing](../addons/Housing.md) (11), [Challenges](../addons/Challenges.md) (7), [Costumes](../addons/Costumes.md) (7), [GalacticArchive](../addons/GalacticArchive.md) (6), [PathTracker](../addons/PathTracker.md) (6), [PubliceventTracker](../addons/PubliceventTracker.md) (6), [QuestTracker](../addons/QuestTracker.md) (6) …and 41 more.

<a id="m-setdoc"></a>
### SetDoc

`MLWindow:SetDoc(pDoc)`

*Docs flags:* Incomplete

Sets the caller's m_doc's doc to pDoc and parses the doc.

| Parameter | Type | Description |
|---|---|---|
| `pDoc` | XmlDocumentRef |  |

*Used by shipped addons:* 9 call sites in 3 addons: [ToolTips](../addons/ToolTips.md) (7), [ChatLog](../addons/ChatLog.md) (1), [GuildBank](../addons/GuildBank.md) (1).

<a id="m-setheighttocontentheight"></a>
### SetHeightToContentHeight

`MLWindow:SetHeightToContentHeight(nBuffer)`

*Docs flags:* Incomplete

Sets the caller's height size to iBuffer. Does lua_pushintegers of the caller's size.x and size.y as integers.

| Parameter | Type | Description |
|---|---|---|
| `nBuffer` | INT32 |  |

*Used by shipped addons:* 210 call sites in 53 addons: [ToolTips](../addons/ToolTips.md) (56), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (19), [PreGame/Character](../addons/PreGame-Character.md) (14), [Housing](../addons/Housing.md) (13), [QuestLog](../addons/QuestLog.md) (11), [WelcomeWindow](../addons/WelcomeWindow.md) (8), [GalacticArchive](../addons/GalacticArchive.md) (6), [Challenges](../addons/Challenges.md) (4), [Dialog](../addons/Dialog.md) (4), [MatchMaker](../addons/MatchMaker.md) (4), [QuestTracker](../addons/QuestTracker.md) (4), [Tutorial](../addons/Tutorial.md) (4) …and 41 more.

<a id="m-begindoogie"></a>
### BeginDoogie

`MLWindow:BeginDoogie(fRate?)`

*Docs flags:* Incomplete

Starts printing text character by character at a rate of fRate.

| Parameter | Type | Description |
|---|---|---|
| `fRate` | Float |  (default: `50.f`) |

*Used by shipped addons:* 2 call sites in 2 addons: [CSI](../addons/CSI.md) (1), [StoryPanel](../addons/StoryPanel.md) (1).

<a id="m-pausedoogie"></a>
### PauseDoogie

`MLWindow:PauseDoogie(bPauseDoogie)`

*Docs flags:* Incomplete

Pauses a character by character text printing animation if bPauseDoogie is true.

| Parameter | Type | Description |
|---|---|---|
| `bPauseDoogie` | Bool |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-stopdoogie"></a>
### StopDoogie

`MLWindow:StopDoogie()`

*Docs flags:* Incomplete

Stops a character by character text printing animation.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-isreadytodraw"></a>
### IsReadyToDraw

`MLWindow:IsReadyToDraw()`

*Docs flags:* Incomplete

Does a lua_pushboolean if there is a wait for load as a boolean.

*Used by shipped addons:* not called by any shipped addon.

## Event reference

Full entries (registering addons, server trace) are in [events.md](../events.md).

<a id="ev-mlnodeclick"></a>
### MLNodeClick


[Full entry →](../events/M.md#ev-mlnodeclick)
