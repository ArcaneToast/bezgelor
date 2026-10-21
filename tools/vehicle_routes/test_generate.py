#!/usr/bin/env python3
"""Tests for generate.py (the quest vehicles' routes). Run:

    python3 -I tools/vehicle_routes/test_generate.py
"""
import math
import os
import sys
import unittest

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import generate as gen  # noqa: E402


class DesignedRoute(unittest.TestCase):
    def test_cruises_above_the_terrain_and_ends_over_both_ends(self):
        # A ridge 60 m high halfway between the vehicle and its destination.
        def height(x, z):
            return 60.0 if 140.0 <= x <= 160.0 else 0.0

        at, dest = (0.0, 0.0, 0.0), (300.0, 5.0, 0.0)
        points = gen.designed_points(at, dest, height)

        self.assertEqual(len(points), 31)
        self.assertEqual((points[0][0], points[0][2]), (0.0, 0.0))
        self.assertEqual((points[-1][0], points[-1][2]), (300.0, 0.0))
        for (x, y, z), (x2, _y2, z2) in zip(points, points[1:]):
            self.assertAlmostEqual(math.hypot(x2 - x, z2 - z), gen.STEP)
        # Never closer than CRUISE to the terrain within CLEARANCE of the line.
        for x, y, z in points:
            ground = max(height(x + dx, z) for dx in (-gen.CLEARANCE, 0.0, gen.CLEARANCE))
            self.assertGreaterEqual(y, ground + gen.CRUISE - 1e-6)
        # The ends are above the vehicle and the destination.
        self.assertGreaterEqual(points[0][1], at[1] + gen.CRUISE)
        self.assertGreaterEqual(points[-1][1], dest[1] + gen.CRUISE)
        # Smoothed: the climb to the ridge starts before it.
        self.assertGreater(points[10][1], gen.CRUISE)

    def test_off_the_map_no_route(self):
        self.assertIsNone(gen.designed_points((0.0, 0.0, 0.0), (100.0, 0.0, 0.0), lambda x, z: None))

    def test_destination_receiver_first_never_back_to_the_vehicle(self):
        goals = [('own marker', 1, (0.0, 0.0, 0.0), 3), ('next quest', 2, (9.0, 0.0, 0.0), 2),
                 ('later objective', 3, (5.0, 0.0, 0.0), 1), ('receiver', 4, (7.0, 0.0, 0.0), 0)]
        self.assertEqual(gen.designed_goal(goals)[0], 'receiver')
        self.assertEqual(gen.designed_goal(goals[:3])[0], 'later objective')
        self.assertEqual(gen.designed_goal(goals[:2])[0], 'next quest')
        self.assertIsNone(gen.designed_goal(goals[:1]))


@unittest.skipUnless(os.path.exists(os.path.join(gen.data_dir(None), 'Spline2.json')), 'needs the client tables')
class RealData(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.routes = {r['creature_id']: r for r in gen.build(gen.data_dir(None), '/nonexistent')['vehicle_routes']}

    def test_every_1_15_quest_vehicle_has_its_spline(self):
        expected = {20169: 5470, 30875: 9066, 31734: 9447, 34026: 10208, 34027: 10209,
                    69653: 22053, 69654: 22091, 69655: 22092, 69795: 22114, 69796: 22115}
        self.assertEqual({c: r['spline_ids'] for c, r in self.routes.items()},
                         {c: [s] for c, s in expected.items()})
        for r in self.routes.values():
            self.assertEqual(r['provenance'], 'derived')

    def test_the_stinger_lands_at_tempest_refuge_not_on_the_camera_spline(self):
        stinger = self.routes[20169]
        x, y, z = stinger['destination']
        # Quest 4767's receiver, WorldLocation2 12912, at Tempest Refuge.
        self.assertLess(math.hypot(x - 5182.5, z + 2302.0), 30.0)
        self.assertNotIn('6560', stinger['basis'].split('Also matching')[0])

    def test_a_hovering_end_lands_on_the_units_ground(self):
        # 9066 ends 8.6 m above the Shrine of the Guardian, where the Greenbough Guardian stands.
        self.assertAlmostEqual(self.routes[30875]['destination'][1], -879.082, places=2)

    def test_a_vehicle_no_objective_names_has_no_route(self):
        # The Greenbough Guardian at Woodhaven (47728), a Taxi spawned for 6805's arrival.
        self.assertNotIn(47728, self.routes)


if __name__ == '__main__':
    unittest.main()
