#!/bin/bash
#
# A second start, with GOG Games there, launches the game without running the
# installer again.

# shellcheck source=tests/helpers/stand_ins.sh
source "$(dirname "$0")/../../helpers/stand_ins.sh"
stand_ins

cp "$FIXTURES/gog_fake_game_1.0.sh" "$WORK/run/"
project start > /dev/null 2>&1 || fail "the first start failed"
project start > /dev/null 2>&1 || fail "the second start failed"

[ "$(cat "$WORK/run/installed")" = installed ] || fail "the installer ran again"
[ "$(wc -l < "$WORK/run/launched")" -eq 2 ] || fail "the game did not launch twice"
echo PASS
