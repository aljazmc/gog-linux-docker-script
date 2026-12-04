#!/bin/bash
#
# start writes a compose file whose service runs aljazmc/x11-debian as the
# user, on the display of the desktop, with the folder as its home.

# shellcheck source=tests/helpers/stand_ins.sh
source "$(dirname "$0")/../../../helpers/stand_ins.sh"
stand_ins

cp "$FIXTURES/gog_fake_game_1.0.sh" "$WORK/run/"
DISPLAY=:7 project start > /dev/null 2>&1 || fail "start failed"
compose=$WORK/run/docker-compose.yml

grep -qx "        image: aljazmc/x11-debian" "$compose" || fail "not the x11-debian image"
grep -qx "        user: $(id -u):$(id -g)" "$compose" || fail "not run as the user"
grep -qx "            DISPLAY: :7" "$compose" || fail "not on the display of the desktop"
grep -qx "            - .:/home/x11" "$compose" || fail "the folder is not its home"
echo PASS
