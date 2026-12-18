import re, sys, json, pickle, os
D='/tmp/acore/data/sql/base/db_world/'
def tuples(path):
    for line in open(path, encoding='utf8', errors='ignore'):
        line=line.strip()
        if not line.startswith('('): continue
        line=line.rstrip(',;')
        # parse tuple
        vals=[];i=1;cur='';inq=False
        s=line
        while i < len(s)-1:
            c=s[i]
            if inq:
                if c=='\\': cur+=s[i+1]; i+=2; continue
                if c=="'": inq=False
                else: cur+=c
            else:
                if c=="'": inq=True
                elif c==',': vals.append(cur); cur=''
                else: cur+=c
            i+=1
        vals.append(cur)
        yield vals
def cols(path, table):
    t=open(path,encoding='utf8',errors='ignore').read(200000)
    m=re.search(r'CREATE TABLE `%s` \((.*?)\n\)'%table, t, re.S)
    return re.findall(r'^\s+`(\w+)`', m.group(1), re.M)
if not os.path.exists('/tmp/tools/db.pkl'):
    cc=cols(D+'creature_template.sql','creature_template')
    sc=cols(D+'smart_scripts.sql','smart_scripts')
    ct={}
    for v in tuples(D+'creature_template.sql'):
        r=dict(zip(cc,v)); ct[int(r['entry'])]={'name':r['name'],'ai':r.get('AIName',''),'script':r.get('ScriptName',''),'minlevel':r['minlevel'],'h':r['difficulty_entry_1']}
    ss={}
    for v in tuples(D+'smart_scripts.sql'):
        r=dict(zip(sc,v))
        if r['source_type']!='0': continue
        if r['action_type'] in ('11','85','86','134'):
            ss.setdefault(int(r['entryorguid']),[]).append((int(r['action_param1']), r['event_type'], r['comment']))
    pickle.dump((ct,ss),open('/tmp/tools/db.pkl','wb'))
ct,ss=pickle.load(open('/tmp/tools/db.pkl','rb'))
for q in sys.argv[1:]:
    hits=[(e,c) for e,c in ct.items() if c['name'].lower()==q.lower()]
    if not hits: print('??', q); continue
    for e,c in hits[:3]:
        sp=ss.get(e,[])
        print(f"== {q} [{e}] lvl{c['minlevel']} script={c['script']} ai={c['ai']} heroic={c['h']}")
        seen=set()
        for s,ev,com in sp:
            if s in seen: continue
            seen.add(s); print(f"   {s}  {com[:90]}")
        if c['script']:
            import subprocess
            f=subprocess.run(['grep','-rlw',c['script'],'/tmp/acore/src/server/scripts/'],capture_output=True,text=True).stdout.split()
            for fn in f[:1]:
                t=open(fn,errors='ignore').read()
                sp=re.findall(r'\b(SPELL_[A-Z0-9_]+)\s*=\s*(\d+)',t)
                hero='IsHeroic' in t
                print('   file', fn.split('scripts/')[1], 'heroicchecks' if hero else '')
                print('   '+', '.join(f"{n[6:]}={i}" for n,i in dict(sp).items())[:900])
