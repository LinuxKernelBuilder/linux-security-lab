#!/usr/bin/env bash
set -euo pipefail
export LC_ALL=C
status=0
for file in "${@:?supply one or more ELF files}"; do
  headers=$(readelf -W -l -- "$file")
  if ! awk -v path="$file" '
    $1 == "GNU_STACK" {stack=1; if ($(NF-1) ~ /E/) {print path, "executable stack"; bad=1}}
    $1 == "LOAD" && $(NF-1) ~ /W/ && $(NF-1) ~ /E/ {print path, "writable executable load segment"; bad=1}
    END {if (!stack) {print path, "missing GNU_STACK policy"; bad=1}; exit bad}
  ' <<< "$headers"; then status=1; else echo "$file: checked"; fi
done
exit "$status"
