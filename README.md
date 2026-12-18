<p align="center">
  <img src="docs/logo.png" alt="Codex of Azeroth icon" width="220" height="220">
</p>

<h1 align="center">Codex of Azeroth</h1>

A dungeon and loot journal for World of Warcraft 3.3.5a (Wrath of the Lich King, private servers
such as Warmane). Browse every Classic, Burning Crusade and Wrath instance boss by boss, with loot,
drop chances and short tactics, plus emblem, PvP, reputation, crafting and set rewards.

## Features

- Instance journal: all dungeons and raids by expansion, bosses with portraits, loot per difficulty
  (10/25, normal/heroic) and drop chances.
- Tactics tab per boss: overview, tank/healer/damage notes and abilities with spell tooltips.
- Vendors and collections: emblem and badge vendors, PvP by arena season, reputation rewards by
  standing, crafting by profession and tier/PvP sets by class.
- Item level on every weapon and armor row (loot, vendors, sets, search, favorites).
- Search and advanced search (slot, armor or weapon type, quality, level, usable only; sort by
  name, required level, quality or item level).
- Favorites per character, with a gold glow, sound and chat line when a favorite drops or is up
  for a roll (Blizzard and ElvUI loot frames).
- Set preview on your own character when you hover a set or an item.
- Boss pins and a Codex button on the world map's instance maps.
- Saved instance lockouts for all your characters.
- Options in Esc > Interface > AddOns, minimap button and key binding. Uses ElvUI's look when ElvUI
  is loaded.

## Screenshots

*All screenshots show the ElvUI look. Without ElvUI the addon uses Blizzard's default style.*

### Boss tactics
Each boss has an overview and notes for tanks, healers and damage dealers.

![Tactics overview for The Lich King](docs/screenshots/tactics-overview.png)

### Abilities with spell tooltips
Every ability is tagged by role and danger. Hover it for the game's own spell tooltip, or
shift-click it to link the spell in chat.

![Lich King abilities with a spell tooltip](docs/screenshots/tactics-abilities.png)

### Set preview on your character
Hover a set name to see your own character wearing the whole set. Click it to keep the preview open.

![Tier 7 Death Knight set previewed on the character](docs/screenshots/set-preview.png)

### Advanced search
Filter by category, source, slot, type, quality, name and required level. Sort by name, required
level, quality or item level (highest first).

![Advanced search](docs/screenshots/advanced-search.png)

### Favorites
Star items to collect them per character, grouped by where they drop.

![Favorites](docs/screenshots/favorites.png)

### Lockouts
Saved raids and dungeons, with the time left until each one resets.

![Lockouts](docs/screenshots/lockouts.png)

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
