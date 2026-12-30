#!/bin/sh
set -eu
bin=${1:-./legallint}
root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT HUP INT TERM
"$bin" --version | grep '0.1.0'
"$bin" "$root/examples/clean.txt" --json > "$tmp/clean.json"
rc=0
"$bin" "$root/examples/agreement.txt" --report > "$tmp/findings.json" || rc=$?
test "$rc" = 1
rc=0
"$bin" "$root/examples/agreement.txt" --compare "$root/examples/previous.txt" --protect 4 --json > "$tmp/compare.json" || rc=$?
test "$rc" = 1
rc=0
"$bin" "$tmp/no-such.docx" --json > "$tmp/bad.json" || rc=$?
test "$rc" = 2
mkdir -p "$tmp/word"
printf '%s' '<w:document xmlns:w="http://schemas.openxmlformats.org/wordprocessingml/2006/main"><w:body><w:p><w:r><w:t>1. [TBC]</w:t></w:r></w:p></w:body></w:document>' > "$tmp/word/document.xml"
(cd "$tmp"; zip -q doc.docx word/document.xml)
rc=0
"$bin" "$tmp/doc.docx" --json > "$tmp/doc.json" || rc=$?
test "$rc" = 1
# Standard library only; Python is a development assertion harness, not an application dependency.
python3 - "$tmp" <<'PY'
import json, pathlib, sys
p=pathlib.Path(sys.argv[1])
def report(name):
    d=json.loads((p/name).read_text())
    assert d['schema_version']=='1' and d['engine']=='blood'
    assert d['finding_count']==sum(len(x['findings']) for x in d['documents'])
    return d
def codes(d): return {f['code'] for x in d['documents'] for f in x['findings']}
assert report('clean.json')['finding_count']==0
assert {'LL002','LL003','LL004','LL005','LL006','LL007','LL008','LL009','LL010','LL011'} <= codes(report('findings.json'))
assert {'LL012','LL013'} <= codes(report('compare.json'))
assert report('bad.json')['errors']
assert codes(report('doc.json'))=={'LL011'}
print('CLI smoke checks passed')
PY
