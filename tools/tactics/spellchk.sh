# every spell id must appear in AzerothCore scripts or smart_scripts
cd /tmp/acore
while read id key; do
  grep -rqw "$id" src/server/scripts data/sql/base/db_world/smart_scripts.sql data/sql/base/db_world/creature_template_spell.sql || echo "SPELL NOT IN ACORE $id $key"
done < /tmp/tools/spells.txt
