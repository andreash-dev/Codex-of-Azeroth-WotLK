# Tactics tools

- `listenc.lua`: lists encounter keys per instance (output used as /tmp/enc.txt).
- `db.py "Boss Name" ...`: prints creature entry, script name, SmartAI casts and C++ SPELL_ enums from a sparse AzerothCore clone in /tmp/acore (src/server/scripts + data/sql/base/db_world/{smart_scripts,creature_template}.sql).
- `chk.lua file.lua ...`: checks keys exist in /tmp/enc.txt, tags are valid, texts aren't too thin; writes spell list for `spellchk.sh`.
- `spellchk.sh`: every spell ID must appear in the AzerothCore sources.
- `replace.py new.lua target.lua ...`: replaces T.Key blocks by key.
- `listenc_wrath_raids.lua`: same as listenc.lua but for Wrath raids. spellchk.sh also searches creature_template_spell.sql (vehicle spells: Malygos drakes, Ulduar vehicles); add it to the sparse clone.
