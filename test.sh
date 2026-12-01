#!/usr/bin/env bash
set -euo pipefail
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
printf 'int main(void){return 0;}\n' > "$tmp/probe.c"
cc -Wl,-z,noexecstack "$tmp/probe.c" -o "$tmp/hardened"
cc -Wl,-z,execstack "$tmp/probe.c" -o "$tmp/execstack"
./run.sh "$tmp/hardened" /bin/bash
if ./run.sh "$tmp/execstack"; then exit 1; fi
if ./run.sh "$tmp/probe.c"; then exit 1; fi

mkdir -p evidence
python3 advisories.py PyPI requests 2.19.0 > evidence/osv-known-input.json
python3 -c 'import json; assert json.load(open("evidence/osv-known-input.json"))["advisories"]'
