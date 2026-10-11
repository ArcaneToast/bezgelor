# Button

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* window control; inherits Window

*Flags:* Incomplete

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 0 | 14 | 8 | 0 | 1762 | 106 |

## Methods

[ChangeArt](#m-changeart) · [GetContentType](#m-getcontenttype) · [SetContentType](#m-setcontenttype) · [GetContentId](#m-getcontentid) · [SetContentId](#m-setcontentid) · [SetCheck](#m-setcheck) · [IsChecked](#m-ischecked) · [SetNormalTextColor](#m-setnormaltextcolor) · [SetPressedTextColor](#m-setpressedtextcolor) · [SetFlybyTextColor](#m-setflybytextcolor) · [SetPressedFlybyTextColor](#m-setpressedflybytextcolor) · [SetDisabledTextColor](#m-setdisabledtextcolor) · [AttachWindow](#m-attachwindow) · [SetInnerMargin](#m-setinnermargin)

*Method usage counts attribute `obj:Method(...)` calls in addons to this type only when the method name is unique to it (or defined on the base `Window`), so counts for common names are omitted.*

## Events fired by this window control

| Event | Description | Trigger confidence | Server message / trigger |
|---|---|---|---|
| [ButtonDown](../events/B.md#ev-buttondown) |  | unknown |  |
| [ButtonUp](../events/B.md#ev-buttonup) |  | unknown |  |
| [ButtonUpCancel](../events/B.md#ev-buttonupcancel) |  | unknown |  |
| [ButtonUncheck](../events/B.md#ev-buttonuncheck) |  | unknown |  |
| [ButtonHoldBegin](../events/B.md#ev-buttonholdbegin) |  | unknown |  |
| [ButtonCheck](../events/B.md#ev-buttoncheck) |  | unknown |  |
| [ButtonSignal](../events/B.md#ev-buttonsignal) |  | unknown |  |
| [QueryBeginDragDrop](../events/Q.md#ev-querybegindragdrop) |  | unknown |  |

## Method reference

<a id="m-changeart"></a>
### ChangeArt

`Button:ChangeArt(strButtonBase)`

*Docs flags:* Incomplete

Updates the art of the button. The art is updated if a button is passed. The button's string is also updated with the passed parameter.

| Parameter | Type | Description |
|---|---|---|
| `strButtonBase` | Varies - String or Button |  |

*Used by shipped addons:* 50 call sites in 17 addons: [Contracts](../addons/Contracts.md) (11), [PreGame/Character](../addons/PreGame-Character.md) (7), [Costumes](../addons/Costumes.md) (4), [AbilityAMPs](../addons/AbilityAMPs.md) (3), [Achievements](../addons/Achievements.md) (3), [BuildMap](../addons/BuildMap.md) (3), [Crafting](../addons/Crafting.md) (3), [WelcomeWindow](../addons/WelcomeWindow.md) (3), [XPBar](../addons/XPBar.md) (3), [MatchMaker](../addons/MatchMaker.md) (2), [PubliceventTracker](../addons/PubliceventTracker.md) (2), [Collectables](../addons/Collectables.md) (1) …and 5 more.

<a id="m-getcontenttype"></a>
### GetContentType

`Button:GetContentType()`

*Docs flags:* Incomplete

Does a lua_pushwstring of the caller's content type as a string.

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setcontenttype"></a>
### SetContentType

`Button:SetContentType(strContentType)`

*Docs flags:* Incomplete

Sets the caller's content type to sContentType.

| Parameter | Type | Description |
|---|---|---|
| `strContentType` | String |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-getcontentid"></a>
### GetContentId

`Button:GetContentId()`

*Docs flags:* Incomplete

Does a lua_pushinteger of the caller's content Id as an integer.

*Used by shipped addons:* 1 call site in 1 addon: [Keybinding](../addons/Keybinding.md) (1).

<a id="m-setcontentid"></a>
### SetContentId

`Button:SetContentId(nContentId)`

*Docs flags:* Incomplete

Sets the caller's content id to uContentId.

| Parameter | Type | Description |
|---|---|---|
| `nContentId` | Integer |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setcheck"></a>
### SetCheck

`Button:SetCheck(bCheck)`

*Docs flags:* Incomplete

Sets the caller's check to bCheck.

| Parameter | Type | Description |
|---|---|---|
| `bCheck` | Bool |  |

*Used by shipped addons:* 969 call sites in 96 addons: [PreGame/Character](../addons/PreGame-Character.md) (71), [ProtectedAddons/Options](../addons/ProtectedAddons-Options.md) (59), [MatchMaker](../addons/MatchMaker.md) (57), [Housing](../addons/Housing.md) (56), [ChatLog](../addons/ChatLog.md) (36), [ProtectedAddons/Storefront](../addons/ProtectedAddons-Storefront.md) (36), [FriendsList](../addons/FriendsList.md) (31), [Achievements](../addons/Achievements.md) (24), [Challenges](../addons/Challenges.md) (23), [Tradeskills](../addons/Tradeskills.md) (22), [Costumes](../addons/Costumes.md) (21), [Contracts](../addons/Contracts.md) (20) …and 84 more.

<a id="m-ischecked"></a>
### IsChecked

`Button:IsChecked()`

*Docs flags:* Incomplete

Does a lua_pushboolean of the caller's IsChecked as a boolean.

*Used by shipped addons:* 566 call sites in 73 addons: [Vendor](../addons/Vendor.md) (45), [MarketplaceCommodity](../addons/MarketplaceCommodity.md) (43), [Housing](../addons/Housing.md) (38), [PreGame/Character](../addons/PreGame-Character.md) (27), [MatchMaker](../addons/MatchMaker.md) (26), [Challenges](../addons/Challenges.md) (25), [ProtectedAddons/Options](../addons/ProtectedAddons-Options.md) (22), [FriendsList](../addons/FriendsList.md) (16), [Circles](../addons/Circles.md) (14), [Tradeskills](../addons/Tradeskills.md) (14), [Communities](../addons/Communities.md) (13), [OptionsInterface](../addons/OptionsInterface.md) (13) …and 61 more.

<a id="m-setnormaltextcolor"></a>
### SetNormalTextColor

`Button:SetNormalTextColor(clr)`

*Docs flags:* Incomplete

Sets the caller's m_crStateText in the BS_Normal state to clr.

| Parameter | Type | Description |
|---|---|---|
| `clr` | CColor |  |

*Used by shipped addons:* 4 call sites in 3 addons: [Leaderboards](../addons/Leaderboards.md) (2), [Costumes](../addons/Costumes.md) (1), [MatchMaker](../addons/MatchMaker.md) (1).

<a id="m-setpressedtextcolor"></a>
### SetPressedTextColor

`Button:SetPressedTextColor(clr)`

*Docs flags:* Incomplete

Sets the caller's m_crStateText in the BS_Pressed state to clr.

| Parameter | Type | Description |
|---|---|---|
| `clr` | CColor |  |

*Used by shipped addons:* 1 call site in 1 addon: [MatchMaker](../addons/MatchMaker.md) (1).

<a id="m-setflybytextcolor"></a>
### SetFlybyTextColor

`Button:SetFlybyTextColor(clr)`

*Docs flags:* Incomplete

Sets the caller's m_crStateText in the BS_Flyby state to clr.

| Parameter | Type | Description |
|---|---|---|
| `clr` | CColor |  |

*Used by shipped addons:* 1 call site in 1 addon: [MatchMaker](../addons/MatchMaker.md) (1).

<a id="m-setpressedflybytextcolor"></a>
### SetPressedFlybyTextColor

`Button:SetPressedFlybyTextColor(clr)`

*Docs flags:* Incomplete

Sets the caller's m_crStateText in the BS_PressedFlyby state to clr.

| Parameter | Type | Description |
|---|---|---|
| `clr` | CColor |  |

*Used by shipped addons:* 1 call site in 1 addon: [MatchMaker](../addons/MatchMaker.md) (1).

<a id="m-setdisabledtextcolor"></a>
### SetDisabledTextColor

`Button:SetDisabledTextColor(clr)`

*Docs flags:* Incomplete

Sets the caller's m_crStateText in the BS_Disabled state to clr.

| Parameter | Type | Description |
|---|---|---|
| `clr` | CColor |  |

*Used by shipped addons:* 3 call sites in 2 addons: [Leaderboards](../addons/Leaderboards.md) (2), [MatchMaker](../addons/MatchMaker.md) (1).

<a id="m-attachwindow"></a>
### AttachWindow

`Button:AttachWindow()`

*Docs flags:* Incomplete

*Used by shipped addons:* 166 call sites in 60 addons: [Leaderboards](../addons/Leaderboards.md) (9), [Housing](../addons/Housing.md) (8), [MarketplaceAuction](../addons/MarketplaceAuction.md) (8), [PathScientistContent](../addons/PathScientistContent.md) (8), [PreGame/Character](../addons/PreGame-Character.md) (7), [FriendsList](../addons/FriendsList.md) (6), [ProtectedAddons/Options](../addons/ProtectedAddons-Options.md) (6), [Tradeskills](../addons/Tradeskills.md) (6), [Circles](../addons/Circles.md) (5), [Communities](../addons/Communities.md) (5), [ContextMenuPlayer](../addons/ContextMenuPlayer.md) (5), [GuildBank](../addons/GuildBank.md) (5) …and 48 more.

<a id="m-setinnermargin"></a>
### SetInnerMargin

`Button:SetInnerMargin()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

## Event reference

Full entries (registering addons, server trace) are in [events.md](../events.md).

<a id="ev-buttondown"></a>
### ButtonDown

- `eMouseButton` *EMouseButton* The mouse button being clicked.

[Full entry →](../events/B.md#ev-buttondown)

<a id="ev-buttonup"></a>
### ButtonUp

- `eMouseButton` *EMouseButton* The mouse button being clicked.

[Full entry →](../events/B.md#ev-buttonup)

<a id="ev-buttonupcancel"></a>
### ButtonUpCancel

- `eMouseButton` *EMouseButton* The mouse button being clicked.

[Full entry →](../events/B.md#ev-buttonupcancel)

<a id="ev-buttonuncheck"></a>
### ButtonUncheck

- `eMouseButton` *EMouseButton* The mouse button being clicked.

[Full entry →](../events/B.md#ev-buttonuncheck)

<a id="ev-buttonholdbegin"></a>
### ButtonHoldBegin

- `eMouseButton` *EMouseButton* The mouse button being clicked.

[Full entry →](../events/B.md#ev-buttonholdbegin)

<a id="ev-buttoncheck"></a>
### ButtonCheck

- `eMouseButton` *EMouseButton* The mouse button being clicked.

[Full entry →](../events/B.md#ev-buttoncheck)

<a id="ev-buttonsignal"></a>
### ButtonSignal

- `eMouseButton` *EMouseButton* The mouse button being clicked.

[Full entry →](../events/B.md#ev-buttonsignal)

<a id="ev-querybegindragdrop"></a>
### QueryBeginDragDrop


[Full entry →](../events/Q.md#ev-querybegindragdrop)
