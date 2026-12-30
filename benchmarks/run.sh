#!/bin/sh
# Synthetic benchmark only; no client data. Run with a built native binary.
set -eu
bin=${1:-./legallint}
count=${2:-1000}
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT HUP INT TERM
awk -v n="$count" 'BEGIN{for(i=1;i<=n;i++) print i ". Payment is due under the agreement."}' > "$tmp/large.txt"
wc -c "$tmp/large.txt"
python3 - "$bin" "$tmp" <<'PYBENCH'
import json, pathlib, subprocess, sys, time
path = pathlib.Path(sys.argv[2])
start = time.perf_counter()
result = subprocess.run([sys.argv[1], str(path/'large.txt'), '--json'], check=True, capture_output=True)
elapsed = time.perf_counter()-start
report = json.loads(result.stdout)
print(f"{report['documents'][0]['paragraphs']} paragraphs; {report['finding_count']} findings; {elapsed:.4f} s wall time")
PYBENCH
