#!/bin/sh
# Tests for skills/start/scripts/timer.sh. Run: sh tests/test_timer.sh  (no network, a temp home)
set -u
HERE=$(cd "$(dirname "$0")/.." && pwd)
T="$HERE/skills/start/scripts/timer.sh"
ONE_GOAL_HOME=$(mktemp -d); export ONE_GOAL_HOME
FAILS=0

ok() {  # ok <name> <command...>
  name=$1; shift
  if "$@" >/dev/null 2>&1; then echo "  ok   $name"; else echo "  FAIL $name"; FAILS=$((FAILS + 1)); fi
}
has() { printf '%s' "$1" | grep -q -- "$2"; }

out=$(sh "$T" start 45 first goal: draft)
id=$(printf '%s\n' "$out" | sed -n 's/^session id: //p')
ok "start prints an id" test -n "$id"
ok "':' in the label is made safe" has "$(sh "$T" list)" "first goal - draft"

sh "$T" stage "$id" 3 >/dev/null
ok "label needs words" sh -c "! sh '$T' label '$id'"
sh "$T" label "$id" the real goal: result for the user >/dev/null
ok "label changes the task" has "$(sh "$T" list)" "the real goal - result for the user"

sh "$T" drift "$id" "side idea; second" >/dev/null
end=$(sh "$T" end "$id")
ok "end: task is the new label" has "$end" "task: the real goal - result for the user"
ok "end: the old label is kept" has "$end" "task_was: first goal - draft"
ok "end: no 'failed' line when not failed" sh -c "! printf '%s' '$end' | grep -q '^failed:'"
ok "end: drift note keeps ';' out" has "$end" "drifts_list: side idea, second"
ok "ended session refuses label" sh -c "! sh '$T' label '$id' x"

id2=$(sh "$T" start 30 to fail | sed -n 's/^session id: //p')
sh "$T" accept "$id2" >/dev/null
ok "prep needs a number" sh -c "! sh '$T' prep '$id2' ten"
sh "$T" prep "$id2" 25 >/dev/null
ok "fail needs a reason" sh -c "! sh '$T' fail '$id2'"
f=$(sh "$T" fail "$id2" left the desk: nobody here)
ok "fail closes as not accepted, even after accept" has "$f" "accepted: no"
ok "prep goes to the log" has "$f" "prep_minutes: 25"
ok "fail prints the reason" has "$f" "failed: left the desk - nobody here"
ok "fail counts no stage as passed beyond the current" has "$f" "stages_passed: 7"
ok "failed session is closed" sh -c "! sh '$T' stage '$id2' 2"
keys=$(printf '%s\n' "$f" | cut -d: -f1 | tr '\n' ' ')
ok "header keeps the old fields in order, new ones only after" test "$keys" = "date task start end minutes limit machine_minutes fit stages_passed accepted drifts drifts_list prep_minutes failed "

id3=$(sh "$T" start 20 version check | sed -n 's/^session id: //p')
V=$(sed -n 's/^ *version: *"\([0-9.]*\)".*/\1/p' "$HERE/skills/start/SKILL.md" | head -n 1)
ok "footer ends with the skill version" has "$(sh "$T" now "$id3")" "id $id3 · start $V"
ok "start records the working folder" grep -q "^cwd=$PWD" "$ONE_GOAL_HOME/state/$id3.state"

echo "RESULT: $FAILS failed"
[ "$FAILS" -eq 0 ]
