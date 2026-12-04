#!/bin/bash
#
# start without a GOG installer (*.sh) next to project.sh says so and exits
# with 1, before it writes docker-compose.yml or runs a container.

# shellcheck source=tests/helpers/stand_ins.sh
source "$(dirname "$0")/../../../helpers/stand_ins.sh"
stand_ins

output=$(project start 2>&1)
status=$?

[ "$status" -eq 1 ] || fail "exit code $status, not 1"
[ "$output" = "No .sh file found. Exiting..." ] || fail "it said: $output"
[ ! -e "$WORK/run/docker-compose.yml" ] || fail "it wrote docker-compose.yml"
[ ! -e "$WORK/calls" ] || fail "docker ran: $(cat "$WORK/calls")"
echo PASS
