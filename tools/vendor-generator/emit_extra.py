"""Writes Reputation.lua and Sets.lua from extra.json (build_extra.lua), items.json and costs.json.
Usage: python3 emit_extra.py <genDir> <outDir>"""
import json, re, sys
gen, out_dir = sys.argv[1], sys.argv[2]
sys.path.insert(0, gen)
import regroup

data = json.load(open(gen + '/extra.json'))
items = json.load(open(gen + '/items.json'))
existing_ids = {int(l) for l in open(gen + '/existing_ids.txt') if l.strip()}
existing_keys = set(open(gen + '/existing_keys.txt').read().split())
existing_cost_names = {int(l.split('\t')[0]) for l in open(gen + '/existing_costnames.txt') if l.strip()}

SEASON_PREFIXES = [(p, label) for tab in ('Wrath', 'TBC') for p, label in regroup.SEASONS[tab]]
SEASON_PREFIXES.sort(key=lambda x: -len(x[0]))


def lua_str(s):
    return '"' + s.replace('\\', '\\\\').replace('"', '\\"') + '"'


def norm(v, m):
    return m if v == -1 else v & m


def profile(iid):
    it = items.get(str(iid))
    if not it:
        return None
    fe = it['FlagsExtra']
    fac = 1 if fe & 1 else (2 if fe & 2 else 0)
    return [it['class'], it['subclass'], it['InventoryType'], norm(it['AllowableClass'], 1535),
            norm(it['AllowableRace'], 1791), it['RequiredLevel'], fac]


def item_name(row):
    return re.sub(r'^=q\d=', '', row[1])


def season(groups):
    """Arena season of a PvP set block, from its first item's name (Wrathful, Brutal, Gladiator's...)."""
    if not groups['rows']:
        return None
    name = item_name(groups['rows'][0])
    for prefix, label in SEASON_PREFIXES:
        if name.startswith(prefix):
            return label
    return None


def disambiguate(groups):
    """10/25 man, heroic and arena season blocks of a set share AtlasLoot's set name; tell them apart."""
    for g in groups:
        s = season(g)
        if s:
            base = g['header'].split(' - ')[0]
            g['header'] = '%s - %s' % (base, s)
    seen = {}
    for g in groups:
        seen.setdefault(g['header'], []).append(g)
    for header, same in seen.items():
        if len(same) > 1 and header:
            for g in same:
                ilvl = items.get(str(g['rows'][0][0]), {}).get('ItemLevel') if g['rows'] else None
                if ilvl:
                    g['header'] = '%s (item level %d)' % (header, ilvl)


stats = {'vendor': 0, 'atlasloot': 0, 'source': 0, 'none': 0}
for inst in data:
    for e in inst['encounters']:
        for side in ('rows', 'alliance', 'horde'):
            groups = e.get(side)
            if not groups:
                continue
            if inst['category'] == 'Sets':
                disambiguate(groups)
            for g in groups:
                for r in g['rows']:
                    c = regroup.vendor_cost(r[0])
                    if c:
                        r[2] = c; stats['vendor'] += 1
                    elif r[2]:
                        stats['atlasloot'] += 1
                    elif r[3]:
                        stats['source'] += 1
                    else:
                        stats['none'] += 1

all_ids = set()
files = {'Reputation': [], 'Sets': []}
tables = {'Reputation': {}, 'Sets': {}}


def add_table(category, key, groups):
    assert key not in existing_keys, key
    assert key not in tables[category], key
    rows, slot = [], 0
    for g in groups:
        if g['header']:
            slot += 1
            rows.append('{%d, 0, %s}' % (slot, lua_str(g['header'])))
        for iid, name, cost, source in g['rows']:
            slot += 1
            all_ids.add(iid)
            if source:
                rows.append('{%d, %d, %s, %s, "", %s}' % (slot, iid, lua_str(name), lua_str(cost), lua_str(source)))
            else:
                rows.append('{%d, %d, %s, %s}' % (slot, iid, lua_str(name), lua_str(cost)))
    tables[category][key] = rows


instances = {'Reputation': [], 'Sets': []}
for inst in data:
    cat = inst['category']
    encs = []
    for e in inst['encounters']:
        key = e['id']
        icon = (', icon = ' + lua_str(e['icon'])) if e['icon'] else ''
        if 'rows' in e:
            add_table(cat, key, e['rows'])
            encs.append('{ %s, title = %s%s }' % (lua_str(key), lua_str(e['title']), icon))
        else:
            add_table(cat, key + '_A', e['alliance']); add_table(cat, key + '_H', e['horde'])
            encs.append('{ %s, title = %s, sides = true%s }' % (lua_str(key), lua_str(e['title']), icon))
    icon = (', icon = ' + lua_str(inst['icon'])) if inst.get('icon') else ''
    instances[cat].append('    { name = %s, expansion = %s, tab = %s%s, encounters = {\n        %s,\n    } },' % (
        lua_str(inst['name']), lua_str(cat), lua_str(inst['tab']), icon, ',\n        '.join(encs)))

# Profiles (item type and use requirements) for items no other file has, so advanced search can filter them.
new_profiles, by_id, missing, index = [], {}, [], {}
profile_owner = {}
for cat in ('Reputation', 'Sets'):
    ids = set()
    for rows in tables[cat].values():
        for r in rows:
            m = re.match(r'\{\d+, (\d+),', r)
            if m and int(m.group(1)) > 0:
                ids.add(int(m.group(1)))
    profile_owner[cat] = ids
assigned = set()
profiles_by_cat = {}
for cat in ('Reputation', 'Sets'):
    plist, pmap, pidx = [], {}, {}
    for iid in sorted(profile_owner[cat]):
        if iid in existing_ids or iid in assigned:
            continue
        p = profile(iid)
        if not p:
            missing.append(iid); continue
        t = tuple(p)
        if t not in pidx:
            plist.append(p); pidx[t] = len(plist)
        pmap[iid] = pidx[t]
        assigned.add(iid)
    profiles_by_cat[cat] = (plist, pmap)

HEADERS = {
    'Reputation': [
        '-- Reputation rewards adapted from AtlasLoot Enhanced v5.11.04 by Hegarol and the AtlasLoot team',
        '-- (see LICENSE-AtlasLoot.txt for GPLv2 terms), one entry per faction in the order of AtlasLoot\'s',
        '-- reputation menus, with the rewards grouped by the reputation level they need.',
    ],
    'Sets': [
        '-- Tier and PvP armor sets adapted from AtlasLoot Enhanced v5.11.04 by Hegarol and the AtlasLoot team',
        '-- (see LICENSE-AtlasLoot.txt for GPLv2 terms), in the order of AtlasLoot\'s set and PvP menus: one entry',
        '-- per set menu and one page per class with every set of that class together.',
    ],
}
for cat, flag in (('Reputation', 'reputation'), ('Sets', 'sets')):
    lines = ['local _, journal = ...', ''] + HEADERS[cat] + [
        '-- Prices come from the AzerothCore 3.3.5 vendor tables (npc_vendor and ItemExtendedCost.dbc) where a',
        '-- vendor sells the item, else AtlasLoot. Rows hold slot, item ID, AtlasLoot name, cost and, after an',
        '-- empty field, where the item drops or how it is earned. Rows with item ID 0 are section headers.',
        '-- Generated by tools/vendor-generator (build_extra.lua, emit_extra.py); edit those rather than this file.',
        'local lootTables = journal.lootTables']
    for key in sorted(tables[cat]):
        lines.append('lootTables[%s] = {' % lua_str(key))
        lines.extend('    ' + r + ',' for r in tables[cat][key])
        lines.append('}')
    plist, pmap = profiles_by_cat[cat]
    lines += ['', '-- Item types and use requirements for items no other file lists, from the AzerothCore item_template',
              '-- table (snapshot 5b770ccdfaca790c0037c6ca0a753a39e0202c91), in the itemProfiles layout.',
              'do', '    local profiles = {']
    lines.extend('        { %s },' % ', '.join(map(str, p)) for p in plist)
    lines += ['    }', '    local profileByID = {']
    pairs_ = ['[%d] = %d' % (i, pmap[i]) for i in sorted(pmap)]
    for k in range(0, len(pairs_), 8):
        lines.append('        ' + ', '.join(pairs_[k:k + 8]) + ',')
    lines += ['    }', '    local offset = #journal.itemProfiles',
              '    for index, profile in ipairs(profiles) do journal.itemProfiles[offset + index] = profile end',
              '    for id, index in pairs(profileByID) do journal.itemProfileByID[id] = offset + index end', 'end', '']
    if cat == 'Reputation':
        pass
    lines.append('journal.%sInstances = {' % flag)
    lines.extend(instances[cat])
    lines += ['}', '', 'for _, instance in ipairs(journal.%sInstances) do' % flag,
              '    instance.vendor = true', '    instance.%s = true' % flag, '    instance.map = false',
              '    table.insert(journal.instances, instance)', 'end']
    # Exchange items (tier tokens and the like) the vendor files do not name yet.
    extra = {i: n for i, n in regroup.cost_items.items() if i not in existing_cost_names}
    if extra and cat == 'Sets':
        lines += ['', '-- Items a vendor takes in exchange that the other vendor lists do not name.',
                  'journal.costItemNames = journal.costItemNames or {}']
        lines.extend('journal.costItemNames[%d] = %s' % (i, lua_str(extra[i])) for i in sorted(extra))
    open('%s/%s.lua' % (out_dir, cat), 'w', newline='\n').write('\n'.join(lines) + '\n')

print('costs', stats, 'tables', {c: len(t) for c, t in tables.items()}, 'items', len(all_ids),
      'new profiles', {c: len(p[0]) for c, p in profiles_by_cat.items()}, 'missing', missing,
      'cost item names', len({i for i in regroup.cost_items if i not in existing_cost_names}))
