# Admin commands

A server's administrators, often called game masters (GMs), have a set of chat commands for testing and
running the game: moving anywhere, granting experience, items and currencies, starting events, resetting
instances and more. This page lists every one of them, taken from the server's code.

They are typed in the chat box like the player commands: `/c`, a space, then the command, for example
`/c tp next`. A chat line that starts with `!` works too (`!tp next`), and so does `/c !tp next`. The answer
appears in your own chat window as a System line.

Many of these commands come from [NexusForever](https://github.com/NexusForever/NexusForever)'s command set and
keep its names and forms; the sections below say which. The rest were added in Bezgelor for testing the systems
built here. The commands every player can use (`/c bug`, `/c why`, `/c stuck`, `/c remember`,
`/c progress`) are in the player guide, [Typing commands](../../players/typing-commands.md).

## Who can use admin commands

Every admin command goes through one check (`allowed?` in
`apps/bezgelor_world/lib/bezgelor_world/handler/client_chat_handler.ex`). It passes when either of these holds:

1. **The switch is on.** `config :bezgelor_world, gm_commands_for_all: true` makes every account on the server an
   administrator. `config/dev.exs` turns it on, so a server started with `scripts/start.sh` (the development
   setup) lets anyone who logs in use every command on this page. Nothing in the production or runtime
   configuration sets it, so a release has it off.
2. **The account has the permission.** The website's permission `characters.teleport` covers every admin
   command, not just teleporting (it was the first command, and the others were put behind the same check).

**Keep the switch off on any server other people play on.** With it on, every player can give themselves
items, money and levels, switch the death rules for the whole server, close other people's instances and change
the store. If you run the development setup for friends, set `gm_commands_for_all: false` in `config/dev.exs`,
or run a release instead (see [Running your own server](README.md#development-or-a-release)).

**A release refuses to start with the switch on.** Outside the development and test setups the world server
checks the switch at boot and stops with an error that names `gm_commands_for_all` if it is true, so a public
server cannot be started with everyone an administrator by mistake. Remove the setting to fix it. For a private
test server where that is what you want, set the environment variable `BEZGELOR_ALLOW_GM_FOR_ALL=1`: the server
then starts and logs a warning at every boot. In the development setup it starts and logs one line saying that
everyone has admin commands.

To give one account the permission, give it a role that carries `characters.teleport`. Of the roles the database
is seeded with, **Admin** and **Super Admin** carry it; **Moderator** and **Player** do not.

* **Your first administrator** has to be made from the server's shell, because nobody can open the admin pages
  yet. Make the account on the website, then, in the shell `scripts/start.sh` opens:

  ```elixir
  BezgelorDb.Release.grant_role("you@example.com", "Super Admin")
  ```

  With a release, run the same function through the release's `eval` command:
  `bin/bezgelor eval 'BezgelorDb.Release.grant_role("you@example.com", "Super Admin")'`.
* **Anyone after that** can be given a role on the website: Admin, Users, the account, then Roles. The person
  must turn on 2-Step Verification (Settings) first: the website refuses a role with character, user or
  administration permissions to an account without it. You can also use `grant_role` as above with `"Admin"`.
* The permission is looked up each time a command is typed, so a new role works at once, without logging out.
  Removing the role (the same Roles dialog) takes the commands away just as quickly.
* The website's own admin pages (`/admin`) also need 2-Step Verification on the account. The chat commands do
  not.

Without the switch or the permission, an admin command answers "You don't have permission to use this
command." A few forms are open to everyone (`BezgelorWorld.Services.Commands.public?/2`), because they only show
your own state or are a stand-in for a store purchase:

| Anyone may type | What it does |
|---|---|
| `/c bank` | Your bank: slots used, bag slots, the price of the next one |
| `/c bank buyslot` | Buy the next bank bag slot with credits |
| `/c durability` | Your equipment's durability and the repair cost |
| `/c bindpoint` | Your bind point and the recall cooldown |

The client's own `/c` command (which sends the ClientCheat message) and a chat line starting with `!` run the
same code with the same check. Every admin command typed, allowed or not, is recorded on the server's event
stream as `gm.command` with the command's first word only, never its arguments, and whether it was allowed.
The currency and store commands and `/c events debug` are also written to the admin audit log on the website.

## How to read this page

`<id>` is a value you must give; `[something]` may be left out. Most ids are the client's own table ids
(a Creature2, Item2 or Spell4 id, a world id). The website's admin pages and the teleport shortcuts below help to
find them. `/c help` prints a short list in the game.

The commands act on your own character, in the zone you are in, unless the line says otherwise.

## Getting around

### Teleport

From NexusForever's teleport commands. `/c teleport` can also be typed `/c tp`, `/c tele` or `/c port`.

| Command | What it does |
|---|---|
| `/c teleport coordinates <x> <y> <z> [worldId]` | To a position, in your current world unless a world id is given |
| `/c teleport location <worldLocation2Id>` | To a WorldLocation2 entry, facing the way it says |
| `/c teleport transmat` | Lists the Transmat Terminals in your world that your faction may use |
| `/c teleport transmat <name>` | To a Transmat Terminal's arrival spot, by name (exact, then the start of a name, then any part) |
| `/c tp npc <name or creature id>` | To the nearest spawn of a creature, 2 units in front of it and facing it |
| `/c tp npc <number>` | When several creatures matched, picks one from the numbered list (kept for five minutes) |
| `/c tp quest <quest id or title words>` | To the creature that gives the quest, or, for a quest no creature gives, to its first objective or the one who takes it back |
| `/c tp next` | To the next step of your tracked quest (else your first active one): its map marker, else the nearest creature it asks for; a finished quest takes you to whoever receives it |
| `/c tp next <id or title>` | The same for one quest you have, by its number or title words |

Example: `/c tp quest 5694` to reach a quest's giver, then `/c tp next` once you have taken it.

NexusForever's `/c teleport name <zone>` is not ported; it answers with a pointer to `teleport location`.

### Bind point and recall

| Command | What it does |
|---|---|
| `/c bindpoint set <id>` | Bind to a BindPoint table row |
| `/c bindpoint clear` | Forget your bind point |
| `/c recall reset` | End the recall cooldown (relog to clear the client's own timer) |

## Character

### Level, experience and class resources

From NexusForever's character commands.

| Command | What it does |
|---|---|
| `/c character xp <amount>` | Grant experience |
| `/c character level <level>` | Raise your level (2 to 50) by granting the experience it needs, so the normal level-up runs |
| `/c character resource <vital> <amount>` | Add to a class resource (negative takes away): 6 the class's own (Kinetic Energy, Psi Points, Volatility, Actuators), 8 Suit Power, 9 Spell Power, 15 Focus |

### Death

| Command | What it does |
|---|---|
| `/c death` | The death rules in force, your Wake Here cost and cooldown (also `/c death status`) |
| `/c death kill` | Die now, to try the death dialog |
| `/c death revive` | Wake up where you lie, at full health, free |
| `/c death cooldown` | End your Wake Here cooldown |
| `/c death mode <gentle or retail>` | Switch the whole server to the gentle or the retail death values, until it restarts |

### Mounts

| Command | What it does |
|---|---|
| `/c mount unlock <spell4Id>` | Unlock a mount spell as its item would (for example 2823, the Equivar) |
| `/c mount summon <spell4Id>` | Cast a mount spell |
| `/c mount dismount` | Get off |

### Achievements, titles and reputation

From NexusForever's achievement, title and reputation commands.

| Command | What it does |
|---|---|
| `/c achievement grant <id>` | Complete an achievement |
| `/c achievement revoke <id>` | Take it away |
| `/c achievement progress <id> <n>` | Set an achievement's progress |
| `/c achievement info` | Achievements complete, points, in progress (also `/c achievement list`) |
| `/c title add <id>` | Grant a title |
| `/c title revoke <id>` | Take it away |
| `/c title set <id>` | Wear a title |
| `/c title clear` | Wear none |
| `/c title all` | Grant every title |
| `/c title none` | Take every title away |
| `/c title list` | Your titles and the one you wear |
| `/c reputation add <factionId> <amount>` | Add reputation with a faction |
| `/c reputation set <factionId> <amount>` | Set it |
| `/c reputation reset <factionId>` | Forget it |
| `/c reputation list` | Your reputations and levels |

### Costumes, dyes and pets

| Command | What it does |
|---|---|
| `/c costume unlock <itemId>` | Unlock an item's look for the wardrobe, free |
| `/c costume forget <itemId>` | Forget it |
| `/c costume list` | Your costumes, the one you wear and the number of unlocked looks |
| `/c costume wear <index or none>` | Wear a costume (no swap cooldown); relog to see the client follow |
| `/c costume clear` | Delete all your costumes |
| `/c dye unlock <entryId>` | Unlock a dye (a GenericUnlockEntry id) for the account |
| `/c dye unlock all` | Unlock every dye |
| `/c dye list` | The dyes unlocked |
| `/c pet flair <petFlairId>` | Unlock a pet flair |
| `/c pet vanity <spell4Id>` | Unlock a vanity pet spell |
| `/c pet summon <creatureId>` | Summon a vanity pet creature |
| `/c pet dismiss` | Send it away |
| `/c pet list` | Your vanity pets, flair and known pet abilities |

### Tradeskills

| Command | What it does |
|---|---|
| `/c tradeskill` | Your tradeskills, tiers, XP and relearn cooldown (also `/c tradeskill info`) |
| `/c tradeskill learn <id> [dropId]` | Learn one as at a trainer, dropping another if given: 1 Weaponsmith, 12 Armorer, 13 Mining, 14 Outfitter, 15 Survivalist, 16 Technologist, 17 Architect, 18 Relic Hunter, 21 Tailor |
| `/c tradeskill xp <id> <xp>` | Set a tradeskill's XP (it becomes known and active) |
| `/c tradeskill schematic <id>` | Teach a schematic |
| `/c tradeskill satchel <itemId> <count>` | Put a material in the supply satchel |
| `/c tradeskill points <id> <n>` | Set a tradeskill's talent points |
| `/c tradeskill cooldown` | Clear the relearn cooldown |
| `/c tradeskill vouchers <n>` | Give crafting vouchers (talent resets cost them) |
| `/c tradeskill salvage <itemId>` | Salvage one of that item from your bags |

## Items and money

From NexusForever's item and currency commands (the first two lines).

| Command | What it does |
|---|---|
| `/c item add <itemId> [quantity]` | Put items in your bags |
| `/c currency character add credits <amount>` | Add credits (gold) to your character |
| `/c bank slots <0-8>` | Set the number of bank bag slots bought |
| `/c bank give <itemId> [quantity]` | Put items straight into your bank |
| `/c durability set <0-100>` | Set the durability of everything you wear, in percent |
| `/c durability repair` | Repair everything for free |

Account-wide currencies (Omnibits, NCoins, service tokens and so on) are under
[Account and store](#account-and-store).

## Quests and paths

### Quests

For testing a quest without playing the ones before it. Each form takes a quest's number or words from its title;
when several quests match you get a numbered list, and `/c quest <form> <number>` picks one.

| Command | What it does |
|---|---|
| `/c quest add <id or title>` | Gives you the quest now, whatever its requirements, through the normal accept, and says what it skipped |
| `/c quest prep <id or title>` | Marks every earlier quest in its chain as done, and counts as heard the communicator calls those quests would have rung, so its giver offers it the normal way. Says who the giver is |
| `/c quest complete <id or title>` | Finishes all its objectives, ready to hand in |
| `/c quest finish <id or title>` | Hands it in with its rewards (finishing the objectives first if needed) |
| `/c quest reset <id or title>` | Takes it out of your quest log and history so it can be taken again |
| `/c quest list` | Your active quests with their numbers and progress |

`prep` also sends the earlier quests' accepted and completed events, so achievements that count quests count them.
After `prep` or `reset` the client's quest log may only catch up after you log out and back in.
With `/c tp quest` and `/c tp next` (above), testing a quest is `/c quest prep <id>`, `/c tp quest <id>`, take it,
then `/c tp next`.

### Paths

From NexusForever's path commands, with mission completion and the path mission test aids added.
`<path>` is soldier, settler, scientist or explorer, or 0 to 3.

| Command | What it does |
|---|---|
| `/c path` | Your path, its level and missions (also `/c path info`) |
| `/c path xp <amount>` | Grant path experience |
| `/c path mission complete <missionId>` | Complete a path mission |
| `/c path mission reset <missionId>` | Reset it; the client shows it after a relog or a zone change |
| `/c path holdout <missionId> [cancel]` | Start a holdout here, or cancel it |
| `/c path scanbot` | Ask for the scientist's scanbot |
| `/c path node <missionId> <index>` | Report an explorer node as reached |
| `/c path activate <path>` | Change your active path at once |
| `/c path unlock <path>` | Unlock a path |

### Lore, maps and tutorials

| Command | What it does |
|---|---|
| `/c datacube grant <id>` | Grant a datacube |
| `/c datacube volume <id>` | Grant a journal volume |
| `/c datacube revoke <id>` | Take a datacube away |
| `/c datacube revokevolume <id>` | Take a journal volume away |
| `/c datacube list` | Your datacubes, tales and journal volumes |
| `/c archive unlock <entryId>` | Unlock a Galactic Archive entry |
| `/c archive revoke <articleId>` | Take an archive article away |
| `/c archive list` | Archive articles and entries unlocked |
| `/c map reveal [mapZoneId]` | Reveal a zone map (the one you are on, if no id) |
| `/c map hide [mapZoneId]` | Hide it again; `/c map hide all` hides every map |
| `/c map info` | How much of this zone map is revealed, and the maps explored |
| `/c tutorial send <id>` | Show a tutorial |
| `/c tutorial reset [id]` | Forget one tutorial, or all, so the server sends them again |
| `/c tutorial list` | The tutorials sent |
| `/c zonecompletion` | This zone's completion: datacubes, tales, journals, exploration |

## World and events

### Public events and challenges

| Command | What it does |
|---|---|
| `/c event list` | Events defined here, running and recently finished |
| `/c event start <id>` | Start an event (the zone's own, or any of its world) |
| `/c event stop <id> [success, failure or reset]` | End it (failure if not said) |
| `/c event advance <id> <objective> [n]` | Advance an objective by n (1 if not said), activating it |
| `/c event activate <id> <objective>` | Activate an objective |
| `/c challenge list` | Your unlocked and active challenges |
| `/c challenge unlock <id>` | Unlock a challenge |
| `/c challenge start <id>` | Start it, without the area, start-location or cooldown checks |
| `/c challenge abandon <id>` | Abandon it |
| `/c challenge cooldown <id>` | Clear its cooldown |
| `/c challenge advance <id> [n]` | Advance it |

### Instances

| Command | What it does |
|---|---|
| `/c instance enter <worldId> [veteran] [primeLevel]` | Into your group's (or your own) instance of an instanced world, at its entrance; `veteran` for veteran difficulty |
| `/c instance join <worldId> <instanceId>` | Into a given running instance |
| `/c instance leave` | Out to your return location |
| `/c instance reset [all or worldId]` | Reset your instances (as leader, your group's) that nobody is in, as `/resetinstances` does |
| `/c instance kill` | Reset the instance you are in by force: everyone inside goes to their return location |
| `/c instance list` | The running instances |
| `/c instance info` | Where you are and your lockouts |

### Group finder

| Command | What it does |
|---|---|
| `/c matching status` | Your queues, proposal and match, and the queue totals |
| `/c matching maps [matchType]` | The maps the server can run, and whether each is available |
| `/c matching queue <mapId> [group] [solo]` | Queue for a map; `group` queues your whole group, `solo` makes an instant team of just you or your group |
| `/c matching random <matchType> [group] [veteran]` | The random queue of a match type (8 is expeditions) |
| `/c matching role <tank, healer or dps> ...` | Answer a role check (one or more roles) |
| `/c matching accept` | Accept a match proposal |
| `/c matching decline` | Decline it |
| `/c matching leave` | Leave every queue |
| `/c matching exit` | Leave your match, as the client's Leave button does |
| `/c matching enter` | Teleport (back) into your match |
| `/c matching force <mapId> [fast] [name ...]` | Start a match now for you, your group and the named online characters; `fast` shortens the timers |
| `/c matching close` | Close your match: everyone leaves |

Example: `/c matching force 27 fast Tester2` starts a one-against-one in Walatiki Temple. In a battleground the
players take the two sides in turn (you first, on Red), whatever their faction.

### Housing

From NexusForever's house commands (`teleport`, `decor add`, `decor lookup`), with more added.

| Command | What it does |
|---|---|
| `/c house` | To your residence, made if you have none (also `/c house home`) |
| `/c house visit <name>` | To a player's residence, whatever its privacy |
| `/c house leave` | Out of housing, back where you came from |
| `/c house info` | Your residence: id, name, privacy, decor, neighbours |
| `/c house decor add <decorInfoId> [count]` | Decor into your crate |
| `/c house decor lookup <text>` | Decor ids by name |
| `/c house privacy <level>` | public, neighbours, roommates or private |
| `/c house plug <plotIndex> <plugItemId> [facing]` | Place a plug in your residence (facing 0 to 3) |
| `/c house unplug <plotIndex>` | Remove a plug |
| `/c house decay <plotIndex> [seconds]` | Make a plug's upkeep run out in that many seconds (now, if not said) |
| `/c house here` | Your position and the plot anchors |
| `/c house neighbour <name> [roommate]` | Make someone your neighbour (or roommate) at once |
| `/c house reset [keep]` | Reset your residence; `keep` puts the decor in the crate instead of deleting it |

The same permission also lets an account visit any residence through the game's own housing window, whatever its
privacy.

### Loot drops

| Command | What it does |
|---|---|
| `/c loot pinatas` | Whether drops appear on the ground as loot pinatas |
| `/c loot pinatas <on or off>` | Drop loot as pinatas, or hand it straight to the looters; realm-wide and kept across restarts |

## Account and store

`<currency>` is an account currency id or a name: credd, realmtransfer, characterrename, essence, mysticshiny,
omnibits, ncoins, loyalty (Cosmic Reward Points), servicetoken, protobucks, giantpoints, promotiontoken,
promissorynote, redessence, blueessence, greenessence, purpleessence.

| Command | What it does |
|---|---|
| `/c currency account add <currency> <amount> [character name]` | Add an account currency to your account, or to the account of the named character, whose client is told at once; written to the audit log |
| `/c currency account remove <currency> <amount> [character name]` | Take it away; audited |
| `/c currency account set <currency> <amount> [character name]` | Set it; audited |
| `/c account currency list` | Your account's currency balances |
| `/c account currency add <currency> <amount>` | Add to your own account (also `remove` and `set`) |
| `/c account item list` | Your account inventory and pending items |
| `/c account item add <accountItemId> [pending]` | Grant an account item, or put it in the pending list |
| `/c account entitlement list` | Your account and character entitlements |
| `/c account entitlement add <id> <n>` | Add to an entitlement (also `set`) |
| `/c store mode` | The store's mode and the number of offers on sale |
| `/c store mode <paid or free>` | Charge for offers, or show every price as 0, until the server restarts (`STOREFRONT_MODE` keeps it) |
| `/c store list [text]` | Offers, filtered by name |
| `/c store info <offerId>` | An offer's kind, category, prices and sales |
| `/c store on <offerId>` | Put an offer on sale (`off` takes it off) |
| `/c store price <offerId> <premium> [omnibits]` | Change an offer's prices |
| `/c store reset <offerId>` | Back to the catalog's own settings |
| `/c store buy <offerId> [omnibits]` | Buy it, with the premium currency or Omnibits |
| `/c rewardtrack list` | Cosmic Reward Points and the reward tracks |
| `/c rewardtrack points <trackId> <n>` | Add points to a track |
| `/c rewardtrack reset <trackId>` | Forget a track's progress (log in again to see it) |
| `/c dailylogin` | Login days, streak and rewards waiting |
| `/c dailylogin set <days>` | Set the login days, none claimed |
| `/c dailylogin claim` | Claim the waiting rewards |
| `/c dailylogin reset` | Forget it; the next world entry counts day 1 |

In the store's paid mode (the default), the premium currencies exist only through these grants and the
website's account pages: there is no payment.

## Social

### Guilds

These skip the registrar's level, fee and travel, and fill what the game would take hours to earn. "Your guild"
is the guild you belong to, or else your first circle.

| Command | What it does |
|---|---|
| `/c guild` | The guilds and circles you are in |
| `/c guild create <name>` | Make a guild, with no level, fee or registrar |
| `/c guild circle <name>` | Make a circle |
| `/c guild influence <n>` | Add influence to your guild (negative takes away) |
| `/c guild money <n>` | Add credits, in copper, to your guild's bank (negative takes away) |
| `/c guild give <tab> <itemId> [n]` | Put items in a tab (1 to 5) of your guild's bank |
| `/c guild perk <perkId>` | Unlock a perk for free |
| `/c guild forcerename` | Flag your guild, so its leader is asked for a new name |
| `/c guild disband` | Dissolve your guild |
| `/c guild leader <name>` | Make an online member the leader |

## Debugging

### Scripts and creatures

From NexusForever's script commands (`reload`), with testing aids added.

| Command | What it does |
|---|---|
| `/c script list` | The scripts loaded in your zone instance |
| `/c script errors` | Its recent script errors |
| `/c script reload` | Reload changed script modules and the encounter data |
| `/c script signal <name> [boss]` | Send a signal to your zone's map scripts; world bosses answer `summon`, `spawn_now` and `despawn` (`boss` picks one where a world has several) |
| `/c script cinematic <name>` | Play a cinematic to yourself: northern_wilds, everstar, crimson, levian or tutorial |
| `/c script damage <percent>` | Your target loses that share of its maximum health, dealt by you |
| `/c creature attack <spell4Id>` | Your target attacks with this spell from now on; 0 gives it back its own |
| `/c loot pinata [copper]` | A cash pinata (10 copper if not said) at your feet, for you alone, sent as a kill's drop |
| `/c loot pinata <mode> [copper]` | The same, narrowed down for a crash hunt: `nodisplay`, `unit`, `notify` or `faction` |
| `/c loot pinata kill` | Kill your target with GM damage, so it drops its loot as on any kill |

### The event stream

The server's event stream can record a fuller "debug" level of detail for chosen characters for a while.

| Command | What it does |
|---|---|
| `/c events debug on [hours]` | Record yourself (24 hours if not said); `off` stops |
| `/c events debug <name> on [hours]` | Record another character; `off` stops |
| `/c events debug global on [hours]` | Record everyone; `off` stops |
| `/c events status` | What is being recorded, and the stream's counts |

Each switch is written to the audit log, as the same switch on the website is.
