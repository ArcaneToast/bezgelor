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
* `Apollo.GetAPIVersion()` (0x140119b30) returns 16. An addon whose `APIVersion` differs is out
  of date; the Addons page of the options screen in the world has "Allow all out-of-date Addons
  to load" (`GlobalIgnoreVersionMismatch`) and, per addon, "Allow out-of-date Addons to load".
  The Field Kit declares 16.
* No signature or allow-list was found on this path: the loader reads the folder it finds.

## Whether an addon loads, and the greyed-out Addons button

**Result:** a third-party addon that has never been configured loads by default, and the Addons
entry of the options menu on the login and character screens is greyed out on every server: the
stock options screen only enables it once the client is in the world. Nothing the server sends
changes that. (Read from the client's code; not yet watched in a live client.)

**The button.** The options menu is the protected addon `ui\ProtectedAddons\Options`
(`OptionsScreen="1"` in its toc), the same screen before and after login.
`InitOptionsControls`, run whenever the screen opens (`OnInvokeOptionsScreen`) and whenever a
category is picked (`OnOptionsCheck`), does `AddonsBtn:Enable(IsInGame())` and the same for
`CampBtn`, and unticks Addons when not in game; `OnOptionsCheck` shows the addon list only when
`IsInGame()`. `IsInGame` in the options screen's table (0x140c567e0) is 0x140044a40, which returns
whether the pointer at 0x140c65898 is set. The constructor 0x1403e1400 of an 0x8020-byte object
(allocated at 0x1400343a8) stores itself there (0x1403e29d9) and its destructor clears it
(0x1403e4903). The world message switch (0x1403ec6ee, which handles ServerPlayerEnteredWorld and
ServerChangeWorld, not ServerCharacterList) is a method of that object: it reads the same field
+0x7340 through `this` (0x1403ec74f) and through the pointer (0x1403ec9d5). So the object, and
`IsInGame()`, belong to the world session (inferred from the structure; it matches the button
being greyed out at the login screen). The in-world `IsInGame` (table 0x140c59af0, 0x1400448e0)
returns true unconditionally. `WillAddonLoad` (0x140043a20) also returns false while the pointer
is unset: the addon list hangs off that object (+0x7340, then +0x9c0).

**The load settings.** They are kept in `%APPDATA%\NCSOFT\WildStar\Addons.xml` (the path is built
with `%s\%s\%s\%s`, `NCSOFT` and `Addons.xml` at 0x140539163 and 0x1400446fe). Its reader
(0x140138377 onwards) takes, for each `<Addon>`, `LoadOnStart` (2 when the attribute is missing,
0x140138416), `Folder`, `SubLoc`, `Carbine`, `IgnoreVersionForceLoad`, and `LoadCondition`
children with `Condition` and their own `LoadOnStart`: the account, realm and character
settings of the load dialog (`OptionsScreen.CodeEnumLoadLevel`: Machine, Account, Realm,
Character; each Default, Yes or No). How those levels are combined was not traced; an addon
that was never configured has none. An addon folder with no entry in `Addons.xml` is created
with `LoadOnStart` 2 (0x140139a42, in 0x1401396e0) and then its toc is read (0x140135ad0).

**The decision** (0x140136b00): `LoadOnStart` 0 is not loaded, 1 is loaded, and anything else
(2, Default) is loaded unless the toc says `NoDefaultLoad="1"` (the lookup from 0x140136b91).
Before that, an addon that is not Carbine's, whose `APIVersion` differs from the client's and that
does not ignore the version can be refused (0x140136b1e to 0x140136b5c). The Field Kit's toc
declares `APIVersion="16"` and no `NoDefaultLoad`, so it loads with no setting at all, and `/fk`
opens it. `apps/bezgelor_portal/test/bezgelor_portal/field_kit_test.exs` keeps the toc that way.

## The ICComm calls

From the client's Lua registration tables (`tools/community/lua-api/data/trace.json`, tables
`ICCommLib` and the `Game.ICComm` object) and their code:

* `ICCommLib.JoinChannel(strName, eType[, guild])` (0x140764050): `strName` must be longer than
  4 characters (`cmp rax, 4; jbe` at 0x14076408d, else nothing is returned); `eType` defaults to
  1, Global (`ICCommLib.CodeEnumICCommChannelType`); a Guild channel (3) takes a `Game.Guild` as
  the third argument. It calls 0x140631010, which sends **ClientICCommChannelJoin** (0x0546,
  `mov edx, 0x546` at 0x1406311a7), and returns a `Game.ICComm` object. 0x140631010 keeps its
  channels in a table keyed by name and type that outlives a `/reloadui`: the join is sent only
  when the name and type are new (or, for a guild channel, the guild changed); a second call
  returns the same channel without sending anything. `channel:IsReady()` (0x1406a4770) reads the
  flag ServerICCommChannelJoin sets (`[channel+0x2c]`), so an addon that finds its channel ready
  can send at once. Nothing else gates the send: the message goes through the ordinary sender
  (0x1403f4740, packed into ClientPackedWorld 0x038C and ClientEncrypted 0x0244).
* When to join: `GameLib.IsCharacterLoaded()` (0x1406f6800) is true only once the connection
  state is 0x7f, after the loading screen, while `CharacterCreated` fires on ServerPlayerCreate,
  earlier, and once. An addon that registers for `CharacterCreated` only when its form has
  loaded can miss it and still see `IsCharacterLoaded()` false: the Field Kit's first client
  test sat at "Connecting" with no ICComm message on the wire for this reason. It now listens
  from `OnLoad`, also takes a player unit as the sign (as the shipped XPBar does), and otherwise
  checks once a second until the character is in.
* `channel:SetJoinResultFunction(strFunction, tHandler)`, `SetReceivedMessageFunction`,
  `SetSendMessageResultFunction`, `SetThrottledFunction` (0x1406a4a00 onwards) store a function
  name and a table on the channel object.
* **Whose callbacks run.** The setters (all four call 0x1406a4280) keep the function name and a
  registry reference to the table, and look up the addon the table belongs to (0x14013a390, then
  0x14013a580): for each loaded addon, each table in its list at +0x1c8 is compared raw with the
  given one (0x140134c00). The list holds the table given to `Apollo.RegisterAddon` and every table
  given to `Apollo.LinkAddon(addon, t)` (0x14013b810, which adds `t` with 0x140137c20). For any
  other table no addon is found and the slot's addon stays empty; the callback helper (0x1406a4360)
  then skips the call (`test rax, rax` before `cmp [rax+0x218], 6`). `ApolloTimer.Create`
  (0x1401335b0, table 0x140b57eb8) registers its handler through the same lookup (0x1400eb7d0 calls
  0x14013a390). So a helper object that sets its own table as the handler must be linked first, as
  the shipped Mail addon does for its compose window (`Apollo.LinkAddon(luaMailSystem, self)`).
  The Field Kit's link object was not: the owner's second test showed the server opening the
  channel while the footer stayed at "attempt 1 of 3", with no hello on the wire (no join result
  reached it, and its one-second timer never ticked). Linked (`Apollo.LinkAddon`), the third test
  still had no hello after the join, and an error dialog. `LinkAddon` does not add the table to the
  addon itself: 0x140137c20 makes a sub-object named `<addon>_<n>` (`"%s_%d"`) holding the table's
  reference, and the callback helper checks that object's state (`[rax+0x218]`), so a linked table
  takes a path no timer or event of a shipped addon takes. The Field Kit now gives the client only
  its registered table: the link's timer and channel functions are methods of the addon
  (`OnLinkTick`, `OnLinkJoinResult`, `OnLinkMessage`) that hand the call to the link.
* **How a callback is called.** The helper 0x1400f3040 (used for events too) takes the table by its
  registry reference, looks the function up by name (`lua_getfield`, skipped unless it is a
  function), pushes the table again as the first argument (0x1400f323d to 0x1400f3258) and then the
  arguments its format string names: `Li` for a join result (the channel, the result), `LsS` for a
  message (the channel, the text, the sender). It runs the call with the error handler 0x1400f3ff0
  (a copy of Lua's `db_errorfb`: the message and `stack traceback:`), whose result becomes the
  `LuaError` event. The stock ErrorDialog (`OnLuaError`) shows "An error has occurred in Addon"
  with at most 1000 characters of that text under it and a Copy to Clipboard button, and prints a
  line to the Debug chat channel; for an error it cannot ignore it indexes an undefined `wnd` and
  fails before showing anything.
* **The enums**, from the tables the client fills them from: `ICCommLib.CodeEnumICCommJoinResult`
  (0x140c334c0) TooManyChannels 1, NoGuild 2, NoGroup 3, BadName 4, Join 5, Left 6,
  MissingEntitlement 7; `CodeEnumICCommChannelType` (0x140c33c80) Global 1, Group 2, Guild 3.
* `channel:SendMessage(strMessage)` (0x1406a47d0) checks its first argument is a `Game.ICComm`
  (0x140056ab0), reads the text with `lua_tolstring`, checks it with the client's text rules
  (0x1403e1170, rule 27) and only when the channel is marked ready (`cmp [rdx+0x2c], 0` at
  0x1406a485e) queues it (0x140631240). It returns 0 when the text fails or the channel is not
  ready; it raises no Lua error either way. A per-frame flush with a token bucket (0x1406305a9)
  sends **ClientICCommMessage** (0x054B, `mov edx, 0x54b` at 0x140630726). It returns the
  message id, which ServerICCommMessageResult echoes.
* Rule 27 (filled at 0x1403e10c6 to 0x1403e114d): flags 0x40, at least 1 character, at most the
  value of GameFormula 1213 (50000 in the shipped table; 500000 if the row is missing).
  Letters, digits and printable punctuation pass (0x1403e0ae0), so JSON text is fine; line
  breaks pass by flag 0x40; tabs and other control characters fail. The message is sent as
  a narrow string (the writer 0x140335fb0: length up to the first NUL, 1 bit plus 7 or 15 bits
  of length), so a message longer than 32767 bytes cannot be sent intact.

## The Lua an addon runs in

The client's Lua is 5.1.4 (its version string). When the state is made (0x1400f1adf) it opens the
libraries of the table at 0x140b50620 (0x14078b630, Lua's `luaL_openlibs` loop): base, package,
table, io, os, string, bit32 (a 5.2-style bit library) and math, and debug, with `traceback` and
`getinfo`. Whether the addon environment later hides any of them was not traced; the shipped addons
use `os.time` and `os.clock` and none uses `pcall`, `xpcall` or `debug`. The Field Kit checks for
`debug.traceback` before it uses it (`Errors.lua`).

## What the client does with the server's messages

The world message switch (`handler_switch.csv`) sends the ICComm messages to small handlers:

| Message | Handler | What it does |
|---|---|---|
| ServerICCommChannelJoin (0x0548) | 0x140630930 | finds the pending channel by its type and name, stores the id, marks it ready (`mov [rcx+0x2c], 1` at 0x140630b07) and calls each join-result function with 5, `Join` (argument types `Li`) |
| ServerICCommChannelJoinResult (0x0547) | 0x140630cd0 | calls the join-result functions with the result |
| ServerICCommDirectedMessage (0x054E) | 0x140630850 | finds the channel by id; calls each received-message function with `(channel, message, sender)` (argument types `LsS`, 0x140630900 to 0x14063091b); with no such channel, answers ClientICCommChannelNotJoined (0x0549, at 0x1406308bb) and drops it |
| ServerICCommMessageResult (0x054C) | 0x140630e50 | calls the send-result functions |

The callback helper (0x1406a4360) runs the stored Lua function on the stored table (through
0x1400f3040), and only when the table belongs to an addon (see "Whose callbacks run" above) that is
loaded (`cmp [rax+0x218], 6`). None of the handlers checks whether the player is in the world: the
world message switch (0x1403ec6a0) only checks that the message came on the current connection
(`[this+0x7928]`, the object the sender 0x1403f4740 also requires), so an answer to a join sent
during the loading screen marks the channel ready there and then. The handlers were checked against
the unpack functions: ServerICCommChannelJoin (0x140087990) reads type 3 bits, id uint64, name;
ServerICCommChannelJoinResult (0x140087a10) type 3 bits, result 4 bits, name, as Bezgelor writes them. None of these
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

## Addendum 2026-10-23: the join reply, and the object the addon holds (bez-9l2w)

The owner's 1.1.0 test failed with `attempt to index field 'channel' (a userdata value)` at
Link.lua:158, one tick after the join; the server logged the channel open and no hello ever came.
This addendum records what the client does with the join, read from decompiled code (headless
Ghidra on `WildStar64.exe` 1.7.8.16042, exported to the RE workspace's `decomp/`: 0x140630930,
0x140630cd0, 0x140630850, 0x140630e50, 0x1406a4770, 0x1406a47d0, 0x14062fb50, 0x1406a4060,
0x1406a4280, 0x1406a4360, 0x1400f3040, 0x14005e8e0, 0x140056ab0, 0x140059170, 0x1406a3ea0, 0x1406a4d60).

**Proven from the decompiled code**

* **JoinChannel builds a new Lua object on every call.** The Lua binding (0x140764050) calls
  0x140631010 for the channel, makes a 0x80-byte wrapper object (0x1406a4060, vtable 0x140b70020)
  that holds the channel pointer at +0x68 and links itself into the channel's own list at +0x30,
  and wraps it in a new userdata of metatable `Game.ICComm` (0x14005e8e0). So a second
  `JoinChannel` for the same name returns a new userdata for the same channel object, sends no
  join (0x140631010 only sends for a new name and type), and adds one more wrapper to the list.
* **The channel object is kept in the client's map, keyed by (type, name), and is not freed by
  the join reply.** 0x140630930 (ServerICCommChannelJoin) looks the channel up by (type, name). If
  it is found, it stores the server's channel id at channel+0x18, sets the ready flag at
  channel+0x2c to 1, and calls the join-result callback of every wrapper on the channel's list.
  It frees nothing but its own temporary strings. If the name is not found, it does nothing: no
  error, no reply.
* **The join-result reply** (0x140630cd0, ServerICCommChannelJoinResult) reads the type, then the
  result from the second field (`param_2[1]`), then the name; it sets the ready flag to
  `result == 5` and calls each wrapper's callback with the result. It frees nothing either.
* **IsReady** (0x1406a4770) takes the userdata's payload (wrapper), then the channel at +0x68, then
  the flag at +0x2c. So an addon that reads `IsReady` after the join reads the server's answer.
* **The callback** (0x1406a4360) runs only when the addon the record belongs to is loaded (its
  state at +0x218 is above 5), and the callback helper (0x1400f3040) also skips when a flag at
  +0xb09 of that addon is set (its meaning was not traced). The arguments are pushed through the converter (slot 3,
  0x1406a3ea0), which makes a new `Game.ICComm` userdata for the channel argument.
* **The server's reply carries what the parsers read.** ServerICCommChannelJoin: the type in 3
  bits, the channel id at a 64-bit slot, the name wide. ServerICCommChannelJoinResult: type 3 bits,
  result 4 bits, name wide. Bezgelor writes both in that order (ic_comm_packets.ex, now checked
  byte for byte by ic_comm_packets_test.exs). The name must match the one the client sent: the
  lookup is by (type, name), so a mismatch is silently ignored.

**Not proven**

* What clears the metatable (or `__index`) of the owner's userdata. None of the functions read
  above sets a userdata's metatable to nil or frees the channel. The other places that could are
  the converter's pop path (0x14005ac20 and the stack handling in 0x1406a3ea0) and the userdata's
  collection, which I did not trace. A userdata that a Lua variable holds is not collected, so
  the owner's `self.channel` should not be collected either; this is the open point.
* Whether the join-result callback ran on the owner's join. No hello went out, so either it did
  not run, or it ran and stopped before the hello. The addon now writes that to the link's notes.

**Answers to the four questions**

1. *What the client does with the Lua object on the join reply:* it sets the id and ready flag on
   the C++ channel and calls each wrapper's callback. It does not free or replace the channel
   object or the Lua object (proven for the two handlers above; the converter's pop path is not
   traced).
2. *Does the reply carry what the client expects:* yes, field by field (see above). The server
   side is not the fault.
3. *When is the object valid:* as long as the Lua variable holds the userdata and the client's
   pointer chain (userdata, wrapper, channel) is intact. `IsReady` is true once the server's join
   has arrived, and `SendMessage` queues only then (0x1406a47d0). Whether a userdata can lose its
   metatable is not established.
4. *Does the addon need to re-fetch:* a second `JoinChannel` for the same name is the supported way
   to get a fresh object: it returns the channel the server already opened, with the ready flag
   still set, and sends no second join (proven). The Field Kit now does this when a call on its
   object fails (Link.lua `ChannelCall`, `Rejoin`), within the attempts limit.

**What was changed.** Link.lua no longer indexes the channel directly: every call goes through
`ChannelCall`, which catches the error and drops the object, and OnTick joins again within
`Config.JoinAttempts`. The Lua tests reproduce the owner's error text on the old code (a
`newproxy` userdata whose `__index` is cleared after the join) and pass on the new code.

## Addendum 2026-10-23 (2): the client run on our join reply (bez-9l2w)

The 1.1.1 test still showed the server opening the channel and the client never saying hello. This
section runs the client's own code on the exact bytes `FieldKitHandler` sends
(`apps/bezgelor_world/test/field_kit/field_kit_client_join_test.exs`; the oracle mode is
`oracle.py <exe> 548 <payload> --ic-channel <type>:<name>`, `Client.ic_channel`).

**Proven by running the client's code (Unicorn, WildStar64.exe 1.7.8.16042)**

* **Opcode.** `:server_ic_comm_channel_join` is 0x0548; the client's message table names 0x0548
  ServerICCommChannelJoin, and the world message switch's case for 0x0548 (0x1403efe2a) is
  `call 0x140630930`, the handler above (0x0547 goes to 0x140630cd0).
* **Field layout.** The client's unpack function (0x140087990) reads our payload with no bit left
  over (331 of 336 bits, the rest is the last byte's padding) and fills the struct with type 1,
  the channel id we sent, and the name `BezgelorFieldKit`, 16 characters, UTF-16, NUL-ended. The
  wide-string length prefix (1 bit flag + 7 bits of characters) and the 3-bit type are read as
  written.
* **Name and type match.** The handler 0x140630930, run on that struct against a channel pending under
  (Global, `BezgelorFieldKit`), finds it (the ordered-map lookup 0x140631e70 is the client's own),
  stores our id at channel+0x18, sets the ready flag at channel+0x2c (what `IsReady()` reads,
  0x1406a4770, a Lua boolean) and runs the join-result callback with 5 (Join). The same bytes
  against `bezgelorfieldkit`, `BezgelorFieldKi`, `BezgelorFieldKit ` or type 2 are ignored
  silently (ready 0, no callback): the comparison is exact, case-sensitive, and by length.
* **Join result is not needed.** The join reply alone sets ready and runs the callback with Join.
  ServerICCommChannelJoinResult (0x140630cd0) sets ready = (result == 5) and runs the callbacks with
  the result; our BadName answer for another channel runs the callback with 4 and leaves ready 0.
  Order does not matter: both handlers look the channel up by (type, name).

**Built around the client's code, not the client's** (so labelled): the manager object
(DAT_140c65c18) with one map node, the channel object and one callback wrapper. Their layouts are
taken from the constructors 0x14062fb50 (id +0x18, ready +0x2c, wrapper list +0x30), 0x1406a4060
(channel +0x68, next +0x78) and the map insert 0x140631430 (node: type +0x20, name +0x28, value
+0x30). The allocator, the string destructor and the Lua callback helper 0x1406a4360 are stubs
(the helper's call is recorded, not run), so whether the Lua function then runs depends on the
addon being loaded and the table being the registered one, which this does not test.

**Not established**

* Envelope: ServerICCommChannelJoin goes out exactly as every other world message does
  (`do_send_encrypted_world_packet`: ServerRealmEncrypted 0x03DC around opcode + payload), and the
  handlers do not look at the envelope; the dispatcher in front of the switch (the code that calls
  0x1403ec6a0 through a vtable at 0x140b668d8) was not decompiled. Inferred: it is fine.
* Timing: nothing read in the handlers, the switch (0x1403ec6a0: only the connection check
  `param_2 == [[this+0x7928]+0x98]`) or the sender gates a reply on the world being entered. Whether
  the dispatcher queues or drops messages during the loading screen was not traced. NexusForever has
  the message models only, so there is no retail sequence to compare with.

**What changed on the server.** Because the join is sent once per session and nothing in the above
rules out a reply lost before the switch, the server sends the same reply again 1, 3 and 8 seconds
after the join until the client's first ClientICCommMessage (`FieldKitHandler.resend/3`, run in the
connection's process). A repeat is harmless: the handler stores the same id and runs the callback
again, which the add-on ignores while its hello is pending or answered. If the cause is a lost
reply this fixes it; if the footer notes still show nothing after a full logout and login, the
cause is not the reply and the repeats will be visible in the server log (debug level) as
"join reply sent again".

## Addendum 2026-10-23 (3): the unindexable channel userdata (bez-9l2w)

**Question.** Why does the userdata that `ICCommLib.JoinChannel` returns have no usable `__index` in the owner's client (`attempt to index upvalue 'channel' (a userdata value)`), on every call, including the first call of a fresh session?

**Answer (root cause, from decompiled code; not yet confirmed in a live client).** The userdata is created with no metatable, because the metatable it should get, registry `"Game.ICComm"`, is only created when the Lua module `ICComm` is loaded with `require`. The Field Kit calls `ICCommLib.JoinChannel` without ever requiring `ICComm`, and no shipped Carbine addon requires it either. The `ICCommLib` global itself exists in every state, so the call succeeds, the join goes out, and the Lua userdata is handed back with a NULL metatable. Lua 5.1 then raises "attempt to index ... (a userdata value)" on the first method access. The fix is one line: `require "ICComm"` before the first `JoinChannel` (see the ranked options).

### The chain, with addresses (WildStar64.exe 1.7.8.16042)

1. **The global library `ICCommLib` is created unconditionally.** The library-set constructor 0x14050b520 calls 0x140763df0 (at 0x14050bb56). That registrar calls `FUN_140057020(L, "ICCommLib", &PTR_s_JoinChannel_140b76210)` and creates the enum tables `CodeEnumICCommChannelType`, `CodeEnumICCommJoinResult`, `CodeEnumICCommMessageResult` and the constant `knInvalidICCommMessageId`. It never creates the `Game.ICComm` metatable. The `ICCommLib` function table at 0x140b76210 holds `JoinChannel` (0x140764050), `GetUploadCapacityByType` and `GetDownloadCapacityByType`, followed by entries for other libraries (the lua-api trace lists them as one table; the `0x0` pairs are separators).
2. **The `ICComm` module is registered lazily.** The library-set constructor 0x14050a3c0 does (its line 364 in the export): `FUN_1400f2440(session+0x180, "ICComm", FUN_1406a4500)`. `FUN_1400f2440` (decompiled) stores `package.preload["ICComm"]` = a closure of `FUN_1406a4500`. The same pattern registers `CraftingLib` (line 153) and the other lazy classes. The session object is `*(DAT_140c65898+0x7340)`, the object addendum 1 also uses.
3. **The metatable is built only by that loader.** `FUN_1406a4500` (the `ICComm` opener):
   - `FUN_1400569b0(L, "Game.ICComm")`, the `luaL_newmetatable` equivalent (checks the registry, creates the table, stores it at `registry["Game.ICComm"]`);
   - sets `mt.__index = mt`;
   - for each `{name, fn}` of the method table at 0x140c5d6e0 (`__eq`, `__gc`, `GetName`, `GetType`, `IsReady`, `SendMessage`, `SendPrivateMessage`, `SetJoinResultFunction`, `SetReceivedMessageFunction`, `SetSendMessageResultFunction`, `SetThrottledFunction`), sets it on `mt`;
   - `FUN_140057020(L, "ICComm", &PTR_DAT_140b70030)` registers the `ICComm` module, whose function table holds only `is` (0x1406a3ea0).
   The only reference to `FUN_1406a4500` in the export is the preload registration at 0x14050a3c0 line 364. A data-pointer scan and a call-site scan found no other reference; the one RIP-relative reference is 0x50af5f inside 0x14050a3c0.
4. **`JoinChannel` attaches the metatable by name, at call time.** `FUN_140764050`, after the channel is found or sent (0x140631010):
   - `FUN_140059170(L, 0x10)` pushes a new userdata (payload: tag `0x3950`, then the wrapper pointer; the wrapper is built by `FUN_1406a4060`);
   - `FUN_14005e8e0(L, registry, "Game.ICComm", top)` reads `registry["Game.ICComm"]` (`luaV_gettable`, see the corrections) and pushes it;
   - `FUN_140058bf0(L, -2)` is `lua_setmetatable` (decompiled: a nil top gives a NULL metatable, `udata+0x10 = 0`).
   So if `registry["Game.ICComm"]` is nil at that moment, the userdata has a NULL metatable, and indexing it fails with the message the owner saw. When the module is loaded, the method lookup itself is correct (`mt.__index = mt`, methods on `mt`).
5. **`IsReady`, `SendMessage` and the other methods check the same metatable.** `FUN_140056ab0` (the argument check, `luaL_checkudata` equivalent) accepts a userdata only if its metatable equals `registry["Game.ICComm"]`. So without the module loaded, the methods could not run even if indexing worked.

### Why every symptom fits

* **Every call fails, including the first of a fresh session.** The module is never loaded, so the registry key is never set.
* **The join still reaches the server.** The send happens inside `0x140631010`, before the userdata is built (step 4). The channel object and the join reply (addenda 1 and 2) do not need the metatable.
* **Nothing the addon does changes it.** The metatable depends only on whether the module was loaded in that Lua state. It does not depend on the calling addon, the Lua environment, the `+0xb09` flag, `pcall` versus a direct call, the argument list (the name must be longer than 4 characters; the type and the optional third argument do not touch the metatable), or the order of calls. `pcall` only decides whether the error is caught.
* **The error text is Lua 5.1's.** A userdata with a NULL metatable has no `__index`, so `luaV_gettable` raises the type error with "index" (decompiled: `FUN_14005e8e0` falls to `FUN_14005a950` when the `__index` lookup gives nil). The `upvalue 'channel'` part comes from the calling function's debug info.

### What the shipped addons do

* A search of the extracted UI tree (`re/data/ui_addons`, from `ClientData.index`, UI folder, `.lua` and `.xml`) finds `ICComm`/`JoinChannel` only as a chat call (`ChatSystemLib.JoinChannel`, `ChatLog.lua:2373`) and in the LuaDocData entry for `ICCommLib`. No shipped addon calls `ICCommLib`, and no shipped file contains `require "ICComm"`.
* Shipped addons load classes with `require "<Class>"` at the top of the file (`require "Window"`, `require "Spell"`, `require "GameLib"`; `AbilitiesBuilder.lua:6-10`). The `ICComm` module needs the same treatment.
* The Field Kit's `Link.lua` calls `ICCommLib.JoinChannel` with no `require` of `ICComm`. Its other requires (`Window`, `GameLib`, `QuestLib`, `Apollo`) are the usual ones.

### Corrections to earlier addenda

* **0x14005e8e0 is not a wrap function.** It is `luaV_gettable` (the "loop in gettable" error and the `__index` chain of Lua 5.1). The userdata's metatable is set by `lua_setmetatable` (0x140058bf0) inside `JoinChannel` (0x140764050). The earlier "wrap function 0x14005e8e0" was a misreading.
* **0x1406a3ea0 is `ICCommLib.Is`, not a callback converter.** It is the `is` entry of the `ICComm` module table at 0x140b70030: it checks a userdata's metatable against `registry["Game.ICComm"]` and pushes a boolean. What pushes the channel argument for the join-result callback is still unidentified; the earlier "slot 3" attribution is wrong.
* **The userdata's payload is at +0x30 of the Lua object** (the offset `FUN_140056ab0` reads); the earlier addenda did not give it.

### Ranked options (step 4), and what each relies on

1. **Load the module, then join (recommended).** `require "ICComm"` once, before the first `ICCommLib.JoinChannel`. That runs the opener (step 3), which sets `registry["Game.ICComm"]` and `mt.__index`, so the next `JoinChannel` userdata gets the metatable (step 4). The rest of the ICComm path (addenda 1 and 2) is already proven, so the server does not change. Evidence: 0x14050a3c0 line 364, 0x1406a4500, 0x140058bf0, 0x140764050, 0x140056ab0. Not run live.
2. **If `require "ICComm"` itself fails**, Lua reports "module 'ICComm' not found" through the addon's error path, which is loud. Then fall back to the options below.
3. **Typed command through `ChatSystemLib.Command`** (ClientCheat; docs/research/2026-10-14-slash-commands.md). Works, but the answers come back as System chat lines, so it is visible in chat.
4. **Server push through a chat channel** (`ChatSystemLib.PostOnChannel` on the server side, the `ChatMessage` event on the addon side). Likely visible in a chat tab unless a hidden channel type exists. Not verified; no decompiled path shows a hidden type.
5. **`GameLib.ReportBug`** (one-way bug report, already the Field Kit's fallback). No reply path.
6. **`Event_FireGenericEvent`-style bridges.** Client-internal only; no decompiled path from a server message reaches them. Not recommended.

### Proven, read, inferred, not run

* **Proven by decompiled code** (addresses above): the registry key and `__index` setup in the opener; the metatable assignment in `JoinChannel` by `lua_setmetatable`; the `package.preload` registration; the single reference to the opener; the `ICCommLib` global being created unconditionally; the shipped UI lacking `require "ICComm"`.
* **Read, not traced:** `FUN_14018b280(1)` (if it returned 0 the registration would be skipped; not expected); `FUN_140538fd0` (the caller of the library-set constructor, the session setup); the `+0xb09` flag (in the callback helper 0x1400f3040, off the metatable path).
* **Inferred:** that the owner's session never loads the `ICComm` module, because no code path does and the symptom matches exactly. Lua 5.1 `require` checking `package.preload` before the file loaders is standard, and the Field Kit's other `require` lines rely on it.
* **Not run:** the Unicorn oracle was not used. The metatable question needs a full Lua state (session, registry, preload table) under emulation, which the oracle does not build. A live client test confirms it: add `require "ICComm"` before the join and check the join completes, or `pcall(require, "ICComm")` and then check the channel's methods.

## Addendum 2026-10-23 (4): the send queue and its token bucket (bez-9l2w)

**Question.** After the Field Kit connected, the owner's client (WildStar64.exe 1.7.8.16042) put exactly two
messages on the wire, the hello (113 bytes of packet, about 98 characters of text) and a `client.error`
request (812 bytes of packet, about 797 characters), 130 ms apart. Every later request (op `news`, about 40
characters) never arrived, although `SendMessage` returned a non-zero id. What holds the third message back?

Labels: **[run]** proven by running code, **[read]** read from the decompile or the disassembly (addresses are
VAs; the exported functions are in the RE workspace's `decomp/`), **[inferred]** follows from the code but was
not observed. Nothing in this section was run in a live client.

### The send path, in the order a message takes

1. `channel:SendMessage` (0x1406a47d0) **[read]** checks the text (rule 27) and the ready flag, then calls
   0x140631240 with the channel id (+0x18), the channel type (+0x28) and the text. It returns the new message
   id (a counter, DAT_140c65c14 + 1, made in 0x14062fcb0).
2. 0x140631240 **[read]** appends a 0x20-byte record (message id, channel id, narrow text, recipient) to a
   deque. There is **one deque per channel type** (a map at manager+0xa8 keyed by the type, found by
   0x140631600), not one per channel. The record keeps the text and its length (a ref-counted narrow string,
   length at text-8).
3. The flush, 0x140630580 **[read]**, is called once per world update from 0x14053a990 (the call at 0x53ac90;
   that update skips it only on a frame where its +0x7328 flag is set). It walks the deques. For each
   non-empty deque it takes the type's **upload bucket** (map at manager+0x50, found by type) and sends records
   from the front, **in order**, while both buckets allow it. The send is `FUN_1403f4740(session, 0x54B, record)`
   at 0x140630726 (ClientICCommMessage). When a gate says no, the loop `break`s and the record stays at the
   front: nothing is dropped, and nothing behind it can pass (head-of-line blocking per type).

### Q1. The buckets: capacity, rate, unit, source

There are two kinds of bucket, both refilled by the same routine, 0x1407a00f0.

**The refill routine (0x1407a00f0) [read, disassembly 0x7a00f0 to 0x7a017e].** The bucket is a struct with
`max_message` at +8, `capacity` at +0xc, `tokens` at +0x10 and `last` at +0x14 (a millisecond stamp). The clock,
DAT_140c636a8, is written only by 0x18cd50: a performance-counter reading divided by the ticks per millisecond
(the divisor is set in 0x18ccf0 as (frequency + 500) / 1000), so it is **milliseconds** (read; the unit of the
divisor is inferred from that expression). The routine:

* `dt = now - last`; `add = (int64)( (float)capacity * ((float)dt * 0.001f) )` (the float constant at
  0xb79d04 is 0.001; the 9.22e18 at 0xb7a1e8 is only the unsigned-conversion bias). So the nominal rate is
  **capacity per second**.
* If `tokens <= capacity`, `dt >= 0` and `dt * 0.001 <= (capacity - tokens) / capacity`: `tokens += add` and
  `last = now`. The increment is **truncated to a whole number and `last` is moved to now even when the
  increment is 0** (0x7a0164 to 0x7a0173 store `last` unconditionally).
* Otherwise (more time has passed than the deficit needs, or `tokens > capacity`): `tokens = capacity`,
  `last = now`. That is the only full refill.

**Consequence [inferred from the above]:** called every frame, the bucket gains `floor(capacity * frame_ms /
1000)` per frame. For a capacity of 100 that is `floor(0.1 * frame_ms)`: 1 per frame at 10 to 19 ms frames (about
60 per second at 60 fps, 100 at 100 fps), 3 per frame at 33 ms (90 per second), and **0 per frame below 10 ms,
that is above 100 fps, forever**, because every call advances `last` and a fraction is never carried over.

**The per-type upload bucket.** Built in the manager constructor 0x14062fdc0 **[read]**, values from
GameFormula rows through 0x140200220 (`+4` is `dataint0`, `+8` is `dataint01`; the rows below are from the
extracted `GameFormula.tbl`, read with `tools/tbl_extractor`, 1217 records):

| Type | Upload capacity | Source | Download capacity | Source |
|---|---|---|---|---|
| 1 Global (our channel) | **100**, starts at 100 | row 1058 (0x422) `dataint0` = 100 | 1000 | row 1058 `dataint01` = 1000 |
| 2 Group | 4000 divided by the group size | row 1211 (0x4bb) = 4000; the flush divides it by the member count | none made | |
| 3 Guild | 1000 | row 1212 (0x4bc) `dataint0` = 1000 | 1000 | row 1212 `dataint01` = 1000 |

`max_message` is row 1213 (0x4bd) = 50000 for every bucket (the same row as text rule 27). Each constant has a
fallback in the code when the row is missing (100, 1000, 4000, 1000, 500000).

**The unit is characters of the narrow text, which is bytes for our JSON** **[read]**: the flush
(0x1406306c0 to 0x630712) takes the record's text length (the field at text-8), clamps it to a signed int, and
that is the cost. The conditions, in order, are:

1. the **global count bucket** has a token (see below);
2. after a refill, the type bucket's `tokens > 0` (`jle` at 0x6306ff), **not** `tokens >= cost`;
3. `max_message >= cost` (`jb` at 0x630709);
4. then `tokens -= cost`, and **if the result is negative the cost is subtracted a second time**
   (`sub eax, r11d; jns; sub eax, r11d` at 0x63070f to 0x63071b; the decompile shows the same).

So the bucket is a debt bucket: any message goes while the balance is positive, and one that overdraws costs
**twice** what it weighs. The next message waits until the balance is above zero again.

**The global count bucket** is the same structure at manager+0x90 **[read]**: capacity row 1218 (0x4c2) = 25,
`tokens` starting at **0**, and one token per message. Its first refill after an idle period finds a huge `dt`,
takes the full-refill branch and gives 25. It then drains by 1 per message and refills by
`floor(25 * frame_ms / 1000)` per frame, which is 0 below 40 ms frames. It is **not** what stopped the third
message (about 23 tokens were left), but it means a sustained stream of more than about 25 messages without a
pause of a second or more with an empty queue also stops at normal frame rates. Both buckets are refilled only
while their queue is non-empty (the refill calls sit inside the loop's non-empty test) and by
`GetUploadCapacityByType`, see below.

**Where the numbers come from [read]:** constants in the client's own `GameFormula.tbl` (rows 1058, 1211, 1212,
1213, 1218) read once when the manager is made. The writers of the bucket fields I found are the constructor, the
refill routine, the spend in the flush and the group divisor in the flush. **No network handler writes them**; I
did not search every store in the executable, so "the server cannot raise it" is read, not proven. There is no
ICComm message that sets a capacity among the nine, and ServerICCommChannelJoin carries only the type, id and name.

**GetUploadCapacityByType / GetDownloadCapacityByType (0x1407641f0 / 0x140764260; table 0x140b76210) [read].**
They take an optional channel type (default 1, Global) and return the **current token balance** of that type's
upload (0x1406304a0) or download (0x140630510) bucket as a number, after running the refill routine on it
(0x630503 to 0x630508). The balance can be negative. 0 is returned when the type has no bucket. The download
variant returns 0 when its first argument is a number (0x764292 to 0x7642a0), so only the upload one is useful;
for an addon it answers: *how many bytes can I send now*. Calling it runs the refill, so calling it **every
frame** would do to the bucket what the flush does (truncate, move `last`); once a second is safe (a 1000 ms `dt`
adds exactly 100).

**What the two messages spent [inferred; the text lengths are estimated from the packet sizes: the packet carries
8 + 4 bytes of ids, the length prefix and the empty recipient, so about 14 bytes more than the text]:**

| Step | Balance before | Cost | After |
|---|---|---|---|
| Start | 100 | | 100 |
| hello, about 98 characters | 100 | 98 | 2 (not negative, no doubling) |
| 130 ms later (about 8 frames at 60 fps) | 2 | refill about +8 | about 10 |
| `client.error`, about 797 characters | 10 (above 0, so it goes) | 797, overdraws, so 797 twice | **10 - 797 - 797 = about -1584** |

This reproduces the observation: the second message passes only because the balance is above 0 (not because it
fits), which is why the pair went out 130 ms apart. A hello of 100 or more characters would already have put the
error report behind a wait.

**How long until a 40 character message can go [inferred; depends on the frame rate, which I do not know for the
owner]:** it needs the balance above 0, that is +1585.

| Frame rate while the message waits | Gain per second | Wait |
|---|---|---|
| ideal (no truncation) | 100 | about 16 s |
| 30 fps (33 ms frames, 3 per frame) | 90 | about 18 s |
| 60 fps (16.7 ms frames, 1 per frame) | 60 | about 26 s |
| above 100 fps (frames under 10 ms) | **0** | **never** while the queue stays non-empty |

There is one other way out: no refill call at all for longer than `(capacity - balance) / capacity` seconds, here
(100 + 1584) / 100 = **16.8 s**; the next refill then takes the full-refill branch. While a message is queued the
flush calls the refill every frame, so this cannot happen to a message that is already waiting; it happens to a
request that is first sent after 17 s of silence (it goes out at once).

### Q2. What ServerICCommMessageResult (0x140630e50) does [read, whole function]

It reads the packet struct (channel id uint64 at +0, message id uint32 at +8, result at +0xc), hashes the channel
id and looks it up in the manager's **channel-by-id hash map** (the map the join handler 0x140630930 fills: key =
the id from ServerICCommChannelJoin, value = the channel record). If the id is **not** in the map it sends
ClientICCommChannelNotJoined (0x0549) and returns. If it is, it walks the channel's wrapper list (+0x30, next
+0x78) and calls the Lua send-result function of each with the format `Lii` (0x9f6324). The callback receives
`(self, channel, result, messageId)` (the order the handler pushes: result from +0xc, then message id from +8;
read from the push order, not called). That is all:

* It does **not** release in-flight state, refill tokens, advance a queue or touch a bucket. The flush has no
  "waiting for ack" state: a record leaves the deque when it is sent (0x630769 to 0x6307b2), not when it is
  acknowledged.
* There is **no limit on messages awaiting an ack**, because nothing counts them.
* The lookup is by **channel id only**; the message id is passed to Lua and not looked up. Our ack (channel id
  from the join, message id echoed, result 1) matches what the handler needs, because `FieldKitHandler` uses the
  same id for the join and the ack. A wrong channel id would make the client answer with
  ClientICCommChannelNotJoined, which the server log would show. The ack cannot be the reason a later message is
  held back.

### Q3. Other gates on the flush [read]

* A **per-type FIFO**, so a head that cannot go blocks the messages behind it, but not other types.
* The **global count bucket**, then the **type bucket** (above). Nothing else is tested between the deque and the
  send: no ready-flag test (it is tested in `SendMessage`, once, when the text is queued), no timer, no check that
  the world was entered (the world update runs the flush on every frame except one with the +0x7328 flag), and no
  wait for the Lua send-result callback or for an ack.
* `SetThrottledFunction` (0x1406a4a00) stores a function name like the other setters. **No call to a throttled
  callback appears in the flush, in `SendMessage` or in the result handler.** I did not search the whole
  executable for the slot's reader, so whether it ever fires is not established (it does not fire from the code
  that holds the queue).
* The disconnect routine (0x140630340) clears the ready flags and answers NotJoined. Whether the buckets are
  rebuilt for a new world session was not traced; the constructor 0x14062fdc0 builds them, so a relog would start
  at 100 again **[inferred]**.

### Q4. The most likely reason, and what to change

**Most likely [code read; the owner's numbers inferred]:** the third message is not lost, it is queued behind a
token bucket that the 812-byte `client.error` request drove about 1580 bytes into debt. The client's upload
bucket for the Global channel type holds 100 and refills at 100 per second **in whole tokens per frame**, a send
needs only a balance above zero, and an overdraft costs double. At 60 fps the debt takes about 26 s to repay, and
above 100 fps the per-frame increment truncates to 0, so it is never repaid while the message waits. That fits "no
message in two minutes" only if the owner's frame rate was above 100 (or the waits stacked); at 60 fps the message
should have arrived after about half a minute and the server log would show it. **This is the weakest link: the
frame rate and the real text lengths are not known, and nothing was run live.** The check that decides it costs
one line in the addon (below).

**Still unproven:** (a) that the owner's frame rate makes the increment 0; (b) the exact lengths of the hello and
the error text; (c) that the type key of our channel is 1 (stored by the constructor 0x14062fb50, whose argument
I did not trace; Global is 1 in the enum); (d) that no other writer changes the bucket fields; (e) whether the
buckets survive `/reloadui` (channels do; the buckets were not traced); (f) all of it in a live client.

**The server does not need to change to unblock the client.** The ack is not part of the flush, the capacities
are client constants, and no server message sets them. Small things the server can do:

* Keep the ack (the callback and the not-joined check use it); do not add retries for it.
* Answer `hello` with the budget (for example `"maxBytes": 96`) so the addon does not hard-code it, and accept a
  request in several parts (`"part": n, "of": m`) if the addon splits error reports.
* Log the arrival time and size of each ClientICCommMessage at debug level, so a stall can be told from a drop.

**What the addon must do differently** (capacity 100, 100 per second, cost = text length, a send needs a balance
above 0, an overdraft costs twice):

1. **Make every message at most 96 bytes** of text, including the hello. A message over 100 bytes can never fit
   the bucket and always overdraws. Shorten the hello (move the display name and protocol list to a second small
   message, or leave them to the server) to 80 bytes or less.
2. **Never send `client.error` as one message.** Truncate the error text so the whole message is at most 96 bytes
   (about 60 characters of text plus the op and a counter), or split it into parts of at most 96 bytes, one per
   second. One 797 character message costs 1594 and a 16 to 26 s lockout; eight parts of 96 cost 768 and about
   8 s, and a request sent in between is not behind a debt.
3. **Pace the sends with the bucket, not with the ack.** Keep the addon's own outgoing queue. Once a second (an
   ApolloTimer, not per frame) read `ICCommLib.GetUploadCapacityByType(ICCommLib.CodeEnumICCommChannelType.Global)`
   and send the next message only when that number is **at least the message's length**. The balance then never
   goes negative, nothing is doubled, the client's own queue stays empty (so the flush stops calling the refill
   every frame and the once-a-second call gives the exact 100 per second whatever the frame rate), and a message
   is never held where the addon cannot see it. The sustained rate is about one 96-byte message per second, or two
   to three of about 40.
4. **Do not call `GetUploadCapacityByType` per frame**, and do not wait for `SetSendMessageResultFunction` before
   the next send: the ack is not a gate. Use the callback only to match a reply to its request.
5. **Add the diagnostic in the same change:** write the capacity to the link's notes once a second for the first
   60 seconds after the join, and the length of every send. The owner's next test then shows the case: a number
   that climbs by about 60 to 100 per second (the debt theory at 60 fps or less); a negative number that does not
   move (the zero-increment case, a frame rate above 100; lowering the frame limit in the options would free the
   queue, and the paced design would not have created the debt); or a positive number with the message still
   missing (the theory is wrong and the cause is elsewhere).
6. **Treat an unanswered request as queued, not lost:** the 12 s request timeout (`Config.RequestTimeout`) is
   shorter than the 16 to 26 s the debt takes to repay, so the addon reported failure for messages the client
   would still send later. With the pacing above the timeout can stay at 12 s.

**Recovery for the current stuck session:** the queue cannot be flushed from Lua. A relog is the only reset I can
name, and only if the world session builds a new manager **[inferred]**. Waiting 17 s does not help while a
message is already queued.
