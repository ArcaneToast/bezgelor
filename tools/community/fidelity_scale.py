"""The fidelity scale: one definition of every level, for each kind of thing rated.

The levels are numbers (0, 0+, 1, 1+, 2, 2+, 3), each with a word (Unbuilt, Working, Complete,
Checked; "+" is partway to the next) and, for each kind of thing rated, the test that earns it:

* SYSTEM: a game system (combat rules, quests, housing), rated by hand from its audits and tests;
* ZONE: a zone, rated by tools/community/fidelity_map.py from its measurements (``ceiling``);
* INSTANCE: a dungeon, adventure, raid or world boss, rated in tools/community/instance_results.py.

``PLAYER`` is what a player is told in the game (``/c progress``, through the guess index of
tools/provenance/guess_index.py): plain words, the same test, no jargon. The fidelity map's scale
table is generated from here, so the page, the game and the scripts cannot drift apart.
"""

ORDER = ['0', '0+', '1', '1+', '2', '2+', '3']

# One word per whole level; "+" always means partway to the next level, so 1+ is "Working+". The docs use
# the number and the word interchangeably ("Level 2" or "Complete").
WORDS = {0: 'Unbuilt', 1: 'Working', 2: 'Complete', 3: 'Checked'}
NAMES = {lvl: WORDS[int(lvl[0])] + ('+' if lvl.endswith('+') else '') for lvl in ORDER}

SYSTEM = {
    '0': 'Not built.',
    '0+': 'Built, not yet shown to work over the real protocol.',
    '1': 'A headless client uses it over the real protocol in a test, start to finish.',
    '1+': 'Level 1, and an audit against the retail record or the client\'s code covers part of it.',
    '2': 'Every documented rule is in, the guesses are labelled, and no per-case patch stands where a '
         'general rule exists.',
    '2+': 'Level 2, and part of it is checked against the client\'s code or retail captures.',
    '3': 'Checked: the client\'s own code agrees with ours (the oracle or a differential), or, where the '
         'client holds no code for the rule, the retail captures of the server\'s output do.',
}

ZONE = {
    '0': 'No creature spawns.',
    '0+': 'Creatures are placed, but no run has completed its quests up to the zone\'s top level band '
          'while finishing at least 80% of the quests it took.',
    '1': 'Headless or human runs completed its quests up to the zone\'s top level band and finished at '
         'least 80% of the quests they took.',
    '1+': 'Level 1, and at least 95% of its archived quest pages and of its creatures\' retail health '
          'captures agree with our data.',
    '2': 'Level 1+; no quest the levelling runs took stopped; its newest coverage sweep played every quest the '
         'game still offers to the hand-in, none failing; and at least 80% of its vendors with an archived page '
         'sell that list.',
    '2+': 'Level 2, and either 95% of its quest rewards agree with the archive or the client\'s message '
          'parser checked every packet of the runs.',
    '3': 'Level 2, with both: rewards agree (95%) and every packet checked by the client\'s parser.',
}

INSTANCE = {
    '0': 'Not built.',
    '0+': 'Researched or partly built; it cannot be run start to finish.',
    '1': 'Runs start to finish: spawns and trash, bosses with their real abilities, phases, an enrage '
         'where there is one, loot, entry and exit, lockouts.',
    '1+': 'Level 1, and some of the documented mechanics are in.',
    '2': 'Every documented mechanic is in: telegraphs, interrupt armor, add waves, medals, adventure '
         'branches, with timers taken from guides.',
    '2+': 'Level 2, and part of it is tuned by the encounter simulator.',
    '3': 'Tuned: the encounter simulator matches the guides and archived boss numbers (timings, health, '
         'damage), and headless groups run it end to end.',
}

# What a player is told, by the kind of place they are in.
PLAYER = {
    'zone': {
        '0': 'not built yet: no creatures are placed here',
        '0+': 'built, but our test characters have not played it through yet',
        '1': 'our test characters have played its quests through to the end',
        '1+': 'played through, and its quests and creatures match the original game\'s records',
        '2': 'our test characters have played every one of its quests to the end, and its quests, creatures '
             'and shops match the original game\'s records',
        '2+': 'every quest played to the end by our test characters, matches the records, and is partly '
              'checked against the original game itself',
        '3': 'every quest played to the end by our test characters, matches the records, and is checked '
             'against the original game itself',
    },
    'instance': {
        '0': 'not built yet',
        '0+': 'not yet playable from start to finish',
        '1': 'playable from start to finish: its bosses use their real abilities',
        '1+': 'playable from start to finish, with some of the original\'s mechanics',
        '2': 'every mechanic we could document is in, with timings from guides',
        '2+': 'every mechanic we could document is in, and it is partly tuned against recorded fights',
        '3': 'tuned against recorded fights and the guides\' numbers',
    },
}

for _table in (NAMES, SYSTEM, ZONE, INSTANCE, PLAYER['zone'], PLAYER['instance']):
    assert list(_table) == ORDER, 'every level is defined, in order'


def markdown_table():
    """The scale table of docs/community/fidelity-map.md."""
    rows = ['| Level | Word | A system | A zone | An instance |', '|---|---|---|---|---|']
    for lvl in ORDER:
        rows.append('| **%s** | **%s** | %s | %s | %s |' % (lvl, NAMES[lvl], SYSTEM[lvl], ZONE[lvl], INSTANCE[lvl]))
    return '\n'.join(rows)
