#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
tmp=$(mktemp -d)
trap 'rm -rf -- "$tmp"' EXIT
bash triage.sh fixtures/synthetic-auth.txt > "$tmp/actual"
diff -u fixtures/expected-counts.txt "$tmp/actual"
: > "$tmp/empty"
bash triage.sh "$tmp/empty" > "$tmp/empty-output"
test ! -s "$tmp/empty-output"
if bash triage.sh "$tmp/missing" > /dev/null 2>&1; then
    printf 'FAIL: missing input should be rejected\n' >&2
    exit 1
fi
printf 'PASS: fixture counts; empty input; missing input.\n'
