#!/bin/bash
#
# The whole start with a stand-in GOG installer and no real game: the
# installer is made executable and run in the container, once, and then the
# start.sh it installed launches the game.

# shellcheck source=tests/helpers/stand_ins.sh
source "$(dirname "$0")/../../helpers/stand_ins.sh"
stand_ins

cp "$FIXTURES/gog_fake_game_1.0.sh" "$WORK/run/"
output=$(project start 2>&1) || fail "start failed: $output"

[ -x "$WORK/run/gog_fake_game_1.0.sh" ] || fail "the installer was not made executable"
[ "$(cat "$WORK/run/installed" 2>/dev/null)" = installed ] || fail "the installer did not run once"
[ "$(cat "$WORK/run/launched" 2>/dev/null)" = launched ] || fail "the game did not launch"
grep -q "compose run --rm gogplay sh -c cd /home/x11 && ./\"\$1\" sh ./gog_fake_game_1.0.sh" "$WORK/calls" \
    || fail "the installer did not run in the container: $(cat "$WORK/calls")"
echo PASS
