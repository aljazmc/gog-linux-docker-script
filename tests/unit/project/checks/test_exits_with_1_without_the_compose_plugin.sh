#!/bin/bash
#
# Without the compose plugin of Docker, project.sh says so and exits with 1,
# so a script or CI that calls it sees the failure.

# shellcheck source=tests/helpers/stand_ins.sh
source "$(dirname "$0")/../../../helpers/stand_ins.sh"
stand_ins

output=$(NO_COMPOSE=1 project start 2>&1)
status=$?

[ "$status" -eq 1 ] || fail "exit code $status, not 1"
[ "$output" = "Compose plugin is not installed. Exiting..." ] || fail "it said: $output"
[ ! -e "$WORK/run/docker-compose.yml" ] || fail "it wrote docker-compose.yml"
echo PASS
