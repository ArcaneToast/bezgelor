# Client error logs from the Dec 2025 sessions

Source: 206 error reports (`.txt` summary, `.log` full session log, `.dmp` minidump) that the WildStar client wrote to
`NCSOFT/WildStar/Errors/` between 2025-12-13 and 2025-12-29 while connected to Bezgelor (192.0.2.10).

**Note:** the repo history ends 2025-12-15, but these sessions continue to 12-29. By 12-28 the client logged
`ServerSpellCastResult` (0x07FC) as malformed, so someone was sending a real combat opcode then. That work isn't in this repo.

## The client is a test oracle

The session log reports every packet it rejects, with the message ID:

| Client log line | Meaning |
|---|---|
| `Malformed Packet: unPackFromStreamFn failure : <id>` | Opcode known, but our payload didn't parse (wrong layout) |
| `Malformed Packet: Unknown Message: <id>` | Opcode doesn't exist (invented) |
| `Unhandled network message ... #id` | Parsed, but the client had no handler in its current state (wrong connection/state/timing) |
| `message from [id] without wrapper` | Sent unencrypted where the client expects it wrapped in an encrypted container |
| `unpacked data too big, ID = #id consumed N bytes rather than M` | Payload length/field widths wrong |

## Rejected packets, by frequency (all sessions)

| Count | Error | ID | Message |
|---|---|---|---|
| 1658 | Unhandled | 0x0638 | ServerEntityCommand |
| 412 | Invalid Message | 0x03DC | ServerRealmEncrypted |
| 268 | Unknown Message | 0x0593 | (invented `server_realm_messages`; real is 0x0763) — fixed in `3a1d614` |
| 268 | Invalid Message | 0x0076 | ServerAuthEncrypted (on the realm connection) |
| 186 | unPack failure | 0x0988 | ServerStoreCategories |
| 186 | Unhandled | 0x098B | ServerStoreOffers |
| 151 | Unhandled | 0x092C | ServerPremiumRewards (our `server_reward_property_set`) |
| 79 | unPack failure | 0x07FC | ServerSpellCastResult |
| 72 | unPack failure | 0x019E | ServerAttributePoints |
| 60 | unPack failure | 0x035F | ServerQuestInit |
| 12 | Without wrapper | 0x0591 | ServerAuthAccepted |
| 9 | Without wrapper | 0x0262 | ServerEntityCreate |
| 9 | Game: Unit not found | | likely a unit-ID mismatch (see review H4) |
| 4 | unPack failure | 0x0111 | ServerItemAdd |
| 4 | Unknown Message | 0x0620 | (invented `server_buff_apply`) |
| 2 | Data too big | 0x035F | ServerQuestInit: consumed 2491081031688 bytes rather than 8 |
| 1 | unPack failure / data too big | 0x00DC | ServerCharacterCreate |
| 1 | unPack failure | 0x0117 | ServerCharacterList |
| 1 | Spell: Unable to create spell! reason 4 | | 2025-12-21, during a stream of unhandled ServerEntityCommand |

The persistent errors through 12-29 are ServerEntityCommand (unhandled), ServerStoreCategories/Offers, and
ServerPremiumRewards. Several of the layout failures (QuestInit, AttributePoints, ItemAdd, StoreCategories) are
consistent with the byte-alignment bug fixed in `89bd040`.

## Next steps

- After each client test, collect the client's session log and diff the rejected-packet list. A run is clean
  when no `Malformed Packet`, `Unknown Message` or `without wrapper` lines remain.
- Map the crash call-stack offsets (e.g. `WildStar64+0x150cc`, the error reporter) with Ghidra (plan P5).
- Find what "reason 4" means in the spell-creation error.
