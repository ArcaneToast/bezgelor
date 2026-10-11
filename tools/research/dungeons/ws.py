import json, os, pickle, functools, sys
S = os.environ.get("DUNGEON_SCRATCH", os.path.expanduser("~/.cache/bezgelor-dungeon-research"))
T = S + "/tbl"
REPO = os.environ.get("BEZGELOR_ROOT", os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "..")))
TEXTS = os.path.join(REPO, "apps/bezgelor_data/priv/data/texts.json")


@functools.lru_cache(None)
def tbl(name):
    pk = f"{T}/{name}.pkl"
    if os.path.exists(pk):
        return pickle.load(open(pk, "rb"))
    d = json.load(open(f"{T}/{name}.json"))
    rows = d[list(d.keys())[0]]
    idx = {r["ID"]: r for r in rows}
    pickle.dump(idx, open(pk, "wb"), protocol=5)
    return idx


@functools.lru_cache(None)
def _texts():
    pk = S + "/texts.pkl"
    if os.path.exists(pk):
        return pickle.load(open(pk, "rb"))
    t = {int(k): v for k, v in json.load(open(TEXTS))["texts"].items()}
    pickle.dump(t, open(pk, "wb"), protocol=5)
    return t


def tx(i):
    return _texts().get(i, "") if i else ""
