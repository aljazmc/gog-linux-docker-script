#!/bin/bash
#
# clean removes what start made, but every file of the repository stays,
# CONTRIBUTING.md too, and so do the installers.

# shellcheck source=tests/helpers/stand_ins.sh
source "$(dirname "$0")/../../../helpers/stand_ins.sh"
stand_ins

cd "$WORK/run" || exit 1
touch .gitignore CONTRIBUTING.md LICENSE README.md printscreen.png gog_fake_game_1.0.sh docker-compose.yml
mkdir -p .github/workflows tests "GOG Games/Fake Game"
project clean > /dev/null 2>&1 || fail "clean failed"

for file in .gitignore CONTRIBUTING.md LICENSE README.md printscreen.png project.sh gog_fake_game_1.0.sh .github tests; do
    [ -e "$file" ] || fail "clean removed $file"
done
echo PASS
