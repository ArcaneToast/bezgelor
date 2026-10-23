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
