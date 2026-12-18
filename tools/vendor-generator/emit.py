"""Writes Vendors.lua from vendors.json (AtlasLoot structure), items.json (AzerothCore) and profiles.txt (existing)."""
import json, sys
vendors = json.load(open('/root/gen/vendors.json'))
sys.path.insert(0, '/root/gen')
import regroup
SKILLS = json.load(open('/root/gen/skills.json'))
for tab in ('Wrath', 'TBC'):
    vendors = regroup.regroup_pvp(vendors, tab)
vendors = regroup.split_crafting(vendors)
print('costs', regroup.apply_costs(vendors))
items = json.load(open('/root/gen/items.json'))
existing = {int(l.split()[0]): list(map(int, l.split()[1:])) for l in open('/root/gen/profiles.txt')}
lootKeys = set(open('/root/gen/lootkeys.txt').read().split())
out_path = sys.argv[1]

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

tables = {}
table_category = {}
CURRENT = [None]
def add_table(key, groups):
    assert key not in lootKeys, key
    assert key not in tables, key
    rows, slot = [], 0
    for g in groups:
        if g['header']:
            slot += 1
            rows.append('{%d, 0, %s}' % (slot, lua_str(g['header'])))
        for row in g['rows']:
            iid, name, cost = row[0], row[1], row[2]
            slot += 1
            if len(row) > 3:
                spell, skill, source, icon = row[3], row[4], row[5], row[6]
                known = SKILLS.get(str(spell), {})
                skill = skill or known.get('rank', 0)
                recipe = known.get('recipe', 0)
                if not source:
                    source = 'Trainer' if known.get('trainer') else ''
                recipe_cost = (regroup.vendor_cost(recipe) or '') if recipe else ''
                rows.append('{%d, %d, %s, "", %d, %d, %s, %s, %d, %s}' % (slot, iid, lua_str(name), spell, skill,
                            lua_str(source), lua_str(icon), recipe, lua_str(recipe_cost)))
            else:
                rows.append('{%d, %d, %s, %s}' % (slot, iid, lua_str(name), lua_str(cost)))
    tables[key] = rows
    table_category[key] = CURRENT[0]

all_ids = set()
inst_lua = []
inst_category = []
for inst in vendors:
    CURRENT[0] = inst['category']
    encs = []
    for e in inst['encounters']:
        key = 'Vendor' + e['id']
        if 'rows' in e:
            add_table(key, e['rows']); groups = [e['rows']]
            encs.append('{ %s, title = %s, icon = %s }' % (lua_str(key), lua_str(e['title']), lua_str(e['icon'])) if e['icon'] else '{ %s, title = %s }' % (lua_str(key), lua_str(e['title'])))
        else:
            add_table(key + '_A', e['alliance']); add_table(key + '_H', e['horde']); groups = [e['alliance'], e['horde']]
            encs.append('{ %s, title = %s, sides = true%s }' % (lua_str(key), lua_str(e['title']), (', icon = ' + lua_str(e['icon'])) if e['icon'] else ''))
        for gs in groups:
            for g in gs:
                for r in g['rows']:
                    if r[0] > 0:
                        all_ids.add(r[0])
    icon = (', icon = ' + lua_str(inst['icon'])) if inst['icon'] else ''
    inst_category.append(inst['category'])
    inst_lua.append('    { name = %s, expansion = %s, tab = %s%s, encounters = {\n        %s,\n    } },' % (
        lua_str(inst['name']), lua_str(inst['category']), lua_str(inst['tab']), icon, ',\n        '.join(encs)))

new_profiles, by_id, missing = [], {}, []
index = {}
for iid in sorted(all_ids):
    if iid in existing:
        continue
    p = profile(iid)
    if not p:
        missing.append(iid); continue
    t = tuple(p)
    if t not in index:
        new_profiles.append(p); index[t] = len(new_profiles)
    by_id[iid] = index[t]

lines = []
lines.append('local _, journal = ...')
lines.append('')
lines.append('-- Emblem and PvP vendor rewards adapted from AtlasLoot Enhanced v5.11.04 by Hegarol and the')
lines.append('-- AtlasLoot team. See LICENSE-AtlasLoot.txt for GPLv2 terms. Categories, entries and rows follow')
lines.append("-- AtlasLoot's own menus (Set and PvP menus) in their menu order.")
lines.append('-- PvP rewards from Wrath and TBC are regrouped by arena season. Prices come from the AzerothCore')
lines.append('-- 3.3.5 vendor tables (npc_vendor and ItemExtendedCost.dbc) where a vendor sells the item, else AtlasLoot.')
lines.append('-- Rows hold slot, item ID, AtlasLoot name and cost; rows with item ID 0 are section headers. Recipe rows')
lines.append('-- add spell ID, required skill, where it is learned and an icon; enchants use the negative spell ID as item ID.')
lines.append('-- Generated from the installed AtlasLoot data; edit the generator rather than this file by hand.')
lines.append('local lootTables = journal.lootTables')
for key in sorted(k for k in tables if table_category[k] != 'Crafting'):
    lines.append('lootTables[%s] = {' % lua_str(key))
    for r in tables[key]:
        lines.append('    ' + r + ',')
    lines.append('}')
lines.append('')
lines.append('-- Item types and use requirements for vendor items that no instance drops, from the AzerothCore')
lines.append('-- item_template table (snapshot 5b770ccdfaca790c0037c6ca0a753a39e0202c91), in the itemProfiles layout.')
lines.append('do')
lines.append('    local profiles = {')
for p in new_profiles:
    lines.append('        { %s },' % ', '.join(map(str, p)))
lines.append('    }')
lines.append('    local profileByID = {')
pairs = ['[%d] = %d' % (i, by_id[i]) for i in sorted(by_id)]
for k in range(0, len(pairs), 8):
    lines.append('        ' + ', '.join(pairs[k:k + 8]) + ',')
lines.append('    }')
lines.append('    local offset = #journal.itemProfiles')
lines.append('    for index, profile in ipairs(profiles) do journal.itemProfiles[offset + index] = profile end')
lines.append('    for id, index in pairs(profileByID) do journal.itemProfileByID[id] = offset + index end')
lines.append('end')
lines.append('')
names = {}
for iid, name in regroup.cost_items.items():
    names.setdefault(name, []).append(iid)
lines.append('-- Items a vendor takes in exchange, such as the base tier piece and Mark of Sanctification.')
lines.append('journal.costItemNames = {')
for iid in sorted(regroup.cost_items):
    name = regroup.cost_items[iid]
    if len(names[name]) > 1 and iid == max(names[name]):
        name += ' (Heroic)'  # 52028-52030 are the heroic marks; the lower IDs are the normal ones.
    lines.append('    [%d] = %s,' % (iid, lua_str(name)))
lines.append('}')
lines.append('')
lines.append('journal.vendorInstances = {')
lines.extend(l for l, c in zip(inst_lua, inst_category) if c != 'Crafting')
lines.append('}')
lines.append('')
lines.append('for _, instance in ipairs(journal.vendorInstances) do')
lines.append('    instance.vendor = true')
lines.append('    instance.map = false')
lines.append('    table.insert(journal.instances, instance)')
lines.append('end')
open(out_path, 'w', newline='\n').write('\n'.join(lines) + '\n')

craft = ['local _, journal = ...', '',
         '-- Crafting recipes, crafted sets and profession daily rewards adapted from AtlasLoot Enhanced v5.11.04',
         '-- (AtlasLoot_Crafting, GPLv2, see LICENSE-AtlasLoot.txt), in the order of its Crafting menu.',
         '-- Recipe rows hold slot, created item ID (negative spell ID for enchants), name, "", spell ID, required skill,',
         '-- where it is learned, icon, recipe item ID and the recipe\'s 3.3.5 vendor price. Skill ranks and recipes not',
         '-- listed by AtlasLoot come from the AzerothCore trainer tables and recipe items.',
         '-- Generated from the installed AtlasLoot data; edit the generator rather than this file by hand.',
         'local lootTables = journal.lootTables']
for key in sorted(k for k in tables if table_category[k] == 'Crafting'):
    craft.append('lootTables[%s] = {' % lua_str(key))
    craft.extend('    ' + r + ',' for r in tables[key])
    craft.append('}')
craft += ['', 'journal.craftingInstances = {']
craft.extend(l for l, c in zip(inst_lua, inst_category) if c == 'Crafting')
craft += ['}', '', 'for _, instance in ipairs(journal.craftingInstances) do',
          '    instance.vendor = true', '    instance.crafting = true', '    instance.map = false',
          '    table.insert(journal.instances, instance)', 'end']
open(out_path.replace('Vendors.lua', 'Crafting.lua'), 'w', newline='\n').write('\n'.join(craft) + '\n')
print('tables', len(tables), 'items', len(all_ids), 'new profiles', len(new_profiles), 'mapped', len(by_id), 'missing', missing)
