"""Post-processing for vendors.json: PvP by season, and 3.3.5 prices from AzerothCore vendors."""
import json

ITEMS = json.load(open('/root/gen/items.json'))
COSTS = json.load(open('/root/gen/costs.json'))
CURRENCY_ITEMS = {
    49426: 'eoffrost', 47241: 'eoftriumph', 45624: 'eofconquest', 40753: 'eofvalor', 40752: 'eofheroism',
    29434: 'heroic', 47242: 'trophyofthecrusade', 43589: 'wintergraspmark', 43228: 'wintergrasp',
    37836: 'venturecoin', 28558: 'spiritshard', 26045: 'halaabattle', 26044: 'halaaresearch',
    20560: 'av', 20559: 'ab', 20558: 'wsg',
}
cost_items = {}

def money(copper):
    g, s, c = copper // 10000, copper // 100 % 100, copper % 100
    parts = []
    if g: parts.append('%d #gold#' % g)
    if s: parts.append('%d #silver#' % s)
    if c and not g: parts.append('%d #copper#' % c)
    return ' '.join(parts)

def vendor_cost(iid):
    """All distinct ways a 3.3.5 vendor sells the item, in AtlasLoot cost syntax."""
    exts = COSTS['vendor'].get(str(iid))
    if not exts:
        return None
    options = []
    for ext in exts:
        if ext == 0:
            price = ITEMS.get(str(iid), {}).get('BuyPrice', 0)
            text = money(price) if price else ''
        else:
            e = COSTS['iec'].get(str(ext))
            if not e:
                continue
            parts = []
            if e['honor']: parts.append('%d #faction#' % e['honor'])
            if e['arena']: parts.append('%d #arena#' % e['arena'])
            for item, count in zip(e['items'], e['counts']):
                if item:
                    token = CURRENCY_ITEMS.get(item)
                    if not token:
                        token = 'item:%d' % item
                        cost_items[item] = ITEMS.get(str(item), {}).get('name', 'Item %d' % item)
                    parts.append('%d #%s#' % (count, token))
            if e['rating']: parts.append('#reqrating# %d' % e['rating'])
            text = ' '.join(parts)
        if text and text not in options:
            options.append(text)
    return ' / '.join(options) if options else None

def apply_costs(vendors):
    stats = {'vendor': 0, 'atlasloot': 0, 'none': 0}
    for inst in vendors:
        for e in inst['encounters']:
            for side in ('rows', 'alliance', 'horde'):
                for g in e.get(side) or []:
                    for r in g['rows']:
                        if len(r) > 3 or r[0] < 0:
                            continue  # recipes have no price
                        c = vendor_cost(r[0])
                        if c:
                            r[2] = c; stats['vendor'] += 1
                        elif r[2]:
                            stats['atlasloot'] += 1
                        else:
                            stats['none'] += 1
    return stats

SEASONS = {
    'Wrath': [('Wrathful', 'Wrathful (Season 8)'), ('Relentless', 'Relentless (Season 7)'),
              ('Furious', 'Furious (Season 6)'), ('Deadly', 'Deadly (Season 5)'),
              ('Hateful', 'Hateful (honor)'), ('Savage', 'Savage (honor)')],
    'TBC': [('Brutal', 'Brutal (Season 4)'), ('Vengeful', 'Vengeful (Season 3)'),
            ('Merciless', 'Merciless (Season 2)'), ("Gladiator's", 'Gladiator (Season 1)'),
            ("Guardian's", "Guardian's (honor)")],
}
SOURCES = {
    'Wrath': ['Armor Sets', 'Accessories', 'Non-Set Epics', "Wrathful Gladiator's Weapons", 'Misc'],
    'TBC': ['Arena Sets', 'Accessories', 'Non-Set Epics', 'Arena Weapons'],
}
OTHER = {'Wrath': 'Battlemaster & Misc', 'TBC': 'Accessories & Misc'}
RENAME = {'Relic': 'Relics', "Wrathful Gladiator's Weapons": 'Weapons', 'Arena Weapons': 'Weapons',
          'Non-Set Epics': 'Non-Set', 'Misc': 'Misc'}
TAIL_ORDER = ['Accessories', 'Non-Set', 'Cloth', 'Leather', 'Mail', 'Plate', 'Relics', 'Weapons', 'Misc']

def item_name(row):
    return row[1].split('=', 2)[-1]

def regroup_pvp(vendors, tab):
    seasons = SEASONS[tab]
    sources = [i for i in vendors if i['category'] == 'PvP' and i['tab'] == tab and i['name'] in SOURCES[tab]]
    if not sources:
        return vendors
    groups = {}  # label -> {title -> {'icon','A':[(header,rows)],'H':[...]}}
    order = {}
    class_titles = []
    for inst in sources:
        for e in inst['encounters']:
            title = RENAME.get(e['title'], e['title'])
            if inst['name'] in ('Armor Sets', 'Arena Sets') and title not in class_titles:
                class_titles.append(title)
            sides = {'A': e.get('alliance') or e.get('rows'), 'H': e.get('horde') or e.get('rows')}
            for side, glist in sides.items():
                for g in glist:
                    for r in g['rows']:
                        first = item_name(r).split(' ')[0]
                        label = next((l for p, l in seasons if first == p), OTHER[tab])
                        entry = groups.setdefault(label, {}).setdefault(title, {'icon': e.get('icon') or inst.get('icon', ''), 'A': [], 'H': []})
                        bucket = entry[side]
                        if not bucket or bucket[-1][0] != g['header']:
                            bucket.append((g['header'], []))
                        bucket[-1][1].append(r)
    labels = [l for _, l in seasons if l in groups] + ([OTHER[tab]] if OTHER[tab] in groups else [])
    new = []
    for label in labels:
        titles = groups[label]
        ordered = [t for t in class_titles if t in titles] + [t for t in TAIL_ORDER if t in titles and t not in class_titles]
        ordered += [t for t in titles if t not in ordered]
        encs = []
        for t in ordered:
            ent = titles[t]
            a = [{'header': h, 'rows': rows} for h, rows in ent['A']]
            h = [{'header': hh, 'rows': rows} for hh, rows in ent['H']]
            key = (label.split(' ')[0].replace("'s", '') + t).replace(' ', '').replace('-', '').replace('&', 'And').replace("'", '').replace('/', '')
            enc = {'id': 'PvP' + tab + key, 'title': t, 'icon': ent['icon']}
            if json.dumps(a) == json.dumps(h):
                enc['rows'] = a
            else:
                enc['alliance'], enc['horde'] = a, h
            encs.append(enc)
        new.append({'name': label, 'category': 'PvP', 'tab': tab, 'icon': encs[0]['icon'], 'encounters': encs})
    out, placed = [], False
    for inst in vendors:
        if inst in sources:
            if not placed:
                out.extend(new); placed = True
            continue
        out.append(inst)
    return out


# ---- Crafting by expansion -------------------------------------------------------------
SKILLS = json.load(open('/root/gen/skills.json'))
EXPANSIONS = ['Wrath', 'TBC', 'Classic']
SUFFIXES = {' - Original WoW': 'Classic', ' - Burning Crusade': 'TBC', ' - Wrath of the Lich King': 'Wrath'}

def by_level(req, ilvl):
    if req:
        return 'Classic' if req <= 60 else 'TBC' if req <= 70 else 'Wrath'
    if ilvl:
        return 'Classic' if ilvl <= 65 else 'TBC' if ilvl <= 130 else 'Wrath'
    return None

def row_expansion(row):
    iid = row[0]
    it = ITEMS.get(str(iid)) if iid > 0 else None
    if len(row) > 3:
        spell = row[3]
        skill = row[4] or SKILLS.get(str(spell), {}).get('rank', 0)
        if skill and skill <= 300: return 'Classic'
        if skill and skill > 375: return 'Wrath'
        if skill and skill < 350: return 'TBC'
        if it and it['RequiredLevel']:
            return by_level(it['RequiredLevel'], 0)
        return 'Wrath' if spell >= 43000 else 'TBC' if skill else 'Classic'
    if it and it['class'] == 9 and it['RequiredSkillRank']:
        rank = it['RequiredSkillRank']
        return 'Classic' if rank <= 300 else 'TBC' if rank < 350 else 'Wrath' if rank > 375 else by_level(it['RequiredLevel'], it['ItemLevel']) or 'Wrath'
    return by_level(it['RequiredLevel'], it['ItemLevel']) if it else None

def split_crafting(vendors):
    crafting = [i for i in vendors if i['category'] == 'Crafting']
    if not crafting:
        return vendors
    out = {e: [] for e in EXPANSIONS}
    for inst in crafting:
        per = {e: [] for e in EXPANSIONS}   # expansion -> list of encounters
        for enc in inst['encounters']:
            title = enc['title']
            forced = None
            for suffix, exp in SUFFIXES.items():
                if title.endswith(suffix):
                    title, forced = title[:-len(suffix)], exp
            sides = ['rows'] if 'rows' in enc else ['alliance', 'horde']
            buckets = {e: {s: [] for s in sides} for e in EXPANSIONS}
            whole = None
            if inst['tab'] == 'Sets':
                # A crafted set stays together: place it by its highest required level.
                levels = [ITEMS[str(r[0])]['RequiredLevel'] for g in enc[sides[0]] for r in g['rows'] if str(r[0]) in ITEMS]
                whole = by_level(max(levels or [0]), 0) or 'Classic'
            for side in sides:
                for g in enc[side]:
                    for r in g['rows']:
                        exp = forced or whole or row_expansion(r) or 'Classic'
                        # Professions that did not exist yet: Inscription came with Wrath, Jewelcrafting with TBC.
                        if inst['name'] == 'Inscription':
                            exp = 'Wrath'
                        elif inst['name'] == 'Jewelcrafting' and exp == 'Classic':
                            exp = 'TBC'
                        b = buckets[exp][side]
                        if not b or b[-1]['header'] != g['header']:
                            b.append({'header': g['header'], 'rows': []})
                        b[-1]['rows'].append(r)
            for exp in EXPANSIONS:
                if any(buckets[exp][s] for s in sides):
                    e2 = {'id': 'Craft' + exp + enc['id'], 'title': title, 'icon': enc.get('icon', '')}
                    for s in sides:
                        e2[s] = buckets[exp][s]
                    # Merge with an entry of the same name, such as Armor from the Old and BC pages.
                    same = next((x for x in per[exp] if x['title'] == title and ('rows' in x) == ('rows' in e2)), None)
                    if same:
                        for s in sides:
                            same[s].extend(e2[s])
                    else:
                        per[exp].append(e2)
        for exp in EXPANSIONS:
            if per[exp]:
                out[exp].append({'name': inst['name'], 'category': 'Crafting', 'tab': exp, 'icon': inst.get('icon', ''),
                                 'encounters': per[exp]})
    result = [i for i in vendors if i['category'] != 'Crafting']
    for exp in EXPANSIONS:
        result.extend(out[exp])
    return result
