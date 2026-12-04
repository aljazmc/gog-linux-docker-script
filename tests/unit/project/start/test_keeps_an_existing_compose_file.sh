#!/bin/bash
#
# start leaves a docker-compose.yml that is already there as it is, so a
# changed one survives the next start.

# shellcheck source=tests/helpers/stand_ins.sh
source "$(dirname "$0")/../../../helpers/stand_ins.sh"
stand_ins

cp "$FIXTURES/gog_fake_game_1.0.sh" "$WORK/run/"
echo "# changed by hand" > "$WORK/run/docker-compose.yml"
project start > /dev/null 2>&1 || fail "start failed"

[ "$(cat "$WORK/run/docker-compose.yml")" = "# changed by hand" ] || fail "docker-compose.yml was written again"
echo PASS
