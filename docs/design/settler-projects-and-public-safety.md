# Settler projects and public safety: no resource creatures, group quests (design note, server and bot gaps)

Status: **not changed**. Evidence: the first path-interleave run of the Exile Medic Settler lane, levels 15 to 22
(episodes 57 and 123): 8 projects and 7 public safety missions, all unsupported. The bot now plays projects that
can be played and reports the others with the reason (`DayOne.SettlerPlan`).

## Projects (Infrastructure 21): rows with no resource creature

* The server collects stacks from the project's resource creatures (`PathSettlerInfrastructure.creature2IdResource00-02`,
  carry spell `spell4IdResource00-02`, `maxStackCountResource00-02`) and turns them in at the depot builder
  (`Zone.PathHooks.project_unit/6`, `turn_in/5`). It works over the wire (bot test, mission 1980).
* **21 of the 43 project rows name no resource creature** (all three ids are 0), among them every project of episodes
  57 and 123 (missions 1871, 1873, 1874, 1884, 1644, 1881, 1932, and 1749). The rows have a carry spell and a stack
  limit but no creature, so nothing can be collected and a turn-in with no stacks does nothing.
* What would decide it: what the client gives the player to carry for those projects. Candidates are the hub resource
  items of `pathSettlerHubId00/01` (the rows name the hub), or a creature the table does not reference. Both are
  guesses; the client data has to say.

## Public safety (Sheriff 26): group quests

* The mission is its quests (`PathSettlerSheriff.quest2IdSheriff00-07`); `PathHooks.quests_changed/5` sets the bit when
  one is completed while the mission is open. Only the pure bit rule has a test; there is no zone or wire test of the hook.
* 44 of the 50 quests are "[GROUP 2+]" quests (WANTED elites, "Topple the Colossus"); all seven Exile 15-22 missions
  are of that kind. The bot plays alone and takes no group quest, by an earlier decision, so it reports them.
* The 6 solo quests (1806, 1807, 1808, 2905, 7734, 7735) are left to the quest loop; a mission credited there needs the
  loop to be in the mission's episode when it hands in.
* Needed to cover the rest: a group of bots (a different harness), or a decision to let a bot at much higher level take
  a group quest alone. Neither is made here.
