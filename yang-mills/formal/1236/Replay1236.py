"""Verify the archive or rebuild its complete Lean tree in a clean directory."""
from pathlib import Path
import hashlib, csv, subprocess, os, re, tempfile, sys
from concurrent.futures import ThreadPoolExecutor

root = Path(__file__).resolve().parent
os.chdir(root)
tool = '+leanprover/lean4:v4.33.0-rc1'
revision = '5eec30bc56ed5a23be2e27c544a949ba0bceddeb'
sources = {}
allowed = {'propext', 'Classical.choice', 'Quot.sound'}
def require(test, note):
    if not test:
        raise RuntimeError(note)

for line in Path('sources.sha256').read_text().splitlines():
    sha, f = line.split('  ')
    require(re.fullmatch(r'\w+\.lean', f) and f not in sources, f)
    raw = Path(f).read_bytes()
    require(hashlib.sha256(raw).hexdigest() == sha, 'Source mismatch ' + f)
    source = raw.decode()
    require(not re.search(r"\b(sorry|admit|native_decide|axiom|unsafe|implemented_by)\b", source),
            'Review required in ' + f)
    for i in re.findall(r'^import ((?:YM|Haar|Wilson)\w+)',source,re.M):
        require(i+'.lean' in sources, f+' import order '+i)
    sources[f] = source

def audit(log):
    require(not re.search(r'warning:|error:|sorryAx|_native',log),'Unexpected log entry')
    files, reports, rows = [], set(), []
    kinds = {}
    for filename, src in sources.items():
        kinds[filename] = {name.split(".")[-1]:kind for kind,name in re.findall(
            r'^(?:private )?(?:noncomputable )?(theorem|lemma|def|instance) (\S+)',src,re.M)}
    for raw in log.splitlines():
        if raw in sources:
            files.append(raw)
            continue
        if not raw:
            continue
        m = re.fullmatch(r"'(.+)' (?:depends on axioms: \[(.+)\]|does not depend on any axioms)",raw)
        require(m is not None, raw)
        declaration, axioms = m.groups()
        require(set(axioms.split(', ') if axioms else []) <= allowed, raw)
        require(declaration not in reports, 'Duplicate '+declaration)
        reports.add(declaration)
        owner = 'YMTensor.lean' if files[-1]=='YMAudit.lean' else files[-1]
        kind = kinds[owner][declaration.split('.')[-1]]
        rows.append([owner, declaration, kind, axioms or 'None', files[-1]])
    require(files==list(sources),'Replay order or module set differs')
    expected = {(f,k) for f in kinds for k,v in kinds[f].items() if v in ('theorem','lemma')}
    actual = {(f,d.split('.')[-1]) for f,d,k,_,_ in rows if k in ('theorem','lemma')}
    require(expected==actual, 'Declaration gap '+repr(expected ^ actual))
    print(f'{len(files)} modules, {len(rows)} axiom reports, {len(actual)} theorem or lemma statements')
    return rows

verified = audit(Path('Lean1236.log').read_text())
if '--index' in sys.argv:
    with open('WilsonIndex1236.csv','w',newline='') as f:
        w = csv.writer(f)
        w.writerow(['Source','Declaration','Kind','Axioms','AuditModule'])
        w.writerows(verified)
if '--check-only' in sys.argv:
    print('Source and stored-log audit only')
    sys.exit(0)

project = Path(os.environ['MATH_PROJECT']).resolve()
pkg = project/'.lake'/'packages'
commit = subprocess.check_output(['git','-C',str(pkg/'mathlib'),'rev-parse','HEAD'],text=True).strip()
require(commit == revision, 'Mathlib revision differs')
lib = sorted(pkg.glob('*/.lake/build/lib/lean'))
with tempfile.TemporaryDirectory() as tmp:
    env = dict(os.environ, LEAN_PATH=os.pathsep.join([tmp]+[str(x) for x in lib]))
    jobs = {}
    def compile_file(f, dependencies):
        for dep in dependencies:
            dep.result()
        print(f,flush=True)
        r = subprocess.run(['lean',tool,'-j2','-o',str(Path(tmp)/(Path(f).stem+'.olean')),f],
                           env=env,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True)
        require(r.returncode==0, f+' '+r.stdout)
        return f+'\n'+r.stdout
    with ThreadPoolExecutor(max_workers=int(os.environ.get('YM_JOBS','2'))) as executor:
        for f, src in sources.items():
            deps = [jobs[i+'.lean'] for i in re.findall(r'^import ((?:YM|Haar|Wilson)\w+)',src,re.M)]
            jobs[f] = executor.submit(compile_file,f,deps)
        replay = [job.result() for job in jobs.values()]
    require(audit(''.join(replay))==verified,'Fresh reports differ from stored reports')
print('Clean replay matches all archived reports')
