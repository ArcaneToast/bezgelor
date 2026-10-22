# A private channel between an addon and the server: ICComm

The Bezgelor Field Kit addon (`addons/BezgelorFieldKit/`, docs/design/field-kit.md) needs to send
typed requests to the server and get typed answers and unprompted updates back, without going
through chat, without anything showing in a chat tab, and without other players seeing it. This
note records what the stock client offers for that, read from the client (`WildStar64.exe`
1.7.8.16042, addresses are VAs) and its own UI files, and what was built.

**Result:** the client's ICComm system is such a channel. An addon joins a named channel, the
server answers with a channel id, and from then on messages in both directions reach only the
Lua functions the addon registered on its channel object. Neither direction touches the chat
system. Bezgelor did not handle ICComm before; NexusForever has the message models but no
handlers.

## How the client loads an addon

* The addon loader (0x140135ad0) builds the folder of a non-Carbine addon with
  `swprintf("%s\\%s\\%s\\%s", <application data folder>, "NCSOFT", <product folder>, "Addons")`
  (0x140135c21 onwards), appends `\<addon name>\toc.xml` and parses it. Carbine's own addons are
  read from `ui\` in the archive instead. The product folder is `WildStar`, so a third-party addon
  lives in `%APPDATA%\NCSOFT\WildStar\Addons\<Name>\toc.xml`. The loader logs
  `Loading non-Carbine Addon "%s."` for them.
* `toc.xml` holds one or more `<Addon>` elements with the attributes `APIVersion`, `Name`,
  `Author` (default `[Unknown]`) and `Version`, and the children `Script`, `Form` (also spelled
  `FormXMLFile`), `SpriteXMLFile` and `ReplaceAddon`, each with a `Name`. With several `<Addon>`
  elements the loader picks the one whose `APIVersion` matches the client's (0x140135ee2 to
  0x140135fd1). The shipped addons use the same file (`ui\ErrorDialog\toc.xml`: `Addon`, `Script`,
  `Form`).
* `Apollo.GetAPIVersion()` (0x140119b30) returns 16. An addon whose `APIVersion` is older is
  listed as out of date at character select, where the player can tick "Load out of date
  addons"; the Field Kit declares 16.
* No signature or allow-list was found on this path: the loader reads the folder it finds.

## The ICComm calls

From the client's Lua registration tables (`tools/community/lua-api/data/trace.json`, tables
`ICCommLib` and the `Game.ICComm` object) and their code:

* `ICCommLib.JoinChannel(strName, eType[, guild])` (0x140764050): `strName` must be longer than
  4 characters (`cmp rax, 4; jbe` at 0x14076408d, else nothing is returned); `eType` defaults to
  1, Global (`ICCommLib.CodeEnumICCommChannelType`); a Guild channel (3) takes a `Game.Guild` as
  the third argument. It calls 0x140631010, which sends **ClientICCommChannelJoin** (0x0546,
  `mov edx, 0x546` at 0x1406311a7), and returns a `Game.ICComm` object.
* `channel:SetJoinResultFunction(strFunction, tHandler)`, `SetReceivedMessageFunction`,
  `SetSendMessageResultFunction`, `SetThrottledFunction` (0x1406a4a00 onwards) store a function
  name and a table on the channel object.
* `channel:SendMessage(strMessage)` (0x1406a47d0) checks the text with the client's text rules
  (0x1403e1170, rule 27), and only when the channel is marked ready (`cmp [rdx+0x2c], 0` at
  0x1406a485e) queues it (0x140631240). A per-frame flush with a token bucket (0x1406305a9)
  sends **ClientICCommMessage** (0x054B, `mov edx, 0x54b` at 0x140630726). It returns the
  message id, which ServerICCommMessageResult echoes.
* Rule 27 (filled at 0x1403e10c6 to 0x1403e114d): flags 0x40, at least 1 character, at most the
  value of GameFormula 1213 (50000 in the shipped table; 500000 if the row is missing).
  Letters, digits and printable punctuation pass (0x1403e0ae0), so JSON text is fine; line
  breaks pass by flag 0x40; tabs and other control characters fail. The message is sent as
  a narrow string (the writer 0x140335fb0: length up to the first NUL, 1 bit plus 7 or 15 bits
  of length), so a message longer than 32767 bytes cannot be sent intact.

## What the client does with the server's messages

The world message switch (`handler_switch.csv`) sends the ICComm messages to small handlers:

| Message | Handler | What it does |
|---|---|---|
| ServerICCommChannelJoin (0x0548) | 0x140630930 | finds the pending channel by its type and name, stores the id, marks it ready (`mov [rcx+0x2c], 1` at 0x140630b07) and calls each join-result function with 5, `Join` (argument types `Li`) |
| ServerICCommChannelJoinResult (0x0547) | 0x140630cd0 | calls the join-result functions with the result |
| ServerICCommDirectedMessage (0x054E) | 0x140630850 | finds the channel by id; calls each received-message function with `(channel, message, sender)` (argument types `LsS`, 0x140630900 to 0x14063091b); with no such channel, answers ClientICCommChannelNotJoined (0x0549, at 0x1406308bb) and drops it |
| ServerICCommMessageResult (0x054C) | 0x140630e50 | calls the send-result functions |

The callback helper (0x1406a4360) runs the stored Lua function on the stored table (through
0x1400f3040), and only for an addon that is loaded (`cmp [rax+0x218], 6`). None of these
handlers calls the event dispatcher (0x1400ea3e0, `FireEvent`) or posts to a chat channel. So:

* **Nothing reaches chat.** The `ChatMessage` event, which every chat window listens to, is fired
  for ServerChat and for `ChatSystemLib.PostOnChannel`, not for ICComm. No stock addon calls
  ICCommLib (the Lua reference lists no call site).
* **A player without the addon sees nothing.** Without a JoinChannel there is no channel object;
  a ServerICCommDirectedMessage for an unknown id is answered with ClientICCommChannelNotJoined
  and dropped. Bezgelor never sends one to a player who has not joined.
* **Other players cannot read it.** The server decides who gets a ServerICCommDirectedMessage.
  Bezgelor gives each joined player their own channel id and never relays a message to anyone
  else, so two players with the addon each have a private line to the server.

## The wire layouts

`docs/community/protocol/families/chat.md` lists all nine messages (emulator-verified), and they
match NexusForever's models:

* ClientICCommChannelJoin: type 3 bits, guild id uint64, name wide string.
* ClientICCommMessage: channel id uint64, message id uint32, message narrow string, recipient
  wide string (the pack function 0x1400875e0: uint64, uint32, 0x140335fb0, 0x140336040).
* ClientICCommChannelNotJoined: channel id uint64.
* ServerICCommChannelJoin: type 3 bits, channel id uint64, name wide string.
* ServerICCommChannelJoinResult: type 3 bits, result 4 bits, name wide string.
* ServerICCommMessageResult: channel id uint64, message id uint32, result 4 bits.
* ServerICCommDirectedMessage: channel id uint64, message narrow string, sender wide string.

## The other ways an addon can reach the server

* `ChatSystemLib.Command("/c ...")` sends ClientCheat (docs/research/2026-10-14-slash-commands.md).
  The answers come back as System chat lines, which every chat window shows. That is the typed
  command experience, not a channel.
* `GameLib.ReportBug(subcategory, unit, quest, text)` sends ClientReportBug (0x0830; the trace
  `ReportBug` at 0x140700340 with send 2096). Bezgelor files it as a bug report
  (`BezgelorWorld.Handler.BugReportHandler.Window`), but no message answers it, so the player is
  told with a chat line, and it carries no area, ability or position. The Field Kit uses it only
  as a fallback when the server does not open the ICComm channel.

## What was built

* `BezgelorProtocol.Packets.World.ICComm.*`: the readers and writers above, with oracle tests.
* `BezgelorWorld.FieldKit` (docs/design/field-kit.md): the server end of the Field Kit channel.
  A player joins `BezgelorFieldKit`, the server answers with a per-player channel id, reads
  JSON requests, answers each one, and can push updates (a bug report's status) to a player
  who has the channel open.
* Other channel names are answered with `BadName`: the server does not relay ICComm between
  players.

## Client test checklist

1. Install the addon (docs/players/field-kit.md), log in, `/fk`. The window opens and its footer
   says "Connected" within a few seconds; no chat tab shows anything.
2. A second character without the addon, standing next to the first: nothing in any chat tab
   while the first one uses the Field Kit.
3. Stop the world server, `/reloadui`: the Field Kit says the server cannot be reached and the
   bug wizard offers to send through the client's own Report a Bug message.
