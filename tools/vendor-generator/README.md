# Vendors.lua generator

Rebuilds `CodexOfAzeroth_Vendors/Vendors.lua` from the installed AtlasLoot Enhanced data.

Since 0.14.0 the addon is three folders: `CodexOfAzeroth` (code, instance lists, map pins),
`CodexOfAzeroth_Loot` (LoadOnDemand: LootData.lua, DropRates.lua, TacticsData.lua) and
`CodexOfAzeroth_Vendors` (LoadOnDemand: Vendors, Crafting, Reputation, Sets). The generated files
keep their format; write them into `CodexOfAzeroth_Vendors/`. Scripts that take an addon directory
now take the AddOns directory that holds all three.

1. `structure.lua` lists which AtlasLoot menus become which journal category, tab and group (in AtlasLoot's menu order). Add reputation or set menus here.
2. `python3 items.py item_template.sql items.json` parses AzerothCore's item_template (snapshot 5b770ccdfaca790c0037c6ca0a753a39e0202c91).
3. `lua5.1 dumpprofiles.lua LootData.lua > profiles.txt` and `lua5.1 keys.lua > lootkeys.txt` record what LootData already has.
4. `lua5.1 dump.lua <AddOnsDir> x > vendors.json`, then `python3 emit.py Vendors.lua`.
5. `lua5.1 test.lua <AddOnsDir> Horde` is an offline smoke test of the loot logic.

Paths in the scripts point at /root/gen and /root/work; adjust them before reuse.

Prices: `vendorcosts.py` reads AzerothCore `npc_vendor.sql` (same snapshot) and an ItemExtendedCost.dbc CSV dump
(AzerothShard/azerothshard-core modules/dbc_tools/dbc/ItemExtendedCost.dbc.csv) into costs.json. `regroup.py`
regroups Wrath/TBC PvP by arena season and replaces AtlasLoot prices with the 3.3.5 vendor prices; emit.py calls it.

## Reputation and Sets (0.12.0)

`structure_extra.lua` lists the AtlasLoot menus behind the Reputation (one entry per faction, rewards grouped by
reputation level) and Sets (one entry per set menu, one page per class) categories.

1. Steps 2 and the `vendorcosts.py` price step above (items.json, costs.json; regroup.py also wants a skills.json, `{}` is enough here).
2. `lua5.1 existing.lua <AddOnsDir> existing_ids.txt existing_keys.txt existing_costnames.txt` records what the other data files hold.
3. `lua5.1 build_extra.lua <AddOnsDir> <genDir> summary` prints the structure; without `summary` it writes JSON: `> extra.json`.
4. `python3 emit_extra.py <genDir> <outDir>` writes Reputation.lua and Sets.lua.
5. `lua5.1 test_extra.lua <AddOnsDir> Horde` (and Alliance) checks every page and a few advanced searches.

## Encounter names and UI tests (0.14.0)

- `tools/build_encounter_names.lua <AddOnsDir> tools/tests/stubs.lua > CodexOfAzeroth/Data/EncounterNames.lua`
  regenerates the boss names the core addon needs before the loot data loads. Rerun after changing LootData.lua or a catalog.
- `tools/tests/scenario.lua <AddOnsDir> <browse|search|favorites|advanced|map> [Horde|Alliance] [migrated]` clicks through
  the whole journal UI with stubbed frames and prints what it shows. Run it on the old and new versions and diff the
  output to check a refactor changes nothing (only the "loads" lines may differ).
- `tools/tests/lazy_test.lua <AddOnsDir>` shows when the data addons load; `tools/tests/measure.lua <AddOnsDir>` prints Lua memory per stage.

## Badge of Justice vendors (0.15.2)

The Badge of Justice pages (Emblems > TBC, AtlasLoot's 70TOKENMENU / HardMode* tables) are grouped by the vendor that
sells each item: G'eras (Shattrath), Anwehu, Ontuvo and Kayri (Isle of Quel'Danas). After `emit.py`, run
`python3 bojvendors.py boj.json Vendors.lua Vendors.lua`. boj.json = every npc_vendor row whose ItemExtendedCost needs
item 29434, as `{npcEntry: [[item, name, [[costItem, count]], honor, arena], ...]}`. The script fails if any price
differs from AzerothCore, and drops rows nobody sells for badges.
- `sh tools/tests/run_all.sh <AddOnsDir>/` runs every offline check (options, favorite loot, set preview, lazy loading,
  scenario, loot logic, reputation and sets) and prints ok/FAIL per check (0.18.1).

## Item levels (0.19.0)

`CodexOfAzeroth_Loot/ItemLevels.lua` holds the item level of every weapon and armor piece the journal lists
(not shirts, tabards or heirlooms). Rerun after the loot or vendor data changes:

1. `python3 items.py item_template.sql items.json` (step 2 above).
2. `lua5.1 gearids.lua <AddOnsDir> > gearids.txt`
3. `python3 itemlevels.py items.json gearids.txt <AddOnsDir>/CodexOfAzeroth_Loot/ItemLevels.lua`
