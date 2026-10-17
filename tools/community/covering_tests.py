#!/usr/bin/env python3
"""Run the tests the coverage sweep names in place of quests it skips, and record their results.

The sweep skips the Combat Training Room quests ("covered by training_room_session_test") and the New Player
Experience chain ("see npe_session_test") because those tests play them. The fidelity map counts such a skip as
played only when this report's newest run of the named test passed (tools/community/fidelity_map.py,
`covering_test`). Writes docs/community/test-reports/covering-tests-<date>.json:

    {"meta": {"commit", "date"}, "results": {"<test>": {"status": "pass"|"fail", "tests", "failures", "file"}}}

    python3 -I tools/community/covering_tests.py          # run every named test (through scripts/limited.sh)
"""
import datetime
import glob
import json
import os
import re
import subprocess

ROOT = os.path.normpath(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..'))
REPORTS = os.path.join(ROOT, 'docs', 'community', 'test-reports')
COVERED = re.compile(r'(?:covered by|see) (\w+_test)\b')
SUMMARY = re.compile(r'(\d+) tests?, (\d+) failures?')


def named_tests():
    """The test names the newest sweep reports give as covering skipped quests."""
    names = set()
    for p in glob.glob(os.path.join(REPORTS, 'coverage-sweep-*-*.json')):
        with open(p, encoding='utf8') as f:
            for r in json.load(f)['results']:
                if r['status'] == 'skipped':
                    for c in r.get('checks', []):
                        names.update(COVERED.findall(c.get('detail') or ''))
    return sorted(names)


def test_file(name):
    hits = glob.glob(os.path.join(ROOT, 'apps', '*', 'test', '**', name + '.exs'), recursive=True)
    return hits[0] if hits else None


def run(path):
    app_dir = path.split(os.sep + 'test' + os.sep)[0]
    rel = os.path.relpath(path, app_dir)
    out = subprocess.run([os.path.join(ROOT, 'scripts', 'limited.sh'), 'mix', 'test', rel], cwd=app_dir,
                         capture_output=True, text=True).stdout
    m = SUMMARY.findall(out)
    if not m:
        return {'status': 'fail', 'tests': 0, 'failures': 0, 'note': 'no ExUnit summary (did not run)'}
    tests, failures = map(int, m[-1])
    return {'status': 'pass' if tests > 0 and failures == 0 else 'fail', 'tests': tests, 'failures': failures}


def main():
    commit = subprocess.run(['git', 'rev-parse', '--short=8', 'HEAD'], cwd=ROOT, capture_output=True,
                            text=True).stdout.strip()
    date = datetime.date.today().isoformat()
    results = {}
    for name in named_tests():
        path = test_file(name)
        if not path:
            results[name] = {'status': 'fail', 'tests': 0, 'failures': 0, 'note': 'no such test file'}
            continue
        results[name] = dict(run(path), file=os.path.relpath(path, ROOT))
        print(name, results[name]['status'], results[name]['tests'], results[name]['failures'])
    out = os.path.join(REPORTS, 'covering-tests-%s.json' % date)
    with open(out, 'w', encoding='utf8') as f:
        json.dump({'meta': {'commit': commit, 'date': date}, 'results': results}, f, indent=1, sort_keys=True)
        f.write('\n')
    print('wrote', os.path.relpath(out, ROOT))


if __name__ == '__main__':
    main()
