#!/bin/bash
#
# On another system than GNU/Linux, project.sh says it runs only there and
# exits with 1, before it asks Docker anything.

# shellcheck source=tests/helpers/stand_ins.sh
source "$(dirname "$0")/../../../helpers/stand_ins.sh"
stand_ins

output=$(cd "$WORK/run" && OSTYPE=darwin24 bash "$REPO/project.sh" start 2>&1)
status=$?

[ "$status" -eq 1 ] || fail "exit code $status, not 1"
[ "$output" = "Script runs only on GNU/Linux OS. Exiting..." ] || fail "it said: $output"
echo PASS
