# ICCommLib

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* library

*Flags:* Deprecated, Incomplete

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 2 | 5 | 0 | 1 | 0 | 0 |

## Functions

[Is](#fn-is) · [JoinChannel](#fn-joinchannel)

## Methods

[SendMessage](#m-sendmessage) · [SendPrivateMessage](#m-sendprivatemessage) · [SetControlFunction](#m-setcontrolfunction) · [__eq](#m-eq) · [__gc](#m-gc)

*Method usage counts attribute `obj:Method(...)` calls in addons to this type only when the method name is unique to it (or defined on the base `Window`), so counts for common names are omitted.*

## Function reference

<a id="fn-is"></a>
### Is

`ICCommLib.Is(userData)`

*Docs flags:* Deprecated, Incomplete

Does a lua_pushboolean if the same metatable is on the stack.

| Parameter | Type | Description |
|---|---|---|
| `userData` | UserData |  |

*Used by shipped addons:* not called by any shipped addon.

<a id="fn-joinchannel"></a>
### JoinChannel

`ICCommLib.JoinChannel(strChannel, strFunction, nLuaEventHandler)`

*Docs flags:* Deprecated, Incomplete

Runs JoinChannel with strChannel, strFunction, and nLuaEventHandler.

| Parameter | Type | Description |
|---|---|---|
| `strChannel` | String | that gets prefixed with ICC. |
| `strFunction` | String |  |
| `nLuaEventHandler` | LuaTable | but the Id is immediately converted to an Integer |

*Used by shipped addons:* not called by any shipped addon.

## Method reference

<a id="m-sendmessage"></a>
### SendMessage

`ICCommLib:SendMessage()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-sendprivatemessage"></a>
### SendPrivateMessage

`ICCommLib:SendPrivateMessage()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-setcontrolfunction"></a>
### SetControlFunction

`ICCommLib:SetControlFunction()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-eq"></a>
### __eq

`ICCommLib:__eq()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

<a id="m-gc"></a>
### __gc

`ICCommLib:__gc()`

*Docs flags:* Deprecated, Incomplete

*Used by shipped addons:* not called by any shipped addon.

## Enumerations

- **ICCommLib.ICCommJoinResult**: `NoGuild`, `BadName`, `Join`, `TooManyChannels`, `Left`, `NoGroup`, `MissingEntitlement`
