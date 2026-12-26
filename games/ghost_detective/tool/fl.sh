#!/bin/bash
# Runs one heavy Flutter command at a time on the dev PC (docs/03_ARCHITECTURE.md, section 12.2).
#
# Usage: fl.sh <who> test  [path]
#        fl.sh <who> apk   dev|test|store
#        fl.sh <who> aab   dev|test|store
#        fl.sh <who> shots <scene>|all
#        fl.sh <who> shots strip <scene>
#
# Exit code: that of the command. 75 = busy, try later. 64 = wrong call.
# 65 = the ids file is not allowed for this build. 70 = the build made no file.
#
# The FL_* variables exist for tool/test_fl.sh. Do not set them in normal work.

TOOL_DIR=$(cd "$(dirname "$0")" && pwd)
GAME_DIR=$(dirname "$TOOL_DIR")
APP_DIR=${FL_APP_DIR:-$GAME_DIR/app}
BUILD_DIR=${FL_BUILD_DIR:-$GAME_DIR/builds}
LOG_DIR=$BUILD_DIR/logs
LOCK=${FL_LOCK_DIR:-/d/games/tools/.flutter-build-lock}
UNITY_LOCK=${FL_UNITY_LOCK:-/d/games/tools/.unity-lock}
FLUTTER=${FL_FLUTTER:-flutter}
WAIT_S=${FL_WAIT_S:-540}
POLL_S=${FL_POLL_S:-5}
MIN_FREE_MB=1228 # 1.2 GB, start value

usage() {
  echo "usage: fl.sh <who> test [path] | apk dev|test|store | aab dev|test|store | shots <scene>|all | shots strip <scene>" >&2
  exit 64
}

# Free physical memory in MB. Empty if it cannot be read.
free_mb() {
  if [ -n "$FL_FREE_MB" ]; then echo "$FL_FREE_MB"; return; fi
  awk '/^MemFree:/ {print int($2 / 1024)}' /proc/meminfo 2>/dev/null
}

# ---- the call ------------------------------------------------------------

[ $# -ge 2 ] || usage
who=$1
kind=$2
shift 2

heavy=no
ids=
args=()
case $kind in
  test)
    [ $# -le 1 ] || usage
    args=(test --concurrency=1 "$@")
    ;;
  apk | aab)
    [ $# -eq 1 ] || usage
    variant=$1
    heavy=yes
    if [ "$kind" = apk ]; then args=(build apk --release); else args=(build appbundle --release); fi
    case $variant in
      dev) args+=(--dart-define=SERVICES=fake) ;;
      test | store) args+=(--dart-define=SERVICES=plugin) ;;
      *) usage ;;
    esac
    # Test builds are for one processor type only; an AAB holds all of them.
    if [ "$kind" = apk ] && [ "$variant" != store ]; then args+=(--target-platform android-arm64); fi
    ;;
  shots)
    args=(test --concurrency=1 tool/shots/shots_test.dart)
    if [ $# -eq 2 ] && [ "$1" = strip ]; then
      args+=("--dart-define=SHOTS_SCENE=$2" --dart-define=SHOTS_STRIP=true)
    elif [ $# -eq 1 ] && [ "$1" != strip ]; then
      args+=("--dart-define=SHOTS_SCENE=$1")
    else
      usage
    fi
    ;;
  *) usage ;;
esac

[ -d "$APP_DIR" ] || { echo "fl.sh: no app folder at $APP_DIR" >&2; exit 66; }

# Ids for builds: the local file if the owner wrote one, else the example file.
if [ "$heavy" = yes ]; then
  for f in config/service_ids.local.json config/service_ids.example.json; do
    if [ -f "$APP_DIR/$f" ]; then ids=$f; args+=("--dart-define-from-file=$f"); break; fi
  done
fi

# A test build must never show real ads (08, section 6.3).
if [ "$heavy" = yes ] && [ "$variant" = test ]; then
  modes=
  [ -n "$ids" ] && modes=$(tr -d '\r\n' <"$APP_DIR/$ids" |
    grep -o '"ADS_MODE"[[:space:]]*:[[:space:]]*"[^"]*"' | sed 's/.*:[[:space:]]*//')
  if [ "$modes" != '"test"' ]; then
    echo "fl.sh: a test build needs ADS_MODE \"test\" in ${ids:-config/service_ids.*.json}. No build started." >&2
    exit 65
  fi
fi

# ---- the lock ------------------------------------------------------------

have_lock=no
sampler=

lock_pid() { cat "$LOCK/pid" 2>/dev/null; }

# True if the lock exists and nobody runs behind it: neither the script that
# took it nor the command it started, which lives on if the script is killed.
lock_is_dead() {
  [ -d "$LOCK" ] || return 1
  local pid
  pid=$(lock_pid)
  if [ -n "$pid" ]; then
    local child
    child=$(cat "$LOCK/child" 2>/dev/null)
    ! kill -0 "$pid" 2>/dev/null && { [ -z "$child" ] || ! kill -0 "$child" 2>/dev/null; }
  else
    # No number yet: the owner may be writing it. Dead only after a minute.
    [ -n "$(find "$LOCK" -maxdepth 0 -mmin +1 2>/dev/null)" ]
  fi
}

# Only one caller at a time may remove a dead lock. Without this, two waiting
# callers could both remove it, and the second would remove the new lock.
remove_dead_lock() {
  local guard=$LOCK.takeover
  if ! mkdir "$guard" 2>/dev/null; then
    [ -n "$(find "$guard" -maxdepth 0 -mmin +1 2>/dev/null)" ] && rmdir "$guard" 2>/dev/null
    return
  fi
  if lock_is_dead; then
    echo "stale lock of $(cat "$LOCK/owner" 2>/dev/null || echo unknown), taking over"
    rm -f "$LOCK/pid" "$LOCK/owner" "$LOCK/child" "$LOCK/sampler"
    rmdir "$LOCK" 2>/dev/null
  fi
  rmdir "$guard" 2>/dev/null
}

cleanup() {
  [ -n "$sampler" ] && kill "$sampler" 2>/dev/null
  if [ "$have_lock" = yes ] && [ "$(lock_pid)" = "$$" ]; then
    rm -f "$LOCK/pid" "$LOCK/owner" "$LOCK/child" "$LOCK/sampler"
    rmdir "$LOCK" 2>/dev/null
  fi
}
trap cleanup EXIT
trap 'exit 130' INT
trap 'exit 143' TERM

mkdir -p "$(dirname "$LOCK")"
waited_from=$SECONDS
until mkdir "$LOCK" 2>/dev/null; do
  if lock_is_dead; then
    remove_dead_lock
    lock_is_dead || continue
  fi
  if [ $((SECONDS - waited_from)) -ge "$WAIT_S" ]; then
    echo "busy: the lock is held by $(cat "$LOCK/owner" 2>/dev/null || echo unknown)"
    exit 75
  fi
  sleep "$POLL_S"
done
have_lock=yes
waited=$((SECONDS - waited_from))
echo $$ >"$LOCK/pid"
echo "$who: $kind $*" >"$LOCK/owner"

# ---- may a build start? --------------------------------------------------

if [ "$heavy" = yes ]; then
  if [ -e "$UNITY_LOCK" ]; then
    echo "busy: Unity is working ($UNITY_LOCK exists). No build started."
    exit 75
  fi
  free=$(free_mb)
  if [ -n "$free" ] && [ "$free" -lt "$MIN_FREE_MB" ]; then
    echo "busy: only $free MB of memory is free, a build needs $MIN_FREE_MB MB. No build started."
    exit 75
  fi
fi

# ---- run -----------------------------------------------------------------

mkdir -p "$LOG_DIR"
stamp=$(date +%Y%m%d_%H%M%S)
log=$LOG_DIR/${stamp}_${who//[^A-Za-z0-9_-]/_}_${kind}_$$.log
low_file=$log.mem
free_mb >"$low_file"

# Keeps the lowest free memory seen while the command runs.
(
  trap - EXIT
  # $$ is the script itself. The loop ends if the script is killed hard.
  while sleep "$POLL_S" && kill -0 $$ 2>/dev/null; do
    now=$(free_mb)
    low=$(cat "$low_file" 2>/dev/null)
    if [ -n "$now" ] && { [ -z "$low" ] || [ "$now" -lt "$low" ]; }; then echo "$now" >"$low_file"; fi
  done
) >/dev/null 2>&1 &
sampler=$!
echo "$sampler" >"$LOCK/sampler"

# Where a build puts its file. An old one must not pass for the new one.
out=
if [ "$heavy" = yes ]; then
  if [ "$kind" = apk ]; then out=$APP_DIR/build/app/outputs/flutter-apk/app-release.apk
  else out=$APP_DIR/build/app/outputs/bundle/release/app-release.aab; fi
  rm -f "$out"
fi

start=$SECONDS
# The command takes over the process number of this subshell (exec), so the lock
# knows it. It stays in the foreground, so Ctrl-C reaches it.
(cd "$APP_DIR" && echo "$BASHPID" >"$LOCK/child" && exec "$FLUTTER" "${args[@]}") >"$log" 2>&1
code=$?
seconds=$((SECONDS - start))

kill "$sampler" 2>/dev/null
wait "$sampler" 2>/dev/null
sampler=
low=$(cat "$low_file" 2>/dev/null)
rm -f "$low_file"

# A copy of a finished build in builds/, named by the build number.
problem=
if [ "$code" -eq 0 ] && [ "$heavy" = yes ]; then
  number=$(sed -n 's/^version:[^+]*+\([0-9][0-9]*\).*/\1/p' "$APP_DIR/pubspec.yaml" 2>/dev/null)
  copy=$BUILD_DIR/ghost_${variant}_${number:-0}.$kind
  if [ ! -f "$out" ]; then
    problem="no build file at $out"
    code=70
  elif cp "$out" "$copy"; then
    echo "build: $copy"
  else
    problem="could not copy the build to $copy"
    code=70
  fi
fi

[ "$code" -ne 0 ] && tail -n 30 "$log"
result=$(tr '\r' '\n' <"$log" | grep -E 'All tests passed|Some tests failed|No tests|Built |BUILD FAILED' | tail -n 1)
[ -n "$result" ] || result=$(tr '\r' '\n' <"$log" | grep -v '^[[:space:]]*$' | tail -n 1)
[ -z "$problem" ] || result=$problem
echo "time: $seconds s (waited $waited s)"
echo "lowest free memory: ${low:-unknown} MB"
echo "log: $log"
echo "result: exit $code${result:+ - $result}"
exit "$code"
