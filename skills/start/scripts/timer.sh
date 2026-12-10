#!/bin/sh
# one-goal timer — human minutes only: wall clock minus machine time.
# State is a plain key=value file per session. Needs sh and the usual Unix tools.
#
#   timer.sh start <minutes> [label...]   new session, prints its id and the footer
#   timer.sh now <id>                     the footer: stage ladder + time line
#   timer.sh stage <id> <1-8>             move to a stage
#   timer.sh pause <id>                   machine time begins (clock stops)
#   timer.sh resume <id>                  machine time ends (clock runs)
#   timer.sh drift <id> [note...]         record one drift
#   timer.sh label <id> <label...>        the goal changed: new label (the old one is kept)
#   timer.sh prep <id> <minutes>          work done before the clock, for the log
#   timer.sh accept <id>                  the user accepted the result
#   timer.sh fail <id> <reason...>        the session failed: close it as not accepted, with the reason
#   timer.sh end <id>                     close the session, print the numbers for the log
#   timer.sh list                         sessions on this machine
set -eu
LC_ALL=C; export LC_ALL

[ -n "${HOME:-}${ONE_GOAL_HOME:-}" ] || { echo "timer: set HOME or ONE_GOAL_HOME" >&2; exit 1; }
ROOT="${ONE_GOAL_HOME:-$HOME/.claude/start}"
STATE="$ROOT/state"
STAGES_FILE="$ROOT/stages.txt"   # optional: 8 lines, your own stage names
CONFIG="$ROOT/config"            # optional: tz=Europe/Berlin
TOTAL=8
SKILL_MD="$(cd "$(dirname "$0")/.." 2>/dev/null && pwd)/SKILL.md"
VERSION=$(sed -n 's/^ *version: *"\{0,1\}\([0-9][0-9.]*\)"\{0,1\}.*/\1/p' "$SKILL_MD" 2>/dev/null | head -n 1)

die() { printf 'timer: %s\n' "$*" >&2; exit 1; }

clean() {  # one header-safe line: no newlines, ': ' and ';' would break the log header
  printf '%s' "$*" | tr '\n;' ' ,' | sed 's/ *: */ - /g'
}

get() { [ -f "$1" ] && sed -n "s/^$2=//p" "$1" | head -n 1; }

num() {  # num <file> <key> — a stored number, 0 when missing or damaged
  v=$(get "$1" "$2" || true)
  case "$v" in ''|*[!0-9]*) echo 0 ;; *) echo "$v" ;; esac
}

put() {
  tmp="$1.tmp"
  grep -v "^$2=" "$1" > "$tmp" 2>/dev/null || true
  printf '%s=%s\n' "$2" "$3" >> "$tmp"
  mv "$tmp" "$1"
}

session_file() {
  case "${1:-}" in ''|*[!a-z0-9]*) die "bad or missing session id" ;; esac
  F="$STATE/$1.state"
  [ -f "$F" ] || die "no session '$1' (try: timer.sh list)"
  [ "$(num "$F" start)" -gt 0 ] || die "session '$1' has a damaged state file: $F"
}

open_session() {  # like session_file, but refuses a closed session
  session_file "${1:-}"
  [ "$(num "$F" ended)" -eq 0 ] || die "session '$1' has ended; its numbers are final"
}

stage_name() {
  name=""
  [ -f "$STAGES_FILE" ] && name=$(sed -n "${1}p" "$STAGES_FILE")
  if [ -z "$name" ]; then
    case "$1" in
      1) name="Goal" ;;        2) name="Artifacts" ;;
      3) name="Evidence" ;;    4) name="Strategy" ;;
      5) name="Blockers" ;;    6) name="Build" ;;
      7) name="Verification" ;; 8) name="Acceptance" ;;
    esac
  fi
  printf '%s' "$name"
}

# Human seconds so far: stops counting while paused, frozen once ended.
active_seconds() {
  ended=$(num "$F" ended); pause_at=$(num "$F" pause_at)
  if [ "$ended" -gt 0 ]; then ref=$ended
  elif [ "$pause_at" -gt 0 ]; then ref=$pause_at
  else ref=$(date +%s); fi
  echo $(( ref - $(num "$F" start) - $(num "$F" paused) ))
}

clock() {  # clock <epoch> <format> — local time, or the zone from config
  tz=$(get "$CONFIG" tz || true)
  if [ -n "${tz:-}" ]; then
    TZ="$tz" date -r "$1" "$2" 2>/dev/null || TZ="$tz" date -d "@$1" "$2"
  else
    date -r "$1" "$2" 2>/dev/null || date -d "@$1" "$2"
  fi
}

footer() {
  id=$1
  stage=$(num "$F" stage); limit=$(num "$F" limit)
  accepted=$(get "$F" accepted || true)
  used=$(( $(active_seconds) / 60 ))
  left=$(( limit - used )); [ "$left" -lt 0 ] && left=0
  i=1
  while [ "$i" -le "$TOTAL" ]; do
    if [ "$i" -lt "$stage" ] || [ "$accepted" = yes ]; then mark="✅"
    elif [ "$i" -eq "$stage" ]; then mark="👉"
    else mark="  "; fi
    printf '%s %s %s\n' "$mark" "$i" "$(stage_name "$i")"
    i=$(( i + 1 ))
  done
  line="⏱ $used / $limit min · $left left · stage $stage/$TOTAL · id $id${VERSION:+ · start $VERSION}"
  if [ "$(num "$F" ended)" -gt 0 ]; then
    printf '%s\n' "$line · ended"
    return 0
  fi
  [ "$(num "$F" pause_at)" -gt 0 ] && line="$line · ⏸ machine time"
  printf '%s\n' "$line"
  if [ "$used" -ge "$limit" ]; then
    echo "⛔ TIME IS UP — stop and wrap up."
  elif [ $(( used * 10 )) -ge $(( limit * 9 )) ]; then
    echo "⚠ last stretch — finish the current thing only."
  elif [ $(( used * 3 )) -ge $(( limit * 2 )) ]; then
    echo "⚠ two-thirds used — say once whether we fit; cut scope, never add time."
  fi
}

cmd="${1:-}"; [ $# -gt 0 ] && shift
case "$cmd" in
  start)
    case "${1:-}" in ''|*[!0-9]*) die "usage: timer.sh start <minutes> [label...]" ;; esac
    limit=$(printf '%s' "$1" | sed 's/^0*//'); shift
    case "$limit" in ''|?????*) die "minutes must be between 1 and 9999" ;; esac
    mkdir -p "$STATE"
    n=$(( ( $(date +%s) + $$ ) % 10000 ))
    while [ -f "$STATE/s$n.state" ]; do n=$(( (n + 1) % 10000 )); done
    id="s$n"; F="$STATE/$id.state"
    label=$(printf '%s' "$*" | tr '\n' ' ' | sed 's/ *: */ - /g')   # ': ' would break the log header
    {
      echo "start=$(date +%s)"; echo "limit=$limit"; echo "paused=0"
      echo "pause_at=0"; echo "stage=1"; echo "drifts=0"; echo "ended=0"
      echo "accepted=no"; echo "label=$label"; echo "cwd=$(clean "$PWD")"
    } > "$F"
    echo "session id: $id"
    footer "$id"
    ;;
  now)
    session_file "${1:-}"; footer "$1"
    ;;
  stage)
    open_session "${1:-}"
    case "${2:-}" in [1-8]) ;; *) die "stage must be 1-$TOTAL" ;; esac
    put "$F" stage "$2"; footer "$1"
    ;;
  pause)
    open_session "${1:-}"
    [ "$(num "$F" pause_at)" -eq 0 ] || die "already paused"
    put "$F" pause_at "$(date +%s)"; footer "$1"
    ;;
  resume)
    open_session "${1:-}"
    pause_at=$(num "$F" pause_at)
    [ "$pause_at" -gt 0 ] || die "not paused"
    put "$F" paused $(( $(num "$F" paused) + $(date +%s) - pause_at ))
    put "$F" pause_at 0; footer "$1"
    ;;
  drift)
    open_session "${1:-}"; id=$1; shift
    put "$F" drifts $(( $(num "$F" drifts) + 1 ))
    note=$(printf '%s' "$*" | tr '\n;' ' ,' | sed 's/ *: */ - /g')   # ';' separates notes, ': ' breaks the header
    [ -n "$note" ] && printf 'drift_note=%s\n' "$note" >> "$F"
    footer "$id"
    ;;
  label)
    open_session "${1:-}"; id=$1; shift
    new=$(clean "$*"); [ -n "$new" ] || die "usage: timer.sh label <id> <label...>"
    old=$(get "$F" label || true)
    [ -n "$old" ] && printf 'label_was=%s\n' "$old" >> "$F"
    put "$F" label "$new"; footer "$id"
    ;;
  prep)
    open_session "${1:-}"
    case "${2:-}" in ''|*[!0-9]*) die "usage: timer.sh prep <id> <minutes>" ;; esac
    put "$F" prep "$2"; footer "$1"
    ;;
  fail)
    open_session "${1:-}"; id=$1; shift
    why=$(clean "$*"); [ -n "$why" ] || die "usage: timer.sh fail <id> <reason...>"
    put "$F" accepted no; put "$F" failed "$why"
    exec sh "$0" end "$id"
    ;;
  accept)
    open_session "${1:-}"
    put "$F" stage "$TOTAL"; put "$F" accepted yes; footer "$1"
    ;;
  end)
    session_file "${1:-}"
    if [ "$(num "$F" ended)" -eq 0 ]; then
      pause_at=$(num "$F" pause_at)
      if [ "$pause_at" -gt 0 ]; then
        put "$F" paused $(( $(num "$F" paused) + $(date +%s) - pause_at )); put "$F" pause_at 0
      fi
      put "$F" ended "$(date +%s)"
    fi
    secs=$(active_seconds); limit=$(num "$F" limit); stage=$(num "$F" stage)
    accepted=$(get "$F" accepted || true); [ "$accepted" = yes ] || accepted=no
    [ "$secs" -le $(( limit * 60 )) ] && fit=yes || fit=no
    [ "$accepted" = yes ] && passed=$TOTAL || passed=$(( stage - 1 ))
    echo "date: $(clock "$(num "$F" start)" '+%Y-%m-%d')"
    echo "task: $(get "$F" label || true)"
    echo "start: $(clock "$(num "$F" start)" '+%H:%M')"
    echo "end: $(clock "$(num "$F" ended)" '+%H:%M')"
    echo "minutes: $(( secs / 60 ))"
    echo "limit: $limit"
    echo "machine_minutes: $(( $(num "$F" paused) / 60 ))"
    echo "fit: $fit"
    echo "stages_passed: $passed"
    echo "accepted: $accepted"
    echo "drifts: $(num "$F" drifts)"
    echo "drifts_list: $(sed -n 's/^drift_note=//p' "$F" | tr '\n' ';' | sed 's/;$//; s/;/; /g')"
    was=$(sed -n 's/^label_was=//p' "$F" | tr '\n' ';' | sed 's/;$//; s/;/; /g')
    [ -n "$was" ] && echo "task_was: $was"
    [ "$(num "$F" prep)" -gt 0 ] && echo "prep_minutes: $(num "$F" prep)"
    failed=$(get "$F" failed || true)
    [ -n "$failed" ] && echo "failed: $failed"
    exit 0
    ;;
  list)
    [ -d "$STATE" ] || exit 0
    for f in "$STATE"/*.state; do
      [ -f "$f" ] || continue
      F=$f; id=$(basename "$f" .state)
      [ "$(num "$F" ended)" -gt 0 ] && st=ended || st=open
      echo "$id · $st · stage $(num "$F" stage)/$TOTAL · $(( $(active_seconds) / 60 ))/$(num "$F" limit) min · $(get "$F" label || true)"
    done
    ;;
  ''|help|-h|--help)
    sed -n '2,16p' "$0" | sed 's/^# \{0,1\}//'
    ;;
  *)
    die "unknown command '$cmd' (try: timer.sh help)"
    ;;
esac
