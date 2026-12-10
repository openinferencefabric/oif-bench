#!/bin/bash
# Every check that needs no GPU, no root and no cluster: shellcheck, Python syntax, unit tests.
#   tests/run.sh         all checks
#   tests/run.sh unit    unit tests only
set -uo pipefail
cd "$(dirname "$0")/.." || exit 2
fail=0

if [ "${1:-}" != unit ]; then
  if command -v shellcheck >/dev/null; then
    echo "== shellcheck"
    shellcheck -x -S warning oif-bench bench/*.sh bench/amd-fae/*.sh tests/*.sh tests/unit/*.sh \
      && echo "   ok" || fail=1
  else
    echo "== shellcheck not installed: skipped"
  fi
  echo "== python syntax"
  PY=$(command -v python3 || command -v python) || { echo "   no python"; exit 2; }
  "$PY" -m compileall -q bench >/dev/null && echo "   ok" || fail=1
fi

echo "== unit tests"
for t in tests/unit/test_*.sh; do
  echo "-- $t"
  bash "$t" || fail=1
done
[ $fail -eq 0 ] && echo "== all checks passed" || echo "== FAILURES"
exit $fail
