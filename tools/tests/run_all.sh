#!/bin/sh
# Runs the offline checks against an AddOns folder that holds CodexOfAzeroth, CodexOfAzeroth_Loot
# and CodexOfAzeroth_Vendors. Needs Lua 5.1 (lua5.1). Exit code 1 when a check fails.
# Usage: sh tools/tests/run_all.sh <AddOnsDir>/
set -u
root=${1:?usage: run_all.sh <AddOnsDir>/}
here=$(dirname "$0")
fails=0
run() {
  name=$1; shift
  if out=$(lua5.1 "$@" 2>&1) && ! printf '%s\n' "$out" | grep -q '^FAIL'; then
    echo "ok    $name"
  else
    echo "FAIL  $name"; printf '%s\n' "$out" | grep -E '^FAIL|lua5.1:|traceback' | head -5
    fails=$((fails + 1))
  fi
}
run "options (Blizzard look)" "$here/options_test.lua" "$root"
run "options (ElvUI look)" "$here/options_test.lua" "$root" elvui
run "favorite loot alert" "$here/favorite_loot_test.lua" "$root/CodexOfAzeroth/"
run "set preview" "$here/set_preview_test.lua" "$root"
run "lazy loading" "$here/lazy_test.lua" "$root"
run "virtual lists" "$here/virtual_list_test.lua" "$root"
run "scenario Horde" "$here/scenario.lua" "$root" all Horde
run "scenario Alliance" "$here/scenario.lua" "$root" all Alliance
run "loot logic" "$here/../vendor-generator/test.lua" "$root" Horde
run "reputation and sets" "$here/../vendor-generator/test_extra.lua" "$root" Horde
[ "$fails" -eq 0 ] && echo "all passed" || { echo "$fails failed"; exit 1; }
