"""Repeat the Jacobian controls at another prime and another rational configuration."""
from pathlib import Path
for name,limit in [('StarCheck',15),('SpatialCheck',84),('SmallCheck',105),('ApproxCheck',240)]:
    print(name)
    ns={}
    source=Path(name+'.py').read_text().replace('P=1000003','P=1000033').replace('state=1729','state=9371')
    exec(compile(source,name,'exec'),ns)
    assert len(ns['basis'])==limit
