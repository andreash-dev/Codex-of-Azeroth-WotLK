"""Parse AzerothCore item_template.sql into a compact JSON of the columns the journal needs."""
import json, re, sys
src = open(sys.argv[1], encoding="utf-8").read()
cols = re.findall(r"^  `(\w+)`", src.split("CREATE TABLE `item_template`")[1].split("ENGINE")[0], re.M)
want = ["entry","class","subclass","name","Quality","Flags","FlagsExtra","InventoryType","AllowableClass","AllowableRace","RequiredLevel","ItemLevel","BuyPrice","RequiredSkill","RequiredSkillRank","spellid_1","spellid_2"]
idx = [cols.index(c) for c in want]
out = {}
for stmt in re.finditer(r"INSERT INTO `item_template` VALUES\s*(.*?);\s*\n", src, re.S):
    body = stmt.group(1)
    i, n = 0, len(body)
    while i < n:
        if body[i] != "(":
            i += 1; continue
        i += 1; fields = []; cur = []; inq = False
        while True:
            ch = body[i]
            if inq:
                if ch == "\\": cur.append(body[i+1]); i += 2; continue
                if ch == "'": inq = False
                else: cur.append(ch)
            elif ch == "'": inq = True
            elif ch == ",": fields.append("".join(cur)); cur = []
            elif ch == ")": fields.append("".join(cur)); i += 1; break
            else: cur.append(ch)
            i += 1
        row = [fields[k] for k in idx]
        rec = dict(zip(want, row))
        for k in want:
            if k != "name": rec[k] = int(float(rec[k]))
        out[rec["entry"]] = rec
json.dump(out, open(sys.argv[2], "w"))
print(len(out), "items")
