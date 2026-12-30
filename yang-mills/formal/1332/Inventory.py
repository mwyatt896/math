from pathlib import Path
import csv,re,sys
files=sorted(Path('.').glob('*1332.lean'))
rows=[]
for f in files:
 s=f.read_text()
 assert not re.search(r'\b(sorry|admit|axiom)\b',s)
 for line in s.splitlines():
  if line.startswith('namespace '): ns=line.split()[1]
  if line.startswith('theorem '):rows.append((f.name,ns+'.'+line.split()[1]))
assert len(rows)==len(set(n for f,n in rows))==26
if '--generate' in sys.argv:
 Path('Audit.lean').write_text(''.join('import '+f.stem+'\n' for f in files)+''.join('#print axioms '+n+'\n' for f,n in rows))
 sys.exit()
report=dict(re.findall(r"'([^']+)' depends on axioms: \[([^\]]+)\]",Path('Audit.log').read_text()))
for n in re.findall(r"'([^']+)' does not depend on any axioms",Path('Audit.log').read_text()):report[n]=''
assert len(report)==len(rows)
with open('AxiomReports.csv','w') as t:
 w=csv.writer(t);w.writerow(['Source','Declaration','Axioms'])
 for f,n in rows:
  assert not report[n] or set(report[n].split(', ')) <= {'propext','Classical.choice','Quot.sound'}
  w.writerow([f,n,report[n]])
print(len(rows),'theorems checked')
