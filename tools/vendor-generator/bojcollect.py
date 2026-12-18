import csv, re, json
src=open('/root/dl/npc_vendor.sql',encoding='utf-8').read()
def num(v):
    v=v.strip(); return int(v,16) if v.startswith('0x') else int(v or 0)
iec={}
for r in list(csv.reader(open('/root/dl/iec.csv')))[1:]:
    if r and r[0].strip():
        v=[num(x) for x in r[:15]]; iec[v[0]]=v
boj={e:v for e,v in iec.items() if 29434 in v[4:9]}
names={}
for m in re.finditer(r"\((\d+),\d+,\d+,\d+,'((?:[^'\\]|\\.|'')*)'",open('/root/dl/creature_template.sql',encoding='utf-8').read()):
    names[int(m.group(1))]=m.group(2)
inames={}
for m in re.finditer(r"\((\d+),\d+,-?\d+,-?\d+,'((?:[^'\\]|\\.|'')*)'",open('/root/dl/item_template.sql',encoding='utf-8').read()):
    inames[int(m.group(1))]=m.group(2)
out={}
for m in re.finditer(r"\((\d+),(-?\d+),(-?\d+),(\d+),(\d+),(\d+),", src):
    e,slot,item,mc,inc,ext=map(int,m.groups())
    if ext in boj:
        v=boj[ext]; cost=[(v[4+i],v[9+i]) for i in range(5) if v[4+i]]
        out.setdefault(e,[]).append((item,inames.get(item,'?'),cost,v[1],v[2]))
for e,l in out.items(): print(e,names.get(e,'?'),len(l))
json.dump({str(e):l for e,l in out.items()},open('/root/gen/boj.json','w'))
