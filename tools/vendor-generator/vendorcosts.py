"""Collects 3.3.5 vendor prices for items from AzerothCore npc_vendor + ItemExtendedCost.dbc (CSV dump)."""
import csv, json, re, sys
src = open('/root/dl/npc_vendor.sql', encoding='utf-8').read()
costs = {}
for m in re.finditer(r"\((\d+),(-?\d+),(-?\d+),(\d+),(\d+),(\d+),", src):
    entry, slot, item, maxcount, incr, ext = map(int, m.groups())
    if item > 0:
        costs.setdefault(item, set()).add(ext)
iec = {}
with open('/root/dl/iec.csv') as f:
    rows = list(csv.reader(f))[1:]
def num(v):
    v = v.strip()
    return int(v, 16) if v.startswith('0x') else int(v or 0)
for r in rows:
    if not r or not r[0].strip():
        continue
    v = [num(x) for x in r[:15]]
    iec[v[0]] = {'honor': v[1], 'arena': v[2], 'bracket': v[3], 'items': v[4:9], 'counts': v[9:14], 'rating': v[14]}
json.dump({'vendor': {k: sorted(v) for k, v in costs.items()}, 'iec': iec}, open('/root/gen/costs.json', 'w'))
print(len(costs), 'vendor items', len(iec), 'extended costs')
