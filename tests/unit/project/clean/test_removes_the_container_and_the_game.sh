#!/bin/bash
#
# clean takes the container, its volumes and image down, and removes the
# compose file and the installed game.

# shellcheck source=tests/helpers/stand_ins.sh
source "$(dirname "$0")/../../../helpers/stand_ins.sh"
stand_ins

cd "$WORK/run" || exit 1
touch docker-compose.yml
mkdir -p "GOG Games/Fake Game"
project clean > /dev/null 2>&1 || fail "clean failed"

grep -qx "docker compose down -v --rmi all --remove-orphans" "$WORK/calls" || fail "no compose down: $(cat "$WORK/calls")"
[ ! -e docker-compose.yml ] || fail "docker-compose.yml is still there"
[ ! -e "GOG Games" ] || fail "GOG Games is still there"
echo PASS
