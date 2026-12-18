<p align="center">
  <img src="docs/icon.png" alt="Codex of Azeroth icon" width="128" height="128">
</p>

<h1 align="center">Codex of Azeroth</h1>

A dungeon and loot journal for World of Warcraft 3.3.5a (Wrath of the Lich King, private servers
such as Warmane). Browse every Classic, Burning Crusade and Wrath instance boss by boss, with loot,
drop chances and short tactics, plus emblem, PvP, reputation, crafting and set rewards.

<!-- Screenshot: docs/screenshot.png -->

## Features

- Instance journal: all dungeons and raids by expansion, bosses with portraits, loot per difficulty
  (10/25, normal/heroic) and drop chances.
- Tactics tab per boss: overview, tank/healer/damage notes and abilities with spell tooltips.
- Vendors and collections: emblem and badge vendors, PvP by arena season, reputation rewards by
  standing, crafting by profession and tier/PvP sets by class.
- Search and advanced search (slot, armor or weapon type, quality, level, usable only).
- Favorites per character, with a gold glow, sound and chat line when a favorite drops or is up
  for a roll (Blizzard and ElvUI loot frames).
- Set preview on your own character when you hover a set or an item.
- Boss pins and a Codex button on the world map's instance maps.
- Saved instance lockouts for all your characters.
- Options in Esc > Interface > AddOns, minimap button and key binding. Uses ElvUI's look when ElvUI
  is loaded.

## Install

1. Download the latest release zip.
2. Extract it into `World of Warcraft/Interface/AddOns/`. You should get three folders:
   `CodexOfAzeroth`, `CodexOfAzeroth_Loot` and `CodexOfAzeroth_Vendors`. All three are needed.
3. Restart the game completely (a `/reload` does not find new addons).

The two data folders load on demand, the first time you open the journal, so they cost no memory
until then.

## Use

- `/codex` or `/coa` opens and closes the journal; `/codex help` lists the commands.
- `/codex config` opens the options. `/codex test` previews the favorite loot glow.
- Left-click the minimap button to open the journal, Shift-right-click for the options.

## Development

The `tools/` folder holds the offline tests (Lua 5.1 with stubbed WoW API) and the scripts that
generate the data files.

```sh
sh tools/tests/run_all.sh /path/to/Interface/AddOns/
```

See `tools/vendor-generator/README.md` and `tools/tactics/README.md` for how the data is built.

## Credits and license

- Loot tables, vendor menus and set lists are derived from AtlasLoot Enhanced (GPL v2).
- Zone name translations from LibBabble-Zone-3.0 (MIT).
- Prices, skill ranks and spell IDs checked against AzerothCore (GPL v2).
- Tactics texts are written for this addon.

Codex of Azeroth is released under the GNU General Public License, version 2. See `LICENSE`.
World of Warcraft and its art are trademarks and property of Blizzard Entertainment.
