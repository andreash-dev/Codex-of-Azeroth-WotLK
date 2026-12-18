# usage: replace.py new.lua target1.lua [target2...]  -- replaces T.Key blocks by key
import re,sys
new=open(sys.argv[1]).read()
blocks=dict((m.group(1),m.group(0)) for m in re.finditer(r'^T\.(\w+) = \{.*?^\}\n',new,re.S|re.M))
done=set()
for p in sys.argv[2:]:
    s=open(p).read()
    def sub(m):
        k=m.group(1)
        if k in blocks: done.add(k); return blocks[k]
        return m.group(0)
    s=re.sub(r'^T\.(\w+) = \{.*?^\}\n',sub,s,flags=re.S|re.M)
    open(p,'w').write(s)
print("replaced",len(done),"missing",set(blocks)-done)
