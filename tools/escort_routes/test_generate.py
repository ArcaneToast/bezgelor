#!/usr/bin/env python3
"""Tests for generate.py (the escort and tour objectives' routes). Run:

    python3 -I tools/escort_routes/test_generate.py
"""
import os
import sys
import unittest

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import generate as gen  # noqa: E402

TERRAIN = os.environ.get('BEZGELOR_TERRAIN_DIR') or os.path.join(gen.vr.DATA_HOME, 'terrain')


class Text(unittest.TestCase):
    class Tables:
        texts = {}

        def text(self, tid):
            return self.texts.get(tid, '')

    def kind(self, text, otype=5, oid=1, boarding=()):
        t = self.Tables()
        t.texts = {7: text}
        return gen.escort_kind(t, {'ID': oid, 'type': otype, 'localizedTextIdFull': 7}, set(boarding))

    def test_escorts_follows_and_tours(self):
        self.assertEqual(self.kind('Escort $(creature=32509) as he explores the excavation site'), 'escort')
        self.assertEqual(self.kind('Follow $(creature=19728) to the Hologram Base'), 'escort')
        self.assertEqual(self.kind('Join $creature=53147 as he gives you a tour of Woodhaven'), 'escort')

    def test_a_watch_is_waiting_for_a_unit_to_do_something(self):
        self.assertEqual(self.kind('Wait for a $(creature=19387) to detonate antitank mines'), 'watch')
        # Waiting for a race or an ambusher is not watching a unit go somewhere.
        self.assertIsNone(self.kind('Ride your hoverboard to the Starting Line and wait for the race to start'))
        self.assertIsNone(self.kind('Commune with the $(creature=30920) and wait for a $(creature=31245) in a Burrow'))

    def test_not_escorts(self):
        self.assertIsNone(self.kind('Follow the Scent Trail from the poacher camp to the den'))
        self.assertIsNone(self.kind('Follow the power cables that lead north'))
        self.assertIsNone(self.kind('Secure the prisoner $(creature=71178) for escort to $(creature=51115)', 12))
        # Credited by arriving or talking already, or a kill, or a checklist.
        for otype in (3, 17, 18, 22, 2, 14):
            self.assertIsNone(self.kind('Follow $(creature=1) to the camp', otype), otype)
        # The boarding of a vehicle: "Hop on ... for a tour" is done by boarding.
        self.assertIsNone(self.kind('Hop on $(creature=69653) for a tour of Thayd', 5, 18895, {18895}))


class Designed(unittest.TestCase):
    def test_on_the_ground_when_both_ends_are(self):
        height = lambda x, z: x / 10.0  # noqa: E731
        points, on_ground = gen.designed_points((0.0, 0.0, 0.0), (100.0, 10.0, 0.0), height)
        self.assertTrue(on_ground)
        self.assertEqual(len(points), 11)
        for x, y, _z in points:
            self.assertAlmostEqual(y, x / 10.0)

    def test_in_a_cave_straight_between_the_ends(self):
        # Both ends 100 m under the height map: the line keeps between their heights.
        points, on_ground = gen.designed_points((0.0, -100.0, 0.0), (50.0, -80.0, 0.0), lambda x, z: 0.0)
        self.assertFalse(on_ground)
        self.assertEqual([p[1] for p in points], [-100.0, -96.0, -92.0, -88.0, -84.0, -80.0])

    def test_off_the_map_none(self):
        self.assertEqual(gen.designed_points((0.0, 0.0, 0.0), (50.0, 0.0, 0.0), lambda x, z: None), (None, None))


@unittest.skipUnless(os.path.exists(os.path.join(gen.vr.data_dir(None), 'Spline2.json')), 'needs the client tables')
class RealData(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        terrain = TERRAIN if os.path.isdir(TERRAIN) else '/nonexistent'
        cls.records = {r['objective_id']: r for r in gen.build(gen.vr.data_dir(None), terrain)['escort_routes']}

    def test_the_escorts_and_watches_and_their_splines(self):
        escorts = {o: (r['quest_id'], r['kind'], r['creature_id'], r.get('spline_ids'))
                   for o, r in self.records.items() if r['kind'] != 'ride'}
        self.assertEqual(escorts, {
            6165: (4526, 'escort', 12535, [3377]),    # the Spatial Anomaly, from the ship wreckage
            6604: (4749, 'escort', 17499, [4323]),    # the Pack Kurg, to Tempest Refuge's Supply Handlers
            7116: (4762, 'watch', 19387, [5038]),     # the Crimson Siege Tank, onto the mines
            7035: (4945, 'escort', 52088, [4821]),    # the Exile Field Agent, to the Rear Entrance
            7169: (5014, 'escort', 19720, [6129]),    # Sera Melfield, to the Hologram Base
            7305: (5101, 'escort', 20035, [5447]),    # the Exile Tank, to its post
            10421: (6588, 'escort', 31223, [9065]),   # the Lifter's escort, to Lightreach Mission
            12598: (6878, 'escort', 32509, [9681]),   # Calidor, through the excavation site
            15832: (8816, 'escort', 46664, None),     # Myyn Longweed: no spline, designed
            16462: (9087, 'escort', 53147, [17362]),  # Rogum's tour of Woodhaven
            16591: (9170, 'escort', 54707, [17712]),  # Demydra's tour of Bloodfire Village
        })
        for o, r in self.records.items():
            if r.get('spline_ids'):
                self.assertEqual(r['provenance'], 'derived', o)

    def test_the_rides(self):
        rides = {o: r['vehicle_creature_id'] for o, r in self.records.items() if r['kind'] == 'ride'}
        self.assertEqual(rides, {11579: 31734, 12984: 34026, 12986: 34027, 18896: 69653, 18898: 69654,
                                 18900: 69655, 18913: 69791, 18915: 69795, 18917: 69796})

    def test_calidors_node_events_check_off_the_five_strange_panels(self):
        events = self.records[12598]['events']
        self.assertEqual([e['event_id'] for e in events], [1, 2, 3, 4, 5])
        self.assertEqual({(e['creature_id'], e['objective_id']) for e in events}, {(32742, 12698)})
        self.assertEqual(len({tuple(e['at']) for e in events}), 5)

    def test_the_copies_of_an_npc_for_its_steps(self):
        # Rogum gives "Touring Woodhaven"; his "Escort Target" copy walks the tour.
        self.assertEqual(self.records[16462]['copies'], [53295])
        # The Exile Tank: its "Personal" unit walks; the stuck one gave the quest, the third waits at the post.
        self.assertEqual((self.records[7305]['creature_id'], self.records[7305]['copies']), (20035, [20036, 20063]))

    def test_speeds_from_the_model(self):
        self.assertEqual(self.records[7305]['speed'], 4.0)    # the Exile Tank's walkLand
        self.assertEqual(self.records[6604]['speed'], 9.0)    # the Pack Kurg: walkLand 5 x MoveSpeedMultiplier 1.8
        self.assertEqual(self.records[12598]['speed'], gen.WALK)

    @unittest.skipUnless(os.path.isdir(TERRAIN), 'needs the terrain heights')
    def test_myyns_designed_line_runs_out_of_the_cave(self):
        r = self.records[15832]
        self.assertEqual(r['provenance'], 'guess')
        # From where the player finds him (WorldLocation2 37990) to his objective's marker (38007).
        self.assertLess(gen.vr.h(r['start'], (2568.0, -1039.0, -1351.0)), 2.0)
        self.assertLess(gen.vr.h(r['destination'], (2504.0, -906.0, -1560.0)), 2.0)


if __name__ == '__main__':
    unittest.main()
