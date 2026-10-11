# MacrosLib

[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)

*Kind:* library

*Flags:* Incomplete

| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |
|---|---|---|---|---|---|
| 8 | 0 | 0 | 0 | 8 | 1 |

## Functions

[GetMacrosList](#fn-getmacroslist) · [GetMacroIconList](#fn-getmacroiconlist) · [CreateMacro](#fn-createmacro) · [SetMacroData](#fn-setmacrodata) · [GetMacro](#fn-getmacro) · [DoMacro](#fn-domacro) · [DeleteMacro](#fn-deletemacro) · [SaveMacros](#fn-savemacros)

## Function reference

<a id="fn-getmacroslist"></a>
### GetMacrosList

`MacrosLib.GetMacrosList()`

*Docs flags:* Incomplete

Does a LuaPushMacro with an index of the macros.

*Used by shipped addons:* 1 call site in 1 addon: [Macros](../addons/Macros.md) (1).

<a id="fn-getmacroiconlist"></a>
### GetMacroIconList

`MacrosLib.GetMacroIconList()`

*Docs flags:* Incomplete

Does a lua_newtable with an index and spritenames of the macro icons.

*Used by shipped addons:* 1 call site in 1 addon: [Macros](../addons/Macros.md) (1).

<a id="fn-createmacro"></a>
### CreateMacro

`MacrosLib.CreateMacro()`

*Docs flags:* Incomplete

Does a lua_pushinteger of the new macro's id.

*Used by shipped addons:* 1 call site in 1 addon: [Macros](../addons/Macros.md) (1).

<a id="fn-setmacrodata"></a>
### SetMacroData

`MacrosLib.SetMacroData(nId, bGlobal, strName, strIcon, strCommands)`

*Docs flags:* Incomplete

| Parameter | Type | Description |
|---|---|---|
| `nId` | Integer |  |
| `bGlobal` | Boolean |  |
| `strName` | String |  |
| `strIcon` | String |  |
| `strCommands` | String |  |

*Used by shipped addons:* 1 call site in 1 addon: [Macros](../addons/Macros.md) (1).

<a id="fn-getmacro"></a>
### GetMacro

`MacrosLib.GetMacro(nId)`

*Docs flags:* Incomplete

Does a LuaPushMacro specified by nId.

| Parameter | Type | Description |
|---|---|---|
| `nId` | Integer |  |

*Used by shipped addons:* 2 call sites in 1 addon: [Macros](../addons/Macros.md) (2).

<a id="fn-domacro"></a>
### DoMacro

`MacrosLib.DoMacro(nId)`

*Docs flags:* Incomplete

Runs DoMacro specified by nId.

| Parameter | Type | Description |
|---|---|---|
| `nId` | Integer |  |

*Used by shipped addons:* 1 call site in 1 addon: [Macros](../addons/Macros.md) (1).

<a id="fn-deletemacro"></a>
### DeleteMacro

`MacrosLib.DeleteMacro(nId)`

*Docs flags:* Incomplete

Runs DeleteMacro specified by nId.

| Parameter | Type | Description |
|---|---|---|
| `nId` | Integer |  |

*Used by shipped addons:* 1 call site in 1 addon: [Macros](../addons/Macros.md) (1).

<a id="fn-savemacros"></a>
### SaveMacros

`MacrosLib.SaveMacros()`

*Docs flags:* Incomplete

Does a lua_pushboolean of the save's result.

*Used by shipped addons:* not called by any shipped addon.
