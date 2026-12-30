from pathlib import Path
import re,csv
files=sorted(Path('.').glob('*1272.lean'))
report=dict(re.findall(r"'([^']+)' depends on axioms: \[([^\]]+)\]",Path('Audit.log').read_text()))
rows=[]
for f in files:
 s=f.read_text()
 assert not re.search(r'\b(sorry|admit|axiom)\b',s)
 ns=re.search('^namespace (.*)',s,re.M)[1]
 for name in re.findall(r'^theorem (\w+)',s,re.M):
  key=ns+'.'+name
  assert set(report[key].split(', ')) <= {'propext','Classical.choice','Quot.sound'}
  rows.append((f.name,key,'theorem',report[key]))
assert len(rows)==len(report)==35
with open('AxiomReports.csv','w') as t:
 w=csv.writer(t);w.writerow(['Source','Declaration','Kind','Axioms']);w.writerows(rows)
print('audited',len(rows),'theorems from',len(files),'modules')
