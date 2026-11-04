# Settler hubs and civil service: resource nodes for the first item only (design note, server gap)

Status: **not changed**. The day-one bot plays Settler hubs (Expansion 19) and civil service (Mayor 25) missions
(`DayOne.SettlerPlan`), and reports the ones the server cannot supply as `path_mission_unsupported` with
"server gap" in the detail. This note records what is missing. Evidence: the first path-interleave run of the
Exile Medic Settler lane, levels 15 to 22 (episodes 57 and 123), where all 4 + 3 hubs and all civil service missions
came back unsupported.

## What the server does

* A hub (`PathSettlerHub`) lists up to three resource items (`item2IdResource00-02`). A first-tier improvement
  costs counts of those items (`PathSettlerImprovement.countResource00-02`).
* `Zone.PathHooks.spawn_hub_nodes/3` places "Common Settler Resource" nodes for **the first resource item only**
  (`Path.Settler.node_items/1`), at the depots' rings, because the creatures have no spawns in the data. A node gives one item.
* A build at a depot credits the hub's contribution and any civil service task whose place is within 15 units of
  the depot (`Settler.mayor_bits/2`).

## What is missing

1. **Second and third items.** Of the 68 hubs that have missions, 20 have a first-tier improvement paid in the first
   item alone. The other 48 cost a second (or third) item that no node gives, so no build can be made, and neither
   can the civil service tasks that sit at their depots. All four hubs of Exile episode 57 (21 to 24: items 14404 and
   14403) are among them. Nodes for the other items exist as creatures for 14403, 14404 and most of the rest
   (`path_mission_targets.json`, `settler_resource_nodes`), so the missing piece is a decision, not data: place
   nodes for every item of the hub, and in what ratio.
2. **Item 14410.** The hubs of episode 123 ( hubs 62, 67, 103, 132, 142, 196) cost item 14410, which has no node
   creature at all. In the captured data it is a creature drop (the Jabbithole drop tables list it for
   many creatures), not a gathered node. Modelling it means loot, with drop rates that are Jabbithole shares, not rates.
3. **Quantity.** Even with nodes, a hub of 137 to 249 contribution needs 90 to 130 gathered items at tier 0 and
   a node comes back after 60 s (designed value). A 300 s interleave slice will not finish one; that is the
   mission, not a bug.

## What the bot does about it

Plays what can be played (hubs 46 to 48 and 17 others, civil service tasks whose depot is paid in the first item) and
names the missing item for the rest. When the server places nodes for more items, only `Path.Settler.node_items/1`
changes; the bot's plan follows it.
