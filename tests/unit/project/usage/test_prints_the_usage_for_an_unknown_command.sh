#!/bin/bash
#
# An unknown command gets the usage and exit code 1, and runs no container.

# shellcheck source=tests/helpers/stand_ins.sh
source "$(dirname "$0")/../../../helpers/stand_ins.sh"
stand_ins

output=$(project install 2>&1)
status=$?

[ "$status" -eq 1 ] || fail "exit code $status, not 1"
[ "$output" = "Usage: ./project.sh {start|clean}" ] || fail "it said: $output"
[ ! -e "$WORK/calls" ] || fail "docker ran: $(cat "$WORK/calls")"
echo PASS
