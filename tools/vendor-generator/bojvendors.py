"""Post-process for the Badge of Justice pages (Emblems > TBC > Badge of Justice) in Vendors.lua (0.15.2).
AtlasLoot's HardMode* tables only say "Shattrath City" / "Sunwell Isle"; this regroups each page by the
AzerothCore vendor that sells the item (npc_vendor + ItemExtendedCost needing item 29434), keeps AtlasLoot's
item order inside each vendor, checks every price against AzerothCore and drops rows nobody sells for badges.
Usage: python3 bojvendors.py <boj.json> <Vendors.lua in> <Vendors.lua out>
boj.json = {npcEntry: [[item, name, [[costItem, count], ...], honor, arena], ...]} (see README)."""
import json, re, sys
VENDORS = [  # display order and heading text
    ('18525', "G'eras (Shattrath City)"),
    ('27667', "Anwehu (Isle of Quel'Danas)"),
    ('27666', "Ontuvo (Isle of Quel'Danas)"),
    ('26089', "Kayri (Isle of Quel'Danas)"),
]
boj = json.load(open(sys.argv[1]))
seller, price = {}, {}
for npc, rows in boj.items():
    for item, _, cost, honor, arena in rows:
        seller.setdefault(item, npc)
        assert len(cost) == 1 and not honor and not arena, (item, cost)
        price[item] = '%d #heroic#' % cost[0][1]
txt = open(sys.argv[2], encoding='utf-8').read()
row_re = re.compile(r'    \{(\d+), (\d+), "([^"]*)"(?:, "([^"]*)")?\},\n')
problems, dropped = [], []

def rebuild(m):
    name, body = m.group(1), m.group(2)
    rows = [(int(r.group(2)), r.group(3), r.group(4)) for r in row_re.finditer(body)]
    assert ''.join(r.group(0) for r in row_re.finditer(body)) == body, name
    items = [r for r in rows if r[0] != 0]
    by_type = rows[0][0] == 0 and rows[0][1] in ('Cloth', 'Leather', 'Mail', 'Plate')
    out = []
    if by_type:  # Fire resistance page: keep armor-type headings, one vendor
        for item, text, cost in rows:
            if item and item not in seller:
                dropped.append((name, item, text)); continue
            out.append((item, text, cost))
    else:
        for npc, heading in VENDORS:
            mine = [r for r in items if seller.get(r[0]) == npc]
            if mine:
                out.append((0, heading, None)); out += mine
        for r in items:
            if r[0] not in seller:
                dropped.append((name, r[0], r[1]))
    for item, text, cost in out:
        if item and cost != price[item]:
            problems.append((name, item, cost, price[item]))
    lines = []
    for i, (item, text, cost) in enumerate(out, 1):
        lines.append('    {%d, %d, "%s"%s},\n' % (i, item, text, '' if cost is None else ', "%s"' % cost))
    return 'lootTables["%s"] = {\n%s}' % (name, ''.join(lines))

new, n = re.subn(r'lootTables\["(VendorHardMode\w+)"\] = \{\n(.*?)\}(?=\n)', rebuild, txt, flags=re.S)
assert n == 10, n
assert not problems, problems
covered = set(int(x) for x in re.findall(r'\{\d+, (\d+), "=q', ''.join(re.findall(r'lootTables\["VendorHardMode\w+"\] = \{.*?\n\}', new, re.S))))
missing = set(seller) - covered
print('pages', n, 'dropped', dropped, 'not shown', sorted(missing))
open(sys.argv[3], 'w', encoding='utf-8').write(new)
