# TabWindow

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* window control; inherits Window

*Flags:* Incomplete

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 0 | 6 | 0 | 0 | 12 | 2 |

## Methods

[AttachTab](#m-attachtab) · [Detach](#m-detach) · [IsLocked](#m-islocked) · [Lock](#m-lock) · [IsAttached](#m-isattached) · [IsAttachedToTab](#m-isattachedtotab)

*Method usage counts attribute `obj:Method(...)` calls in addons to this type only when the method name is unique to it (or defined on the base `Window`), so counts for common names are omitted.*

## Method reference

<a id="m-attachtab"></a>
### AttachTab

`TabWindow:AttachTab(pAttachee, bStayOnTop)`

*Docs flags:* Incomplete

Attachs pAttachee to the caller and sets bStayOnTop.

| Parameter | Type | Description |
|---|---|---|
| `pAttachee` | TabWindow |  |
| `bStayOnTop` | Bool |  |

*Used by shipped addons:* 5 call sites in 1 addon: [ChatLog](../addons/ChatLog.md) (5).

<a id="m-detach"></a>
### Detach

`TabWindow:Detach()`

*Docs flags:* Incomplete

Detaches the caller from its window.

*Used by shipped addons:* 2 call sites in 1 addon: [ChatLog](../addons/ChatLog.md) (2).

<a id="m-islocked"></a>
### IsLocked

`TabWindow:IsLocked()`

*Docs flags:* Incomplete

Does a lua_pushboolean of the caller's IsLocked as a boolean.

*Used by shipped addons:* 1 call site in 1 addon: [OptionsInterface](../addons/OptionsInterface.md) (1).

<a id="m-lock"></a>
### Lock

`TabWindow:Lock(bLock)`

*Docs flags:* Incomplete

Sets the caller's m_bLocked to bLock.

| Parameter | Type | Description |
|---|---|---|
| `bLock` | Boolean |  |

*Used by shipped addons:* 2 call sites in 1 addon: [OptionsInterface](../addons/OptionsInterface.md) (2).

<a id="m-isattached"></a>
### IsAttached

`TabWindow:IsAttached()`

*Docs flags:* Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-isattachedtotab"></a>
### IsAttachedToTab

`TabWindow:IsAttachedToTab()`

*Docs flags:* Incomplete

*Used by shipped addons:* 2 call sites in 1 addon: [ChatLog](../addons/ChatLog.md) (2).
