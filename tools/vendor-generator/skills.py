"""Spell -> (required skill rank, how it is learned) from AzerothCore trainers and recipe items."""
import json, re
items = json.load(open('/root/gen/items.json'))
skills = {}
for f, cols in (('trainer_spell', 2), ('npc_trainer', 2)):
    src = open('/root/dl/%s.sql' % f, encoding='utf-8').read()
    for m in re.finditer(r"\((\d+),(\d+),(\d+),(\d+),(\d+),", src):
        _, spell, _, line, rank = map(int, m.groups())
        if line:
            cur = skills.get(spell)
            if not cur or cur['rank'] > rank:
                skills[spell] = {'rank': rank, 'trainer': True}
recipes = {}
for it in items.values():
    if it['class'] == 9 and it['spellid_2'] > 0:
        recipes.setdefault(it['spellid_2'], []).append(it)
for spell, its in recipes.items():
    it = min(its, key=lambda x: x['entry'])
    cur = skills.setdefault(spell, {'rank': it['RequiredSkillRank'], 'trainer': False})
    cur['recipe'] = it['entry']; cur['recipeName'] = it['name']
    if not cur.get('trainer'):
        cur['rank'] = it['RequiredSkillRank']
json.dump(skills, open('/root/gen/skills.json', 'w'))
print(len(skills), sum(1 for v in skills.values() if 'recipe' in v))
