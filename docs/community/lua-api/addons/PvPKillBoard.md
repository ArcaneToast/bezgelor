# PvPKillBoard

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Kill feed shown during PvP matches (also opened with /killboard).

*Files:* `PvPKillBoard.lua`, `PvPKillBoard.xml`, `toc.xml` · 188 lines of Lua

## Server-driven state it needs

- PvpKillNotification(strVictimName, eReason, strKillerName, eKillerClass, eVictimTeam)
- MatchEntered / MatchExited, MatchingGameLib.IsInPvpGame, MatchingGameLib.GetPvpMatchState

## Notable logic

- The window is created on MatchEntered only if IsInPvpGame(). On reload it checks GetPvpMatchState() ~= nil.
- eReason uses MatchingGameLib.PvpDeathReason (KilledByPlayer, KilledByCreature, Falling, Drowning).
- Colours come from eVictimTeam == MatchingGameLib.Team.Team1.
- PvpKillNotification is driven by 0x5e7 ServerMatchingPvpKillNotification (traced).

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [MatchEntered](../events/M.md#ev-matchentered) | traced (direct) | ServerMatchingMatchEntered |
| [MatchExited](../events/M.md#ev-matchexited) | traced (direct) | ServerMatchingMatchExited |
| [PvpKillNotification](../events/P.md#ev-pvpkillnotification) | traced (direct) | ServerMatchingPvpKillNotification |

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [GetTextWidth](../libraries/Apollo.md#fn-gettextwidth) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 3 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterSlashCommand](../libraries/Apollo.md#fn-registerslashcommand) | 1 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 6 |  |
| [MatchingGameLib](../libraries/MatchingGameLib.md) | [GetPvpMatchState](../libraries/MatchingGameLib.md#fn-getpvpmatchstate) | 1 |  |
| [MatchingGameLib](../libraries/MatchingGameLib.md) | [IsInPvpGame](../libraries/MatchingGameLib.md#fn-isinpvpgame) | 2 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenHorz](../libraries/Window.md#m-arrangechildrenhorz) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 1 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 2 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 12 |  |
| [Window](../libraries/Window.md) | [GetAnchorOffsets](../libraries/Window.md#m-getanchoroffsets) | 1 |  |
| [Window](../libraries/Window.md) | [GetText](../libraries/Window.md#m-gettext) | 1 |  |
| [Window](../libraries/Window.md) | [GetVScrollRange](../libraries/Window.md#m-getvscrollrange) | 1 |  |
| [Window](../libraries/Window.md) | [IsShown](../libraries/Window.md#m-isshown) | 1 |  |
| [Window](../libraries/Window.md) | [IsValid](../libraries/Window.md#m-isvalid) | 1 |  |
| [Window](../libraries/Window.md) | [SetAnchorOffsets](../libraries/Window.md#m-setanchoroffsets) | 1 |  |
| [Window](../libraries/Window.md) | [SetBGColor](../libraries/Window.md#m-setbgcolor) | 4 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 4 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 2 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 2 |  |
| [Window](../libraries/Window.md) | [SetVScrollPos](../libraries/Window.md#m-setvscrollpos) | 1 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 3 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonSignal` (1)
