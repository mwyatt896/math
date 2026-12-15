#!/bin/sh
set -eu
cd "$(dirname "$0")"
log=$(mktemp)
trap 'rm -f "$log"' EXIT
for f in local_star forest one_layer independent decode triangles
do
    python3 -B "code/$f.py" >> "$log"
done
diff -u code/expected.txt "$log"
echo "All enumerations and decoder tests match the recorded results."
