# WildStar Lua UI API reference

*A Bezgelor community resource for the WildStar emulation and addon community.*

This is a reference for the Lua API that the WildStar client exposes to UI addons: 154 libraries, object types and window controls, with 1430 functions, 2138 methods and 902 documented events. It also covers how the 157 retail addons use that API, and which server messages make the client fire each event. Bezgelor is an Elixir WildStar server emulator; we built this while implementing gameplay systems and are publishing it for anyone writing a server, an addon or a tool.

## Contents

| Page | What it covers |
|---|---|
| [index.md](index.md) | Libraries with counts, and an alphabetical index of every function, method and event |
| [libraries/](libraries/) | One page per library, object type or window control: signatures, parameters, returns, descriptions, related events, which shipped addons call each function and how often, and the client message a call sends where traced |
| [events.md](events.md) | Every event: parameters, the argument types the client actually passes, which addons register for it, and the server message whose handler fires it, with a confidence level |
| [addons.md](addons.md) and [addons/](addons/) | Every shipped addon: purpose, API calls, events, the server-driven state it needs, and notable logic |
| [server-feature-guide.md](server-feature-guide.md) | **For server developers.** Per gameplay feature: the UI flow, the messages in each direction, the events the UI waits for, and implementation notes |
| [api.json](api.json) | Everything above in machine-readable form |

## Who it is for

**Addon authors.** Use the library pages as an API reference. They follow the client's bundled documentation, and add real usage counts from the shipped UI, functions the client registers or the shipped UI calls that were never documented (478 of them, including 4 whole libraries), and the argument types the client really passes to each event.

**Server-emulator developers.** Start with the [server feature guide](server-feature-guide.md). It tells you what the stock UI expects from the server: which message makes a window update, which event a dialog waits for before it unblocks, which windows the client opens by itself, and which client message each button sends. The addon pages list the state each window reads, so you can tell what a server must send before a window works.

## Provenance

- **Client documentation.** Function, method, event, parameter and enum names and descriptions come from the documentation file the client ships for addon developers (`UI/LuaDocData/data.xml`). Only short signatures and the short descriptions from that file are reproduced. Its code examples are omitted.
- **Shipped addons.** Usage counts, event registrations and the addon pages come from scanning the retail UI addons. No addon source is reproduced. The purpose, server-state and notable-logic notes are summaries written by contributors who read the addons.
- **Client binary analysis.** Server-message→event and Lua-function→client-message mappings come from static analysis of the shipped 64-bit client (see [Method](#method)). Only names, message ids and the derived mapping are published. No client code is reproduced.
- **LuaEvent ids.** The id, name and argument-type string of each server-fireable scripted event come from the client's `LuaEvent.tbl`. They are stored as the small derived table `data/lua_events.json`.
- **Message names** follow [NexusForever](https://github.com/NexusForever/NexusForever)'s `GameMessageOpcode`, with ids from the client's message registration table. Ids without a community name appear as `Msg_0xNNN`.

This reference builds on the years of work the NexusForever project has put into WildStar's network protocol: the message names used here, and the `InteractionType` and `GuildOperation` names, are theirs. We are grateful for it.

No client binaries, game data files or addon files are redistributed. You need your own WildStar client to regenerate the reference.

<a id="method"></a>
## Method

1. **Event dispatch.** The client fires every C++-originated Lua event through a single dispatcher called as `FireEvent(ctx, "EventName", "typesig", args...)`. Each call site with a constant event-name string is an event site. The `typesig` string gives the argument types the event really receives, for example `i` integer, `S` string, `U` Unit, `O` Item, `T` table.
2. **Server message handlers.** Server messages are dispatched by `HandleGameMessage`, a switch on the message id (645 cases), and by 2 smaller handler switches found by pattern, which cover account items, storefront and similar messages. Each case is walked by recursive descent. The direct call graph is then followed up to 3 levels, skipping generic helpers with more than 150 callers, to the event sites it reaches. Depth 0–1 is reported as **traced (direct)** and depth 2–3 as **traced (indirect)**.
3. **NPC interactions.** The interaction dispatcher's two switch tables were decoded, giving the event fired when each interaction type opens and closes (46 types).
4. **Lua functions to client messages.** `luaL_Reg` registration tables (name→C function, static or built on the stack) were matched to the documented libraries by name overlap. From each C function, the call graph is followed up to 4 levels to calls of the session `Send(msgId, struct)` helpers. The constant message id passed is the client message that the call sends. For `ClientGuildOperation` the constant operation id is recorded too, and shown with NexusForever's `GuildOperation` names.
5. **Data-driven events.** `LuaEvent.tbl` lists the events the server can fire by id with `ServerQuestLuaEvent`. Events in it that have no traced handler are labelled accordingly.
6. **Naming inference.** Events with no code path are matched to server messages with the same name or word set, and are labelled **inferred from naming**.

**Limits.** The analysis follows only direct calls. Work done through virtual calls, deferred to the next frame, or driven by window controls (for example the mail window's Send button, an `ActionConfirmButton` of type `SendMail`) is not traced. Those events show as *client-internal* or *unknown*, and those sends as "no Lua API path traced". A traced path proves that the code can fire the event, not that it does so on every message: handlers branch on message contents. Pre-game (realm, character select) messages use a separate dispatcher that is not covered.

## Coverage

| | Count |
|---|---|
| Libraries / object types / window controls | 51 / 65 / 37 |
| Functions / methods (documented) | 1430 / 2138 |
| Documented events | 902 |
| Event names overall (docs + addon registrations + binary) | 1451 |
| Server message handler cases analysed | 679 (393 fire at least one event) |
| Events mapped to a server message, traced | 393 (365 of the documented events): 307 direct, 86 indirect |
| Events fired by the client on NPC interaction | 51 |
| Events the server fires by id via `ServerQuestLuaEvent` (LuaEvent.tbl) | 39 |
| Events inferred from naming only | 68 |
| Events fired by client code with no traced server path | 238 |
| Events only fired by addons (`Event_FireGenericEvent`) | 296 |
| Events with unknown trigger | 366 |
| Client messages traced to a Lua API call | 203 |
| Undocumented functions (client registration tables + addon usage) | 478, including the undocumented libraries LeaderboardLib, MatchMakingLib, MatchingGameLib, TutorialLib |

## Regenerating

The generator lives in [`tools/community/lua-api/`](../../../tools/community/lua-api/) in the Bezgelor repository. It needs Python 3; the binary trace also needs `pefile` and `capstone`.

1. `trace_client.py` analyses `WildStar64.exe` and writes `data/trace.json`.
2. `trace_interactions.py` decodes the NPC interaction table and writes `data/interactions.json`.
3. `generate.py` combines `data.xml`, the addon scan, the two trace files, `data/lua_events.json` and `notes/*.json` into this directory. (`data/lua_events.json` was produced from `LuaEvent.tbl` with Bezgelor's `tools/tbl_extractor`.)

Input paths are set with environment variables (`WS_EXE`, `WS_LUADOC`, `WS_UI_DIR`, `WS_MESSAGE_TABLE`, `WS_HANDLER_SWITCH`, `NF_OPCODES`, `NF_INTERACTION_TYPES`, `OUT_DIR`) or with `generate.py --luadoc/--ui-dir/--trace/--interactions/--notes/--out`. The derived trace files are committed, so the docs can be regenerated from `data.xml` and the addons without the binary.

## Contributing

Corrections are welcome, especially confirmations or refutations of event triggers from packet captures or from running servers. The hand-written notes are in `notes/*.json`, keyed by addon directory and by feature.
