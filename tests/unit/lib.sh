# shellcheck shell=bash
# Test helpers: a throw-away sandbox, the pinned versions, small assertions.
#
# Trimmed for the standalone oif-bench repository. The copy in the Open Inference Fabric
# repository also sources installer/lib/*.sh and calls state_init; no bench test uses a
# function from there, so the split drops both rather than vendoring an installer.
set -uo pipefail
ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)
SANDBOX=$(mktemp -d); trap 'rm -rf "$SANDBOX"' EXIT
export OIF_STATE=$SANDBOX/state
mkdir -p "$OIF_STATE"
# shellcheck source=../../versions.env
. "$ROOT/versions.env"

INTERACTIVE=0; TLOG=/dev/null; LOG=$SANDBOX/test.log

FAILS=0
pass() { :; }
fail() { echo "      FAIL: $*"; FAILS=$((FAILS + 1)); }
eq() { [ "$1" = "$2" ] && pass || fail "${3:-} expected '$2', got '$1'"; }
ok_() { "$@" >/dev/null 2>&1 && pass || fail "expected success: $*"; }
no_() { "$@" >/dev/null 2>&1 && fail "expected failure: $*" || pass; }
finish() { [ "$FAILS" = 0 ]; exit $?; }
