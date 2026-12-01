# The in-place item update for rune slots (ServerItemRuneUpdate, 0x056D)

Question (owner, 2026-12-01): why does the open Runecrafting window not update after a slot is bought, and
what did retail send? Build 1.7.8.16042, found in the client binary and its Lua. Nothing here was run in a
live client; the emulator checks use the client's own code on our exact bytes.

## What the window needs

`Runecrafting.lua` (`OnItemModified`) redraws only when the event's item is the object the window holds:

    Apollo.RegisterEventHandler("ItemModified", "OnItemModified", self)
    function Runecrafting:OnItemModified(itemUpdated)
        if self.wndMain and itemUpdated == <the window's EquipmentItem>:GetData() then self:BuildRunes(itemUpdated) end

A `ServerItemDelete` plus `ServerItemAdd` builds a new item object, so the window never matches again
(tried in `22b011dce`, owner retest 2026-11-30: the window stayed on "purchase" until it was closed and
reopened).

## Which messages raise ItemModified

`docs/community/lua-api/events/I.md` traces the event to the handlers of messages 0x07E, 0x56B, 0x56C
(through helpers), 0x56D and the guild bank add. In the handler switch (`handler_switch.csv`) they are
`0x1403eef04` (0x07E), `0x1403eef72` (0x56B), `0x1403eef84` (0x56C) and `0x1403eef96` (0x56D). NexusForever
names none of them.

| Message | Fields the handler stores in the held item | Then |
|---|---|---|
| 0x07E | an entry at item+0x128 (idx, 16 bytes) and a counter at item+0x138 | event |
| 0x56B | item+0xe0 u64, item+0xdc u32 (RandomGlyphData), item+0xb0 u64; flag item+0x124 = 1 | rebuild 0x14056a430, event |
| 0x56C | (helper 0x14056aa20) | event |
| **0x56D** | item+0xdc u32 (RandomGlyphData), item+0xb8 count and item+0xbc u32[count] (the installed runes); flag item+0x124 = 1 | rebuild 0x14056a430, event |

0x56D is the rune message: it carries exactly the two rune fields of `ServerItemAdd` (RandomGlyphData and
`Glyphs 4 bits + u32[]`).

## What the rebuild does

`0x14056a430` (the item initialiser that `ServerItemAdd` also reaches) decodes item+0xdc into the 16-byte
glyph block at item+0x60 (0x14056a631-0x14056a6ba: bits 0-2 to byte 9, bits 3-5 to byte 8, bit 6 to dword
0xc, then eight 3-bit slot types to bytes 0-7) and calls `0x14040c310`, whose slot count
(`0x40cf90`: `min(min(base + block[8], limit) + block[9], limit)`) reads that block. So a 0x56D with the new
RandomGlyphData changes the slot count of the SAME object, and `ItemModified` fires for it.

## Wire layout (client unpack 0x1400a3e40)

    ItemGuid u64, RandomGlyphData u32, count 4 bits, count x u32      (count at most 8: item+0xbc..0xdc)

## Checked

* `apps/bezgelor_protocol/test/client_oracle/item_rune_update_test.exs`: the client's unpack accepts our
  bytes whole and rejects them cut short.
* `tools/research/rune_item_update.py`: the client unpacks our payload into guid 859, RandomGlyphData 5896,
  count 2, and its slot count for the shoulders (base 1, limit 2) goes from 1 to 2 with the new data.

## Not checked

* In a real client. If the window still shows "purchase" after the purchase, the next candidate is 0x56B
  (the circuit and glyph update); the server keeps sending the chat line asking to reopen the window until
  an owner retest shows the window updates itself.
