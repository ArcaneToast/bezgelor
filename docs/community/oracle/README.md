# The client oracle: check your server's packets against the WildStar client's own parser

*A Bezgelor community resource. Bezgelor is a WildStar server emulator written in Elixir. This
page describes a technique any WildStar emulator project can use. Our own tools for it are in
[`tools/community/oracle/`](../../../tools/community/oracle/). How Bezgelor uses it day to day is
in the [Bezgelor client-oracle guide](../../testing/client-oracle.md).*

**Standing on NexusForever's shoulders.** This technique only works because the
[NexusForever](https://github.com/NexusForever/NexusForever) project spent years mapping WildStar's
network protocol first. Their message models, opcode names and field semantics are the starting
point for nearly every layout the oracle checks, and the names used throughout this page are
theirs. The oracle does not replace that work. It is a way to confirm it against the client's own
parser, and to carry it further. Everything it surfaced for us while porting is written up in
[section 11](#11-case-studies-what-it-surfaced-while-porting), including the cases where
our own code was the one that needed changing.

**In short:** the retail client has a deserializer ("unpack function") for every message a
server sends it. We load `WildStar64.exe` into a CPU emulator and call the deserializer for a
message on the exact bytes our encoder produced. Then we read back three things: the return code,
how many bits the client consumed, and the struct it filled in. A test passes only when the client
accepts the whole packet, and fails when the same packet has its last byte cut off. Each check
needs no running client, no game data and no network, and takes about a tenth of a second. While
porting NexusForever's messages to Bezgelor it surfaced layouts we had invented outright, a flaw in
our own bit writer, and a few places where the client's field widths differ from NexusForever's
current models (section 11).

Contents:

1. [Why emulator packet bugs are silent](#1-why-emulator-packet-bugs-are-silent)
2. [Architecture](#2-architecture)
3. [Recovering the message table from the binary](#3-recovering-the-message-table-from-the-binary)
4. [Calling an unpack function under emulation](#4-calling-an-unpack-function-under-emulation)
5. [Accept and reject rules, and why the truncation test matters](#5-accept-and-reject-rules-and-why-the-truncation-test-matters)
6. [Reading the decoded struct](#6-reading-the-decoded-struct)
7. [Limitations](#7-limitations)
8. [Performance](#8-performance)
9. [Reproducing it with your own client](#9-reproducing-it-with-your-own-client)
10. [Integrating with a test suite (any language)](#10-integrating-with-a-test-suite-any-language)
11. [Case studies: what it surfaced while porting](#11-case-studies-what-it-surfaced-while-porting)
12. [Porting to another client build](#12-porting-to-another-client-build)
13. [Reference: addresses and layouts](#13-reference-addresses-and-layouts-build-17816042)

Throughout, **verified** means we checked a claim against the binary, the decompiled code or a
run of the tool. **Inferred** marks our interpretation where we have not confirmed it.

---

## 1. Why emulator packet bugs are silent

WildStar messages are bit-packed. Fields have arbitrary widths (3, 6, 15, 17 bits, ...). They
are written least-significant bit first with **no byte alignment between fields**, and the
message is padded to a byte only at the very end. One field with the wrong width shifts every
later field. Nothing in the format announces the error: there is no per-field tag, no
checksum and no length per field.

Here is what the client does with a bad message (all verified in the client's message
dispatcher, `0x140331990`, and its log strings):

| What went wrong | What the client does | What the server sees |
|---|---|---|
| The unpack function returns a failure HRESULT | Logs `Malformed Packet: unPackFromStreamFn failure : <id, name>`, skips to the message's declared end, drops it | Nothing |
| The message id isn't registered | Logs `Malformed Packet: Unknown Message: ...` | Nothing |
| The message is too large | Logs `Malformed Packet: bad Message size: [%u>%u] ...` | Nothing |
| A field is shifted but every read still succeeds | Accepts the message with garbage values | Nothing |
| The message parses but the client isn't in a state to handle it | Logs `Unhandled network message ...` | Nothing |

The fourth row is the worst. The client happily accepts a misaligned message, and you see the
effect much later: a quest log that comes up empty, a cooldown that never shows, a unit that
spawns at the wrong place. Unless someone reads the client's log after each session, the
server never learns that a message was dropped.

Emulators such as NexusForever took their layouts from packet captures and careful work, then
checked them by playing, because that was the only reference available. That is an excellent way
to get a server running, and it is how most of the protocol was mapped. It cannot tell you about
widths that happen to work for the values seen in play, fields that are always zero, or messages
nobody has looked at closely. (Section 11 lists some places where the client's widths differ from
NexusForever's current models.) Testing a server against its own reader does not help either: a
symmetric flaw in writer and reader cancels out.

The client binary is the final word on what the client accepts, so the oracle asks it
directly.

## 2. Architecture

```
          your server's encoder                       private RE workspace (never published)
  ┌──────────────────────────────────┐        ┌──────────────────────────────────────────────┐
  │ ServerFoo{...} ── write ──► bytes│        │ WildStar64.exe (your own copy, 1.7.8.16042)  │
  └──────────────┬───────────────────┘        │        │                                     │
                 │ payload (bits after the    │        │ extract_message_table.py            │
                 │ 16-bit id; no frame, no    │        │ (pefile + capstone, ~4 s)           │
                 │ encryption)                │        ▼                                     │
                 ▼                            │ message_table.csv                            │
  ┌──────────────────────────────────┐        │   id, struct_size, size/pack/unpack fn, ...  │
  │ test: accepts?(id, payload)      │        └──────────────────┬───────────────────────────┘
  │       accepts?(id, cut(payload)) │                           │ lookup id -> unpack_fn
  └──────────────┬───────────────────┘                           │
                 │ spawn: python oracle.py exe id hex            │
                 ▼                                               ▼
  ┌──────────────────────────────────────────────────────────────────────────────────────────┐
  │ oracle.py (Unicorn x86-64)                                                               │
  │   map PE image at 0x140000000 ─ map stack / heap / data / return-sentinel pages          │
  │   build reader {buffer obj, cur ptr, bit offset} over payload + 16 zero bytes            │
  │   hook: arena alloc ─► bump allocator;   reader slow path ─► "read far past the end"     │
  │   call unpack_fn(rcx=reader, rdx=arena, r8=out struct)   until it returns to int3        │
  │   read back: EAX (HRESULT), reader cur/bit (consumed bits), out struct bytes             │
  └──────────────┬───────────────────────────────────────────────────────────────────────────┘
                 ▼
     HRESULT=0x00000000 consumed_bits=167 of 168  struct(28 bytes): ...  verdict: accepted
```

What the parts are:

- The **message table** is recovered once per client build, from the binary alone (section 3).
- The **oracle** is a single Python script, about 260 lines with comments. It runs the
  client's code for one message on one payload (section 4).
- The **verdict** is applied to the oracle's output by the script or by your test helper
  (section 5).
- **Ghidra** is optional. It is only needed when you want to *read* a message's decompiled
  unpack function to learn its layout. The oracle itself needs only Python.

## 3. Recovering the message table from the binary

The table holds, for every message id: the struct size and the addresses of its size, pack and
unpack functions. The tool is
[`extract_message_table.py`](../../../tools/community/oracle/extract_message_table.py).

**Where it comes from (verified).** During static initialisation, the client registers every
network message with a message manager through a virtual call. The call goes to vtable slot 0,
implemented at `0x1403309a0`:

```
mgr->Register(id, structSize, sizeFn, packFn, unpackFn, flag)
```

Under the Microsoft x64 calling convention, the arguments are:

| Argument | Location |
|---|---|
| `mgr` | `rcx` |
| `id` | `rdx` |
| `structSize` | `r8` |
| `sizeFn` | `r9` |
| `packFn` | `[rsp+0x20]` |
| `unpackFn` | `[rsp+0x28]` |
| `flag` | `[rsp+0x30]` |

All the calls sit in two very large static-initialiser functions, at `0x14006c290` and
`0x1400a8190`. Both start the same way: they point the message-name table (`0x140c65828`) at its
data and set the maximum message id to `0xd2f`. Then they register messages back to back. In
decompiled form a call looks like this (shown only to illustrate the shape):

```c
(**(code **)*mgr)(mgr, 0x76, 8, 0, 0, Msg_0076_ServerAuthEncrypted_unpack, 0);
```

**How it is extracted.** The code between the calls is straight-line constant loading (`mov
reg, imm`, `lea reg, [rip+disp]`, `xor reg, reg`, stores to `[rsp+N]`). So no decompiler is
needed:

1. Get each function's end from the PE exception directory (`.pdata`).
2. Disassemble the function with capstone.
3. Track symbolically which constant each register and outgoing stack slot holds.
4. At each `call qword ptr [rax]`, record a row from `rdx`, `r8`, `r9` and the stack slots
   `0x20`, `0x28` and `0x30`.
5. After each call, forget the volatile registers (`rax`, `rcx`, `rdx`, `r8`-`r11`).

**Result for build 1.7.8.16042 (verified):**

- 1,132 registrations, 1,132 unique ids, none unresolved.
- 731 server→client (unpack only), 366 client→server (pack only), 35 in both directions.
- 462 distinct unpack functions and 203 distinct pack functions. Many ids share one function
  because their layouts are identical. For example, `0x0076` ServerAuthEncrypted and `0x03dc`
  share an unpack function.
- 938 of NexusForever's 942 opcodes match a registered id. The tool joins NexusForever's names
  from `GameMessageOpcode.cs` when given the file.
- Some ids are `0x10000` or above (`0x10000`-`0x10402`, 13 rows). The dispatcher ORs `0x10000`
  into the id when a field of the connection object equals 1. *Inferred:* this is a second id
  space for a different connection type.
- The `flag` column is 0 for 1,119 rows, 1 for 11 and 3 for 2. *Its meaning is unknown.*
- The run takes about 4 seconds. A rerun is byte-identical.

Columns: `id_hex, id, nf_name, direction, struct_size, size_fn, pack_fn, unpack_fn, flag,
reg_site`. Addresses are absolute (image base `0x140000000`). An empty cell is a NULL pointer.

The table contains addresses and sizes, not client code. Still, it is derived from the binary
and specific to your copy, so treat it as private workspace data and regenerate it locally
rather than sharing it.

## 4. Calling an unpack function under emulation

The tool is [`oracle.py`](../../../tools/community/oracle/oracle.py).

### 4.1 How the client calls it (verified in the dispatcher `0x140331990`)

For each incoming message, the dispatcher does the following:

1. Reads a 32-bit value (*inferred:* the message length) and the 16-bit id from the bit
   reader.
2. Looks up the registration entry for the id.
3. Checks the length against a per-message limit (*inferred* from the comparison and the
   `bad Message size` / `Message size exceeds limit!` log strings).
4. Allocates the message struct from the message arena (`0x1403374e0(arena, entry->structSize)`).
5. Calls the entry's unpack function (the entry holds the struct size at `+0x08` and the
   unpack pointer at `+0x20`):

```
HRESULT unpack(Reader *reader /*rcx*/, Arena *arena /*rdx*/, void *msgStruct /*r8*/);
```

A negative HRESULT means the dispatcher logs `unPackFromStreamFn failure`, skips the remaining
bytes and returns. Unpack functions themselves return `0x80004005` (E_FAIL) when given a NULL
struct. Otherwise they return the result of their last field read. A typical one reads three
fields: two 32-bit and one 1-bit:

```c
r = ReadBits(reader, out + 0, 32); if (r >= 0) { r = ReadBits(reader, out + 4, 32);
if (r >= 0) r = ReadBits(reader, out + 8, 1); } return r;
```

The read-bits helper is `0x14006c090`. Ghidra shows it with two parameters, but every call site
passes three: reader, destination and bit count. *Inferred:* the bit count arrives in `r8` and
the helper passes it straight through to the extraction routine.

### 4.2 The reader object (verified from `0x14006c090` and the dispatcher)

| Offset | Type | Meaning |
|---|---|---|
| `+0x08` | u32 | Bytes consumed. The client updates it; the oracle doesn't rely on it |
| `+0x10` | ptr | Buffer object. Its `+0x20` is the end-of-data pointer. NULL forces the slow path |
| `+0x18` | ptr | Current byte |
| `+0x20` | u64 | Bit offset within the current byte (0-7). Bits are taken LSB-first from a little-endian load |

**Fast path (verified):** if `end*8 - cur*8 - bitOffset >= 64`, the helper reads inline from a
64-bit load at `cur`. Otherwise it calls a slow path (`0x140336d60`) that deals with buffer
boundaries and refills.

### 4.3 The emulated machine

| Region | Address | Contents |
|---|---|---|
| Image | `0x140000000` | `pefile.get_memory_mapped_image()`: sections at their RVAs, as the loader maps them. The image goes at its preferred base, so no relocations are needed |
| Stack | `0x10000000` (2 MiB) | `rsp` starts at `+0x100000`, holding a return address. The space above it is mapped, so the callee's 32-byte home area is valid |
| Heap | `0x20000000` (2 MiB) | Bump allocator for the arena stub |
| Data | `0x30000000` (2 MiB) | Buffer object at `+0`, reader at `+0x100`, arena object at `+0x800` (never read), payload at `+0x1000`, output struct at `+0x100000` (zeroed) |
| Return sentinel | `0x40000000` | One `int3` byte. Emulation runs until `rip` reaches it |

The payload is followed by **16 zero bytes**. This keeps every read of a correct packet on the
fast path: any read that starts before the payload's end has at least 128 bits of headroom.

**Stubs and hooks.** A code hook covers only the window `0x140336000`-`0x140338000`, so it costs
almost nothing:

- **Arena allocator `0x1403374e0`** is replaced by a bump allocator. The hook reads the size
  from `rdx`, returns a 16-byte-aligned pointer in `rax` and emulates `ret`. Unpack functions
  call it for variable-length arrays.
- **Reader slow path `0x140336d60`**: reaching it means the client tried to read at least 64
  bits past the payload's end. The oracle stops and reports an error, which counts as a
  rejection.

Nothing else is stubbed. **Imports are not resolved**: the import address table holds the raw
values from the file, so an unpack function that called a DLL would fault. **Globals that the
client fills in at runtime read as zero**, because no static initialiser has run. Neither
problem has come up in the unpack functions Bezgelor's oracle tests exercise (about 160 tests
covering the messages Bezgelor sends). A fault, or running out of the 10-million-instruction budget, is
reported as a tool error.

**Reading results back:**

- **HRESULT** = `eax` when execution reaches the sentinel.
- **Consumed bits** = `(reader.cur - payloadStart) * 8 + reader.bitOffset`, read from the reader
  object after the call. The counter at `+0x08` isn't used.
- **Struct** = `struct_size` bytes at the output address. Pointers inside it (for example to an
  arena-allocated array) are emulator addresses such as `0x20000000`.

### 4.4 Example runs (verified, real output)

```
$ oracle.py WildStar64.exe 100 0800
msg 0x0100 ServerResurrectionState unpack=0x14008e6d0 HRESULT=0x00000000 consumed_bits=9 of 16
struct(8 bytes): 0000000004000000
verdict: accepted

$ oracle.py WildStar64.exe 100 080000000000000000        # NexusForever's model today: RezType as 64 bits
msg 0x0100 ServerResurrectionState unpack=0x14008e6d0 HRESULT=0x00000000 consumed_bits=9 of 72
struct(8 bytes): 0000000004000000
verdict: rejected: client consumed 9 of 72 bits (packet too long)
```

The payload is the message body only: everything after the 16-bit message id. Strip the frame
header (`u32 size, u16 id`) and any encryption wrapper (for example ServerRealmEncrypted) first.
The wrapper messages are registered messages too, with unpack functions of their own, so you can
check them separately.

## 5. Accept and reject rules, and why the truncation test matters

**Accepted** = `HRESULT == 0` **and** `consumed <= total` **and** `total - consumed < 8`.

| Rule | Why |
|---|---|
| `HRESULT == 0` | The client didn't reject a value or a length outright |
| `consumed <= total` | The client didn't read past what we sent. **The emulated buffer is zero-padded**, so a packet that is too short does *not* fail inside the client code. The client reads zeros and returns S_OK. Truncation shows up only as `consumed > total` |
| `total - consumed < 8` | Everything we sent was read except the final byte's padding. A whole unread byte means the packet is too long: an extra field, or a field wider than the client reads |

**Every test should check two things:** the packet is *accepted whole*, and it is *rejected
when its last byte is cut off*.

```
assert accepts?(id, payload)            == ok
assert accepts?(id, payload[0 .. -2])   == error
```

The second assertion matters because of how the first rule failed us. Bezgelor's first version
of the oracle allowed `consumed > total`. Meanwhile our `PacketWriter.to_binary` silently dropped
the pending partial byte of every packet whose bit length wasn't a multiple of 8. A 67-bit
ServerStoreCategories went out as 64 bits. The oracle read the missing 3 bits as padding zeros
and passed it, while the real client logged it as malformed. Fixing the rule made the oracle
fail 4 of the 19 packets tested at the time, and fixing `to_binary` made all 19 pass (Bezgelor
commit `d115415`).

The cut-off check proves that the rule is enforced and that **the client actually reads into the
final byte**. If removing a byte still passes, the test is checking nothing.

When a packet is rejected, the failure mode tells you where to look:

```
consumed 9 of 72 bits              -> we write 63 bits the client never reads (too wide / extra field)
read 167 bits but only 160 sent    -> we write too little (too narrow / missing field / dropped tail)
reader slow path hit               -> we're short by more than 64 bits, usually a count read as huge
                                      (e.g. a bit-shifted u32 count makes the client loop over
                                      a phantom array)
HRESULT 0x8xxxxxxx                 -> the unpack function rejected a value or length itself
```

## 6. Reading the decoded struct

The verdict checks that the client parses the packet and how much of it. It does **not** check
that the client got the values you meant. The struct dump covers that.

**Example (verified, re-run for this write-up).** ServerPathInitialise has this layout:

```
path 3 bits, 4 x u32 XP, unlocked mask 4 bits, float
```

That is 167 bits, padded to 21 bytes. An old Bezgelor version flushed to a byte boundary before
the float, a one-bit shift mid-packet. That version is 168 bits, which is also 21 bytes:

```
correct:  consumed_bits=167 of 168  struct: ...01000000 0000f0c1   (float = -30.0)   accepted
flushed:  consumed_bits=167 of 168  struct: ...01000000 0000e083   (float = -1.3e-36) accepted
```

Both pass the consumption rule. Only the struct shows that the float arrived as garbage. Where
a whole-width field follows bit fields and the packet's total length rounds to the same byte
count either way, also assert on the struct. The field offsets come from the decompiled unpack
(`out + 4`, `out + 8`, ...). For ServerPathInitialise, the float is at struct offset `0x18`.

The struct is the client's C++ layout, not the wire layout: fields are naturally aligned, bools
and small enums usually occupy 4 bytes, and arrays are pointers into the emulated heap.

## 7. Limitations

**What it checks:** that the client's own deserializer, for this client build, parses your
server→client payload with S_OK, reads exactly the bits you sent, and produces the field values
visible in the struct.

**What it doesn't check:**

- **Semantics and client behaviour.** A message can parse perfectly and still be wrong for the
  game, for example:
  - a valid but wrong enum value;
  - a unit id the client doesn't know;
  - a message sent in the wrong connection state (`Unhandled network message`) or in the
    wrong order;
  - something the UI then ignores.

  The handlers that act on messages are separate code. The client's game-message handler,
  `0x1403ec6a0`, is a switch over ids `0x61`-`0x972` with 645 non-default cases. Those cases
  are not emulated: they touch the whole game state.
- **Message size limits.** The dispatcher appears to check a maximum size per message before
  calling the unpack function (*inferred*; "Message size exceeds limit!"). The oracle doesn't model that check.
- **Framing, encryption and wrappers.** The oracle sees only the inner payload. Bezgelor covers
  these with a headless test client (see the
  [Bezgelor guide](../../testing/client-oracle.md#the-headless-test-client)).
- **Unpack functions with external dependencies.** An unpack that called an import or relied on
  runtime-initialised globals would fault or misbehave (section 4.3). We haven't hit one.
- **Values the client reads but never validates.** If a field is read at the right width, the
  oracle accepts any value in it.
- **Other client builds.** All addresses are for 1.7.8.16042 (section 12).

**The client→server direction.** The 366 pack-only and 35 two-way messages have pack functions
(and size functions) in the client. Possible approaches, from cheapest to most work:

1. **Messages registered in both directions (35).** The client's unpack can check bytes produced
   by your server's *writer* for that message, if you have one. It doesn't check your *reader*.
2. **Emulate the client's pack function** to generate reference bytes for your reader.
   `oracle.py <exe> <msg_id> --pack <struct_hex>` does this. It:
   - takes the client's input struct, which you lay out from the decompiled pack function;
   - builds a writer object: buffer object at `+0x08`, whose `+0x18`/`+0x20` are the end and
     current pointers, and a bit offset at `+0x10` (verified from the pack functions and the
     float writer `0x14006bd80`);
   - gives it enough room that the slow path (`0x140336470`) is never needed, and stops if it is
     reached;
   - prints the bytes written (JSON `bits`, `payload`) for your reader to decode.

   The per-message work of describing the input struct is what makes this costlier than the
   unpack direction, where the input is simply your bytes. Bezgelor's
   `test/client_oracle/client_cast_packets_test.exs` uses it for ClientCastObjectiveAbility and
   ClientMoveToCast.
3. **Use the decompiled pack function as documentation** for your reader's layout. This is what
   Bezgelor does today. Then test your reader against bytes written to that layout.

## 8. Performance

Measured on a 20-thread Linux desktop with Python 3, unicorn 2.1.4 and pefile 2024.8.26:

| Mode | Cost |
|---|---|
| One process per check (`oracle.py exe id hex`) | **≈ 0.13 s** wall (10 runs in 1.28 s). Mostly Python start-up, PE parsing and mapping the 15 MB image. The emulated unpack itself is a tiny fraction |
| `--batch` (one process, fresh emulator per message) | ≈ 23 ms per message (200 messages in 4.7 s) |
| Message table extraction | ≈ 4 s, once per build |
| Ghidra import and auto-analysis (optional) | ≈ 3 min with 16 GB for Ghidra |

Checks are independent, so they parallelise well. Bezgelor's headless client checks each received
batch on all cores, because entering a zone brings hundreds of entity packets. A suite of about
160 protocol oracle tests is not a bottleneck. For much larger volumes, keep one emulator alive and reset
only the data, stack and heap regions between messages. *We haven't needed this.*

## 9. Reproducing it with your own client

You need your own, legally obtained WildStar client, **build 1.7.8.16042** (`WildStar64.exe`,
PE TimeDateStamp `1537224357`, FileVersion `1.7.8.16042`). The SHA-256 of the copy these
addresses come from is
`231bb2bb3fc6c37f3e8a43a0ba965cc3645287bbc6ccad83d073a495c396b3e5`. If yours differs, see
section 12.

**Ground rules.** Don't redistribute the client binary, decompiled client code or extracted
client data, and don't commit them to your project. Our tools contain only addresses, structure
offsets and our own code. Keep the Ghidra project, `decomp/` and `message_table.csv` in a private
workspace.

**Minimal path (Python only, about 5 minutes):**

```bash
# 1. Tools
python3 -m venv ~/wildstar-re/venv
~/wildstar-re/venv/bin/pip install unicorn pefile capstone     # tested: 2.1.4 / 2024.8.26 / 5.0.7
cp tools/community/oracle/*.py ~/wildstar-re/

# 2. The message table (add NexusForever's GameMessageOpcode.cs for a name column)
~/wildstar-re/venv/bin/python -I ~/wildstar-re/extract_message_table.py \
    /path/to/Client64/WildStar64.exe ~/wildstar-re/message_table.csv \
    /path/to/NexusForever/Source/NexusForever.Network/Message/GameMessageOpcode.cs
# -> rows 1132 unique ids 1132 dups 0 unresolved 0 NF matched 938 NF total 942

# 3. Check a payload (message id and payload in hex)
~/wildstar-re/venv/bin/python -I ~/wildstar-re/oracle.py \
    /path/to/Client64/WildStar64.exe 100 0800 --table ~/wildstar-re/message_table.csv
# -> HRESULT=0x00000000 consumed_bits=9 of 16 ... verdict: accepted
```

`--table` defaults to `message_table.csv` next to `oracle.py` or `$WS_MESSAGE_TABLE`. Exit status:

| Status | Meaning |
|---|---|
| 0 | Accepted |
| 1 | Rejected |
| 2 | Tool error: unknown id, no unpack function, emulation fault |

`oracle.py` is a cleaned-up copy of the script Bezgelor's test suite runs. Its first two output
lines are the same, so it works as a drop-in replacement: all 162 of Bezgelor's protocol oracle
tests pass with it (verified).

**Reading layouts (optional, adds Ghidra).** To see *why* a packet is rejected, read the
client's unpack function. You need Ghidra 12.x (headless) and JDK 21.

```bash
cp tools/community/oracle/{env.sh.example,ghidra_import.sh,ghidra_export.sh,ExportMessages.java} ~/wildstar-re/
cd ~/wildstar-re && cp env.sh.example env.sh && $EDITOR env.sh     # JAVA_HOME, GHIDRA_HOME, RE_ROOT, WS_EXE, PY
./ghidra_import.sh                                  # import + auto-analysis into $RE_ROOT/project
NF_OPCODES=/path/to/GameMessageOpcode.cs ./ghidra_export.sh 0x14006c090,0x140331990
# -> $RE_ROOT/decomp/msgs/<id>_<name>_{unpack,pack,size}.c  (1,568 functions), plus the extras
```

In an unpack function, each `ReadBits(reader, out + off, width)` call (Ghidra shows it as
`FUN_14006c090(param_1, param_3 + off, width)`) is one field: its struct offset and its width in
bits. Loops over a count read just before them are arrays. Calls into other functions are nested
structures.

## 10. Integrating with a test suite (any language)

The contract is small:

1. Encode the message exactly as your server sends it, including the final partial byte. Use
   the same code path; don't add a flush the real path lacks.
2. Strip the frame and the 16-bit id.
3. Call `oracle.py exe <id hex> <payload hex>`: exit status 0, 1 or 2, plus the
   `HRESULT=... consumed_bits=N of M` line. Or keep one `--batch` process and exchange JSON lines.
4. Assert accepted whole and rejected when cut off.
5. **Skip, don't fail, when the client isn't present.** The binary can't live in your repository
   or on public CI.

### C# (NexusForever-style) sketch

This sketch hasn't been run. It uses NexusForever's real types (`GamePacketWriter`, `IWritable`,
`MessageAttribute`).

```csharp
// ClientOracle.cs - xUnit helper. Requires: WILDSTAR_CLIENT_EXE, WILDSTAR_ORACLE (path to oracle.py),
// WILDSTAR_ORACLE_PY (python with unicorn/pefile), WS_MESSAGE_TABLE (message_table.csv).
using System.Diagnostics;
using System.Reflection;
using NexusForever.Game.Static.Entity;              // ResurrectionType
using NexusForever.Network.World.Message.Model;     // ServerResurrectionState
using NexusForever.Network;
using NexusForever.Network.Message;

public static class ClientOracle
{
    static string Env(string k) => Environment.GetEnvironmentVariable(k) ?? "";
    public static bool Available =>
        File.Exists(Env("WILDSTAR_CLIENT_EXE")) && File.Exists(Env("WILDSTAR_ORACLE"));

    // Exactly what the server puts after the 16-bit opcode.
    public static (ushort Opcode, byte[] Payload) Encode(IWritable message)
    {
        var opcode = message.GetType().GetCustomAttribute<MessageAttribute>()!.Opcode;
        var ms = new MemoryStream();
        var writer = new GamePacketWriter(ms);
        message.Write(writer);
        writer.FlushBits();                       // the final partial byte, as when sending
        return ((ushort)opcode, ms.ToArray());
    }

    // null when accepted, otherwise the reason.
    public static string? Check(ushort opcode, byte[] payload)
    {
        var psi = new ProcessStartInfo(Env("WILDSTAR_ORACLE_PY"))
            { RedirectStandardOutput = true, RedirectStandardError = true };
        foreach (var a in new[] { "-I", Env("WILDSTAR_ORACLE"), Env("WILDSTAR_CLIENT_EXE"),
                                  opcode.ToString("x"), Convert.ToHexString(payload) })
            psi.ArgumentList.Add(a);
        using var p = Process.Start(psi)!;
        string output = p.StandardOutput.ReadToEnd() + p.StandardError.ReadToEnd();
        p.WaitForExit();
        return p.ExitCode == 0 ? null : output.Trim();
    }
}

public class ResurrectionOracleTests
{
    [SkippableFact]   // Xunit.SkippableFact package; or filter by trait in CI
    public void ServerResurrectionState_is_accepted_whole_and_rejected_when_cut()
    {
        Skip.IfNot(ClientOracle.Available, "WildStar client not present");
        var (op, payload) = ClientOracle.Encode(new ServerResurrectionState
            { Forbidden = false, RezType = (ResurrectionType)4 });

        Assert.Null(ClientOracle.Check(op, payload));              // fails today: 9 of 72 bits
        Assert.NotNull(ClientOracle.Check(op, payload[..^1]));
    }
}
```

With NexusForever's current `ServerResurrectionState`, the first assertion fails: `writer.Write(RezType)`
uses the 64-bit enum default, the client reads 8 bits, and the packet is 9 bytes instead of 2.
(Section 11 has the details. Passing a width, `writer.Write(RezType, 8)`, is all it takes.)

### Elixir (Bezgelor)

Bezgelor wraps the same script in a test-support module, `BezgelorProtocol.ClientOracle`
(`accepts?/2`, `unpack/2`, `encode/2`). It tags oracle tests `:client_oracle` and excludes them
automatically when the client isn't found:

```elixir
test "ServerResurrectionShow with Wake Here options" do
  payload = ClientOracle.encode(ServerResurrectionShow, %ServerResurrectionShow{
    ghost_id: 0x6000_0001, rez_cost: 0, dead: true, show_rez_flags: 0x41})

  assert :ok = ClientOracle.accepts?(:server_resurrection_show, payload)
  assert {:error, _} = ClientOracle.accepts?(:server_resurrection_show, cut(payload))
end
```

Bezgelor also runs the oracle on **every packet a headless test client receives** over a real
TCP connection. The [Bezgelor guide](../../testing/client-oracle.md) covers both setups, with
environment variables and CI notes.

## 11. Case studies: what it surfaced while porting

These are from Bezgelor's history of porting NexusForever's messages. Commit hashes refer to the
Bezgelor repository. We start with the cases where the problem was in our own code, because those
are the majority of what the oracle found for us.

### Where our own code needed changing

**Layouts we had invented.** These came from older Bezgelor code that predates the oracle:

- **ServerQuestInit `0x035F`** used an invented layout (u16 count, u32 ids, byte fields). The
  client rejected even an empty quest log. With one quest it read past the payload, and the real
  client showed `Message size exceeds remaining!` and an empty quest log. It was rewritten to
  the unpack function's layout: completed, inactive and active lists with 15-bit quest ids and
  a 64-bit seed (`f4e7945`).
- **ServerAchievementInit `0x00AE`** sent 48 bits for an empty list, where the client reads 32
  (a u32 count). This was found by the headless end-to-end client on its first run. It was
  rewritten to `count u32 | { id 15, data0, data1, FILETIME }` (`2d6643e`).

**Our own port and serializer.**

- **ServerStoreCategories:** our port wrote RealCurrency as 4 bits (NexusForever and the client
  both use 3) and left out the CurrencyPackage count. The real client logged
  `Malformed Packet: unPackFromStreamFn failure : <2440>` at character select. It was rewritten
  to follow NexusForever's layout and oracle-tested (`427c35c`). This one was a porting slip on
  our side, and NexusForever's model was right.
- `PacketWriter.to_binary` dropped every packet's pending partial byte.
  This was caught only after the acceptance rule was tightened to reject `consumed > total`
  (section 5; `d115415`).

**A mid-packet alignment issue: a lesson in the oracle's limits.** The invented ServerPathInitialise
flushed to a byte before its float. Re-running that encoding today, it **passes** the consumption
rule (167 of 168 bits, see section 6). It was corrected when the message was rewritten from the
decompiled unpack (`247d44f`), not by the verdict. The struct dump shows the problem plainly
(`-30.0` becomes `-1.3e-36`). This is why value checks are worth adding for messages with that
shape.

**Wrapper rule (the harness, not the unpack).** Real client logs showed `message from [id]
without wrapper` for ServerEntityCreate and ServerChangeWorld: world packets sent outside
ServerRealmEncrypted. The change (`1f89ed1`, `46004a8`) made all world traffic go through one
encrypted send path. Bezgelor's headless client now fails any world frame without the wrapper,
as the real client does.

### Where the client's layout differs from NexusForever's current models

While porting, three messages failed the oracle because a width in NexusForever's model differs
from what the client's unpack reads. We ported each one to the client's width in Bezgelor, and
record them here in case they are useful to the NexusForever maintainers. The wider list of such
notes is on the [layout notes page](../protocol/layout-notes.md).

| Message | NexusForever writes | Client reads | Effect on the wire | Commit |
|---|---|---|---|---|
| ServerResurrectionState `0x0100` | RezType with the enum default, **64 bits** | **8 bits** | 65 bits sent, 9 read: rejected, `consumed 9 of 72` | `b1c7d78` |
| ServerGroupActionResult `0x0443` | Result **32 bits** | **6 bits** | 26 extra bits: rejected. The other 21 group messages passed first time | `61f5a12` |
| ServerPathUnlockResult `0x06BE` | unlocked mask with the enum default, **64 bits** (Bezgelor's commit and notes say 32) | **4 bits** | `consumed 12 of 72`: rejected | `247d44f` |

These three are in Bezgelor now. In the NexusForever source we checked (revision `f9bb26e`,
September 2026) the widths are still as listed above, so they may be worth a look when someone
next works on those messages. NexusForever's model is what let us get this far, and without it
we would have been starting from nothing.

### Contributing back

These findings are offered to the NexusForever community. Anyone is welcome to take them
upstream: the tables above and the [layout notes](../protocol/layout-notes.md) give the message,
the field and both widths, and the oracle reproduces each of them. We have not opened any issues
or pull requests ourselves.

## 12. Porting to another client build

Every address here is for 1.7.8.16042. `oracle.py` warns when the PE timestamp differs. To port
to another build:

1. **Registration calls.** In Ghidra, find the `Register` implementation (it formats `"Message
   Id #%d"` and is called through vtable slot 0 of the message manager). Then find the large
   functions that call it hundreds of times. Put their RVAs in `STATIC_INIT_RVAS` and rerun the
   extractor. Expect about 1,100 rows and zero unresolved.
2. **Arena allocator and reader slow path.** Open any unpack function with an array. The helper
   called with `(arena, size)` that returns a pointer is the allocator. Then open the read-bits
   helper: the call taken when fewer than 64 bits remain is the slow path. Update
   `RVA_ARENA_ALLOC`, `RVA_READER_SLOW_PATH`, and `HOOK_WINDOW` so it covers both.
3. **Reader layout.** Confirm the offsets in section 4.2 from the read-bits helper (the
   `0x3f < end*8 - cur*8 - bit` test).
4. **Sanity check.** A message whose layout you know should be accepted whole and rejected when
   cut off.

## 13. Reference: addresses and layouts (build 1.7.8.16042)

| Address | What | Status |
|---|---|---|
| `0x14006c290`, `0x1400a8190` | Static initialisers that register messages | verified |
| `0x1403309a0` | `Register(id, size, sizeFn, packFn, unpackFn, flag)`, vtable slot 0 | verified |
| `0x140c65828` / `0x140c1e564` | Message-name table pointer / max id (`0xd2f`) | verified |
| `0x140331990` | Message dispatcher: read length and id, allocate struct, call unpack, log failures | verified |
| `0x14006c090` | Read-bits helper `(reader, dest, bits)` | verified (third arg inferred from call sites) |
| `0x140336d60` | Reader slow path | verified |
| `0x1403374e0` | Message arena allocator `(arena, size) -> ptr` | verified |
| `0x1403360d0` | Pack-side write helper (writer layout) | inferred |
| `0x140336470` | Writer slow path (fewer than 64 bits of room) | verified (pack functions call it) |
| `0x14006bd80` | Write-float helper `(writer, xmm1)` | verified |
| `0x1403ec6a0` | Game-message handler switch (ids `0x61`-`0x972`, jump table `0x1403f1344`) | verified |

Registration entry: struct size at `+0x08`, unpack function at `+0x20` (verified from the
dispatcher). Reader: see section 4.2.

---

*Questions, ports to other builds, and anything else you learn with this technique are welcome in
the Bezgelor project. With thanks to the [NexusForever](https://github.com/NexusForever/NexusForever)
project, whose message definitions are the starting point for nearly every layout checked here.*
