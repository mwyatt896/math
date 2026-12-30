"""Audit archived reports or reproduce them in a fresh local Lean output directory."""
from pathlib import Path
import argparse, hashlib, csv, os, re, subprocess, tempfile, collections, json
from concurrent.futures import ThreadPoolExecutor

root=Path(__file__).resolve().parent
os.chdir(root)
parser=argparse.ArgumentParser(description=__doc__)
parser.add_argument('--upstream',type=Path,help='path to OpenAI-YM-20261104 checkout, containing lean/')
parser.add_argument('--build',action='store_true',help='also ask Lake to build the upstream solution')
parser.add_argument('--check-only',action='store_true',help='inspect saved reports and sources only')
parser.add_argument('--index',action='store_true',help='regenerate the declaration index')
args=parser.parse_args()
tool='+leanprover/lean4:v4.32.0'
pin='c1bb5a5566b2bad9d593980d470439f815895317'
allowed={'propext','Classical.choice','Quot.sound'}
def require(test,note):
    if not test: raise RuntimeError(note)
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def deps(s):return [n+'.lean' for n in re.findall(r'^import ((?:YM|Wilson|Haar|Wyatt)\w+)',s,re.M)]
sources={}
for line in Path('sources.sha256').read_text().splitlines():
    h,name=line.split('  ',1)
    require(re.fullmatch(r'\w+\.lean',name) and name not in sources,name)
    require(sha(Path(name))==h,'Changed source '+name)
    src=Path(name).read_text()
    require(not re.search(r'\b(sorry|admit|native_decide|axiom|unsafe|implemented_by)\b',src),'Review '+name)
    require('Comparators.Existence.Challenge' not in src,'Challenge on proof path')
    for dep in deps(src):require(dep in sources,name+' import order '+dep)
    sources[name]=src
require(set(sources)==set(p.name for p in root.glob('*.lean')),'Different Lean source set')
require(list(sources)[-1]=='WyattLive.lean' and 'import Comparators.Existence.Solution' in sources['WyattLive.lean'],'Missing live import')
def audit(log,files):
    require(not re.search('warning:|error:|sorryAx|_native',log),'Nonclean Lean output')
    kinds={};expected=collections.Counter()
    for f in files:
        defs=re.findall(r'^(?:private )?(?:noncomputable )?(theorem|lemma|def|instance) (\S+)',sources[f],re.M)
        kinds[f]={n.split('.')[-1]:k for k,n in defs}
        for kind,n in defs:
            if kind in ('theorem','lemma'):expected[(f,n.split('.')[-1])]+=1
    modules=[];rows=[];names=set();actual=collections.Counter()
    for line in log.splitlines():
        if not line:continue
        if line in files:
            modules.append(line)
            continue
        m=re.fullmatch(r"'(.+)' (?:depends on axioms: \[(.+)\]|does not depend on any axioms)",line)
        require(m and modules,line)
        decl,ax=m.groups()
        require(set(ax.split(', ') if ax else [])<=allowed,line)
        require(decl not in names,'Duplicate report '+decl)
        names.add(decl)
        owner='YMTensor.lean' if modules[-1]=='YMAudit.lean' else modules[-1]
        key=decl.split('.')[-1]
        if decl=='YangMills.jointExistence':
            require(owner=='WyattLive.lean',decl)
            kind='upstream theorem';owner='Comparators/Existence/Solution.lean'
        else:kind=kinds[owner][key]
        if kind in ('theorem','lemma'):actual[(owner,key)]+=1
        rows.append([owner,decl,kind,ax or 'None',modules[-1]])
    require(modules==list(files),'Different module order or count')
    require(actual==expected,repr(expected-actual)+' / '+repr(actual-expected))
    if 'WyattLive.lean' in files:
        require({'YangMills.jointExistence','WyattYM.constructed','WyattYM.realized'} <= names,'Live audit missing')
    print(len(files),'modules,',len(rows),'reports,',sum(actual.values()),'local theorems or lemmas')
    return rows
checked=Path('checked-modules.txt').read_text().splitlines()
require(checked==list(sources) or checked==list(sources)[:-1],'Unexpected scope')
rows=audit(Path('Lean1242.log').read_text(),checked)
print('Stored check of WyattLive.lean:', 'passed' if 'WyattLive.lean' in checked else 'pending')
if args.index:
    with Path('WilsonIndex1242.csv').open('w',newline='') as f:
        w=csv.writer(f)
        w.writerow(['Source','Declaration','Kind','Axioms','AuditModule'])
        w.writerows(rows)
if args.check_only:
    print('Source and stored-log audit only')
    raise SystemExit()
require(args.upstream,'Pass --upstream /path/to/OpenAI-YM-20261104 or --check-only')
up=args.upstream.resolve(); project=up/'lean'
def head(p):return subprocess.check_output(['git','-C',str(p),'rev-parse','HEAD'],text=True).strip()
require(head(up)==pin,'Different upstream revision')
require(sha(up/'SOURCES.sha256')==Path('upstream-check.txt').read_text().splitlines()[1].split()[-1],'Manifest changed')
for line in (up/'SOURCES.sha256').read_text().splitlines():
    h,name=line.split('  ',1)
    require(h==sha(up/name),'Upstream source mismatch '+name)
if args.build:
    subprocess.run(['lake','build','+Comparators.Existence.Solution:olean'],cwd=project,check=True)
lib=[project/'.lake/build/lib/lean']
require((lib[0]/'Comparators/Existence/Solution.olean').is_file(),'Build the upstream proof or use --build')
for dep in json.loads((project/'lake-manifest.json').read_text())['packages']:
    base=project/'.lake/packages'/dep['name']
    require(head(base)==dep['rev'],'Dependency revision '+dep['name'])
    lib.append(base/'.lake/build/lib/lean')
with tempfile.TemporaryDirectory() as tmp:
    env=dict(os.environ,LEAN_PATH=os.pathsep.join([tmp]+list(map(str,lib))))
    jobs={}
    def compile_file(f,pred):
        for dep in pred:dep.result()
        print(f,flush=True)
        r=subprocess.run(['lean',tool,'-j2','-o',str(Path(tmp)/(Path(f).stem+'.olean')),f],
                         env=env,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True)
        require(r.returncode==0,f+' '+r.stdout)
        return f+'\n'+r.stdout
    with ThreadPoolExecutor(max_workers=int(os.environ.get('YM_JOBS','2'))) as ex:
        for f,src in sources.items():
            jobs[f]=ex.submit(compile_file,f,[jobs[i] for i in deps(src)])
        replay=''.join(j.result() for j in jobs.values())
    fresh=audit(replay,list(sources))
    require(fresh[:len(rows)]==rows,'Fresh replay differs')
    print('Full replay passed, including the upstream solution application')

