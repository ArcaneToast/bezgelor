"""The sample bot against a real Bezgelor server: log in, enter the world, walk, kill, loot, take a quest.

Skipped unless BOTKIT_E2E_EMAIL is set. Needs a running server and an account
(scripts/create_test_account.exs makes one on a server you run):

    BOTKIT_E2E_EMAIL=bot@example.com BOTKIT_E2E_PASSWORD=... \\
    BOTKIT_E2E_DATA=botkit-data.json python3 -m unittest tests.test_live_server -v

Optional: BOTKIT_E2E_HOST (127.0.0.1), BOTKIT_E2E_NAME (play this character; by
default each run creates a new Veteran-start Exile human warrior, so an account
holds at most 12 runs).
"""

from __future__ import annotations

import os
import unittest

from bezgelor_botkit.sample import Sample, parse_args

EMAIL = os.environ.get("BOTKIT_E2E_EMAIL")


@unittest.skipUnless(EMAIL, "BOTKIT_E2E_EMAIL is not set (no live server to play on)")
class LiveServer(unittest.IsolatedAsyncioTestCase):
    async def test_the_sample_plays_start_to_finish(self) -> None:
        argv = ["--host", os.environ.get("BOTKIT_E2E_HOST", "127.0.0.1"), "--email", EMAIL or "", "--quiet-moves"]
        if os.environ.get("BOTKIT_E2E_PASSWORD"):
            argv += ["--password", os.environ["BOTKIT_E2E_PASSWORD"]]
        if os.environ.get("BOTKIT_E2E_DATA"):
            argv += ["--data", os.environ["BOTKIT_E2E_DATA"]]
        if os.environ.get("BOTKIT_E2E_NAME"):
            argv += ["--name", os.environ["BOTKIT_E2E_NAME"]]
        sample = Sample(parse_args(argv))
        self.assertEqual(await sample.run(), 0)
        self.assertGreater(sample.walked, 5.0, "walked")
        self.assertIsNotNone(sample.killed, "killed a creature")
        self.assertTrue(sample.looted, "looted it")
        self.assertIsNotNone(sample.accepted, "accepted a quest")


if __name__ == "__main__":
    unittest.main()
