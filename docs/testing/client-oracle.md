# Testing packets with the client oracle

Bezgelor checks the packets it sends against the WildStar client's own parser. Any test can
ask: "would the real client accept these exact bytes as message X, and read all of them?" The
answer comes from running the client's unpack function for X under a CPU emulator.

This guide covers how Bezgelor uses that. All of it builds on the years of protocol work done by
the [NexusForever](https://github.com/NexusForever/NexusForever) project: their message models and
names are what we port and then check against the client. The technique itself is documented in the
community write-up, [The client oracle](../community/oracle/README.md): how the message table is
recovered, how the unpack call is emulated, the accept rules, limitations and case studies. The
tools are in [`tools/community/oracle/`](../../tools/community/oracle/).

The pieces:

| Piece | Where |
|---|---|
| `BezgelorProtocol.ClientOracle` (test support) | [`apps/bezgelor_protocol/test/support/client_oracle.ex`](../../apps/bezgelor_protocol/test/support/client_oracle.ex) |
| Per-message oracle tests (`:client_oracle`) | [`apps/bezgelor_protocol/test/client_oracle/`](../../apps/bezgelor_protocol/test/client_oracle/) |
| Headless client that oracle-checks everything it receives | [`apps/bezgelor_world/test/support/test_client.ex`](../../apps/bezgelor_world/test/support/test_client.ex) |
| End-to-end sessions using it | [`apps/bezgelor_world/test/e2e/`](../../apps/bezgelor_world/test/e2e/) |

## Setup

The oracle needs two things that are **not in this repository and must never be committed**:

1. **Your own WildStar client**, build 1.7.8.16042 (`Client64/WildStar64.exe`).
2. **An oracle directory** with this layout:

   ```
   $WILDSTAR_ORACLE_DIR/
     venv/bin/python            # a Python with unicorn and pefile installed
     scripts/unicorn_oracle.py  # the oracle script
     message_table.csv          # message table extracted from your client
   ```

| Variable | Default | Meaning |
|---|---|---|
| `WILDSTAR_CLIENT_EXE` | `$XDG_DATA_HOME/bezgelor/client/Client64/WildStar64.exe` | The client binary |
| `WILDSTAR_ORACLE_DIR` | `$XDG_DATA_HOME/bezgelor/re/ghidra` | The oracle directory above |

`ClientOracle.available?/0` is true only when all four files exist.

To build an oracle directory from the community tools:

```bash
D=$XDG_DATA_HOME/bezgelor/re/ghidra            # or anywhere; then export WILDSTAR_ORACLE_DIR=$D
mkdir -p $D/scripts
python3 -m venv $D/venv && $D/venv/bin/pip install unicorn pefile capstone
cp tools/community/oracle/oracle.py $D/scripts/unicorn_oracle.py
$D/venv/bin/python -I tools/community/oracle/extract_message_table.py \
    "$WILDSTAR_CLIENT_EXE" $D/message_table.csv
```

The community `oracle.py` is a drop-in replacement for the script under that name: all of the
protocol oracle tests pass with it. Its only difference is a non-zero exit status for rejected
packets, which `ClientOracle` already treats as an error. Make `venv` a real virtualenv or a
symlink to the *directory* of one. A symlink to just the `python` binary loses the venv's
packages (`ModuleNotFoundError: No module named 'pefile'`).

Check the setup:

```bash
mix test apps/bezgelor_protocol/test/client_oracle      # should run (not exclude) ~160 tests
```

## `BezgelorProtocol.ClientOracle`

| Function | What it does |
|---|---|
| `available?()` | Whether the client and oracle directory are present |
| `encode(module, packet)` | Serializes a `Writable` packet struct exactly as handlers do: `module.write(packet, PacketWriter.new())` then `PacketWriter.to_binary/1`, **with no extra flush**. Bugs in the real send path therefore show up in tests |
| `unpack(opcode, payload)` | Runs the client's unpack for `opcode` (an atom from `BezgelorProtocol.Opcode`) on `payload`, the bytes after the 16-bit opcode. Returns `{:ok, %{consumed_bits: c, total_bits: t, struct: hex}}`, or `{:error, reason}` when the HRESULT isn't 0 or the script fails |
| `accepts?(opcode, payload)` | Returns `:ok` when HRESULT is 0, `c <= t` and `t - c < 8`. Otherwise `{:error, "client read c bits but only t were sent"}`, `{:error, "client consumed c of t bits"}` or the unpack error |

Why `c <= t` matters: the emulated reader is zero-padded past the payload, so a packet that is
too short does not fail inside the client code. It shows up only as `consumed > total`. This
rule is what caught `PacketWriter.to_binary` dropping every packet's final partial byte
(commit `d115415`).

## The `:client_oracle` tag

Both `apps/bezgelor_protocol/test/test_helper.exs` and `apps/bezgelor_world/test/test_helper.exs`
do this:

```elixir
exclude = if BezgelorProtocol.ClientOracle.available?(), do: [], else: [:client_oracle]
```

So oracle tests **run automatically when the client is present** and are skipped (excluded)
when it isn't. You don't need `--include`. `bezgelor_world` compiles the protocol app's
`test/support` (see `elixirc_paths/1` in its `mix.exs`), so world tests can use `ClientOracle`
too.

```bash
mix test apps/bezgelor_protocol/test/client_oracle          # all per-message oracle tests
mix test --only client_oracle                               # every tagged test, all apps
mix test apps/bezgelor_world/test/spell/cast_loop_oracle_test.exs
```

## Writing an oracle test

**Rule:** every server packet is **accepted whole and rejected when cut short**. The second
assertion proves the client really reads into the last byte. Without it, a test can pass on
bytes the client never looks at.

```elixir
defmodule BezgelorProtocol.ClientOracle.FooPacketsTest do
  @moduledoc "Foo packets checked against the client's parser."
  use ExUnit.Case, async: true

  @moduletag :client_oracle

  alias BezgelorProtocol.ClientOracle
  alias BezgelorProtocol.Packets.World.ServerFoo

  defp cut(payload), do: binary_part(payload, 0, byte_size(payload) - 1)

  defp check(module, packet) do
    payload = ClientOracle.encode(module, packet)
    assert :ok = ClientOracle.accepts?(module.opcode(), payload)

    if byte_size(payload) > 0,
      do: assert({:error, _} = ClientOracle.accepts?(module.opcode(), cut(payload)))

    payload
  end

  test "ServerFoo, empty and populated" do
    check(ServerFoo, %ServerFoo{entries: []})
    check(ServerFoo, %ServerFoo{entries: [%{id: 1, value: 0xFFFF_FFFF}, %{id: 32_767, value: 0}]})
  end
end
```

Guidelines:

- **Cover every shape of the message:**
  - empty and populated lists, with at least two entries, so per-entry widths are exercised;
  - every optional branch (flags that add fields);
  - maximum values for each width.

  An empty list only proves the count field.
- **Check what the code actually sends**, not just hand-built structs. Several tests build
  packets through the real code path:
  - `cast_loop_oracle_test.exs` checks the actions `Spell.Caster` returns;
  - `player_paths_test.exs`, `creature_combat_test.exs` and `mount_test.exs` capture what a zone
    instance sends to a fake connection.
- **Assert sizes or values where the verdict can't tell.** A one-bit shift in the middle of a
  packet passes the verdict when the total still rounds to the same byte count. Example: the old
  ServerPathInitialise flushed to a byte before its float, and it still reads 167 of 168 bits.
  For messages with a whole-width field after bit fields, also assert on the decoded struct from
  `unpack/2`, taking field offsets from the decompiled unpack. For ServerPathInitialise the float
  is the last 4 bytes of the 28-byte struct:

  ```elixir
  {:ok, %{struct: hex}} = ClientOracle.unpack(:server_path_initialise, payload)
  <<_::binary-size(24), t::little-float-32>> = Base.decode16!(hex, case: :lower)
  assert t == -30.0
  ```

  `ServerResurrectionState is 9 bits` in `resurrection_packets_test.exs` shows the size
  version: `assert {:ok, %{consumed_bits: 9}} = ClientOracle.unpack(...)`.
- **When the oracle rejects a packet,** read the message's decompiled unpack function. Generate
  it with the community `ghidra_export.sh` in your private workspace. Each
  `ReadBits(reader, out + off, width)` is one field. Then adjust the layout to the
  client's and note where it differs from NexusForever's model in the module doc. Example:
  ServerGroupActionResult's Result is 6 bits in the client; NexusForever's model writes 32.
- **Client-to-server messages** can't be checked this way: the client has only pack functions
  for them. Test readers against bytes written to the layout in the client's decompiled pack
  function or in NexusForever.

## The headless test client

`BezgelorWorld.TestClient` is a minimal WildStar client for end-to-end tests. It talks to a
real world listener over TCP, with the real framing and encryption, and **oracle-checks every
packet it receives**.

**The flow it follows (same as the real client):**

1. `connect(port)` opens TCP and reads ServerHello, encrypted with the auth-build key
   (`PacketCrypt.key_from_auth_build/0`).
2. `hello_realm(client, account_id, session_key, email)` sends ClientHelloRealm and switches
   to the session key (`PacketCrypt.key_from_ticket/1`, NexusForever `SetEncryptionKey`).
3. `send_packet(client, opcode, payload)` wraps the message as
   `ClientEncrypted: u32 length(+4) | encrypt(u16 opcode | payload)` inside a normal frame.
4. `expect(client, opcode, timeout \\ 30_000)` receives until that opcode arrives and returns
   `{client, payload}`. Other packets stay in `inbox`. Related functions: `collect(client, ms)`
   gathers everything received for `ms` milliseconds, `clear/1` empties the inbox and `close/1`
   closes the connection.

**What it enforces on every received frame:**

- **The wrapper.** Every world frame must be ServerRealmEncrypted. Any other frame fails the
  test (`world packet without ServerRealmEncrypted wrapper`), because the real client rejects it
  ("message from [id] without wrapper"). Server-side, this rule is what made all world traffic
  go through one encrypted send path (`46004a8`).
- **The parser.** Each decrypted inner message goes through `ClientOracle.accepts?/2`. A rejected
  packet fails the test with its opcode name. An opcode Bezgelor doesn't know fails as
  `unknown opcode`.
- **Parallel checks.** A received TCP chunk can hold hundreds of messages (zone entry sends
  every nearby entity). Each check is a separate emulator process, so a batch runs through
  `Task.async_stream` with `max_concurrency: System.schedulers_online()` (commit `2a9e0d6`).
  The assertions run in order afterwards.

**Controlling what is checked:**

| Option | Effect |
|---|---|
| `oracle?` (struct field) | Set by `connect/1` from `ClientOracle.available?()`. `false` turns checking off. It can also be a **1-arity filter function**: only opcodes it returns true for are checked |
| `skip_oracle(client, opcodes)` | Never check these opcodes (a list of atoms) |

Examples from the e2e tests:

```elixir
# Check everything except the creature stream, which another test already covers:
client =
  if client.oracle?,
    do: %{client | oracle?: &(&1 not in [:server_entity_create, :server_entity_command])},
    else: client

# Two clients at once can't oracle-check hundreds of creature packets in time:
port |> TestClient.connect() |> TestClient.skip_oracle([:server_entity_create, :server_entity_command, :server_item_add])
```

Keep skips for packets that other tests already check. ServerHello is always checked, because
`connect/1` reads it before you can set options.

The e2e tests also need PostgreSQL. They are tagged `:database`:

```bash
mix test --include database apps/bezgelor_world/test/e2e
```

## Performance

- **One check is one OS process** (`python -I unicorn_oracle.py exe id hex`): about **0.1 s**
  (0.13 s measured). Python start-up and mapping the 15 MB client image dominate. Emulating
  the unpack function itself takes a fraction of that.
- **Per-message tests** are `async: true`. About 160 protocol oracle tests finish in about
  13-18 s on a 20-thread machine.
- **Zone entry** in an e2e test receives hundreds of packets. Parallel batches keep it within
  the timeouts: `expect` waits up to 90 s for ServerPlayerEnteredWorld, and the e2e modules set
  `@moduletag timeout:` between 120 and 400 s. Use `oracle?` filters or `skip_oracle/2` when a
  test runs several clients.
- **If this becomes a bottleneck:** the community `oracle.py` has a `--batch` mode (one process,
  JSON lines, about 23 ms per message). `ClientOracle` doesn't use it yet. A long-lived port
  process per test run would cut the per-check cost by about 5x.

## CI

The oracle needs the client binary, which can't be redistributed. So:

- **Public CI never runs oracle tests.** They are excluded automatically because
  `available?()` is false. A green CI run says nothing about packet layouts. **Run the oracle
  tests locally before merging any change to a packet writer or to what a handler sends.**
- A **private, self-hosted runner** that holds a legally obtained client could run them: set
  `WILDSTAR_CLIENT_EXE` and `WILDSTAR_ORACLE_DIR` on the runner. Never cache or upload the
  client, `message_table.csv` or decompiled output as artifacts.
- **Untagged callers.** `creature_combat_test.exs` and `mount_test.exs` (bezgelor_world) call
  `ClientOracle.accepts?/2` inside tests that are not tagged `:client_oracle` and don't check
  `available?()`. Where the oracle is missing, `System.cmd/3` raises
  `ErlangError :enoent` (python not found), so those tests fail instead of skipping. Guard such
  calls the way `player_paths_test.exs` does (`if ClientOracle.available?()`), or tag the
  test.

## Troubleshooting

| Output | Meaning |
|---|---|
| `client consumed 9 of 72 bits` | We send bits the client never reads: a field too wide or an extra field |
| `client read 167 bits but only 160 were sent` | We send too little: a field too narrow, a missing field, or a dropped final byte |
| Traceback ending in `slow-path read hit` / `reader slow path hit` | The client read more than 64 bits past the end. Usually a count it decoded as huge because of an earlier shift |
| `client unpack returned HRESULT 0x...` | The unpack function rejected a value itself |
| `ValueError` / `has no unpack function` | The opcode is client-to-server only, or isn't in `message_table.csv` |
| `ModuleNotFoundError` | The oracle directory's `venv/bin/python` isn't a working virtualenv (see Setup) |
| Every oracle test skipped | `available?()` is false: check the two environment variables and the four files |

## What it surfaced while porting

These are covered in detail in the
[community write-up's case studies](../community/oracle/README.md#11-case-studies-what-it-surfaced-while-porting).
Most of them were in our own code:

- **ServerQuestInit:** invented layout, rejected even when empty (`f4e7945`).
- **ServerStoreCategories:** our port had RealCurrency as 4 bits instead of 3, and was missing a
  count, so the real client logged a malformed packet (`427c35c`).
- **`PacketWriter.to_binary`:** dropped the final partial byte (`d115415`).
- **ServerAchievementInit:** 48 bits sent for an empty list where the client reads 32. Found by
  the first headless-client run (`2d6643e`).
- **Widths where the client differs from NexusForever's current models** (offered back to the
  NexusForever community; we have not opened any issues or pull requests):
  - ServerResurrectionState RezType: the client reads 8 bits; NexusForever's model writes the
    64-bit enum default (`b1c7d78`);
  - ServerGroupActionResult Result: the client reads 6 bits; NexusForever's model writes 32
    (`61f5a12`);
  - ServerPathUnlockResult mask: the client reads 4 bits; NexusForever's model writes the enum
    default, 64 (`247d44f`).
- **Unwrapped world frames:** now rejected by the headless client (`1f89ed1`, `46004a8`).
