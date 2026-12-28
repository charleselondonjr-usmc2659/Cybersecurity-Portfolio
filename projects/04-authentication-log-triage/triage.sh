#!/usr/bin/env bash
set -euo pipefail
export LC_ALL=C
if [[ $# -ne 1 || ! -f "$1" || ! -r "$1" ]]; then
  printf 'Usage: bash triage.sh <readable-log-file>\n' >&2
  exit 2
fi
awk '
  /sshd\[[0-9]+\]: Failed password for / {
    if (match($0, / from [^[:space:]]+ port [0-9]+ ssh2$/)) {
      source = substr($0, RSTART + 6, RLENGTH - 6)
      sub(/ port [0-9]+ ssh2$/, "", source)
      print source
    }
  }
' < "$1" | sort | uniq -c | sort -k1,1nr -k2,2 | awk '{print $1, $2}'
