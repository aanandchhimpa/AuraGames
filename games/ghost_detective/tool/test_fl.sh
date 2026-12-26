#!/bin/bash
# Tests of tool/fl.sh with a fake flutter command. Never touches the real lock.
# Usage: tool/test_fl.sh

TOOL_DIR=$(cd "$(dirname "$0")" && pwd)
FL=$TOOL_DIR/fl.sh
TMP=$(mktemp -d)
sleeper=
trap '[ -n "$sleeper" ] && kill "$sleeper" 2>/dev/null; rm -rf "$TMP"' EXIT

export FL_APP_DIR=$TMP/app
export FL_BUILD_DIR=$TMP/builds
export FL_LOCK_DIR=$TMP/lock
export FL_UNITY_LOCK=$TMP/unity-lock
export FL_FLUTTER=$TMP/fake_flutter
export FL_FREE_MB=4000
export FL_POLL_S=1
export FL_WAIT_S=60
export TRACE=$TMP/trace
mkdir -p "$FL_APP_DIR"

# The fake writes when it starts and ends, so overlaps can be seen.
cat >"$FL_FLUTTER" <<'EOF'
#!/bin/bash
echo "start $$" >>"$TRACE"
echo "args $*" >>"$TRACE.args"
sleep "${FAKE_SLEEP:-0}"
if [ "$1" = build ] && [ -z "$FAKE_NO_OUTPUT" ] && [ "${FAKE_EXIT:-0}" -eq 0 ]; then
  mkdir -p build/app/outputs/flutter-apk build/app/outputs/bundle/release
  [ "$2" = apk ] && echo apk >build/app/outputs/flutter-apk/app-release.apk
  [ "$2" = appbundle ] && echo aab >build/app/outputs/bundle/release/app-release.aab
fi
echo "end $$" >>"$TRACE"
[ "${FAKE_EXIT:-0}" -eq 0 ] && echo "All tests passed!" || echo "Some tests failed."
exit "${FAKE_EXIT:-0}"
EOF
chmod +x "$FL_FLUTTER"

passed=0
failed=0
check() { # check <name> <command...>
  local name=$1
  shift
  if "$@"; then
    echo "PASS  $name"
    passed=$((passed + 1))
  else
    echo "FAIL  $name"
    failed=$((failed + 1))
  fi
}
reset() {
  rm -rf "$TRACE" "$TRACE.args" "$FL_LOCK_DIR" "$FL_LOCK_DIR.takeover" "$FL_UNITY_LOCK"
  : >"$TRACE"
  : >"$TRACE.args"
}
count() { grep -c "^$1 " "$TRACE"; }
# True if every start is followed by its own end before the next start.
no_overlap() {
  awk '$1=="start" { if (open != "") bad=1; open=$2 }
       $1=="end"   { if (open != $2) bad=1; open="" }
       END { exit bad }' "$TRACE"
}
no_lock() { [ ! -e "$FL_LOCK_DIR" ] && [ ! -e "$FL_LOCK_DIR.takeover" ]; }
wait_for_start() {
  local i
  for i in $(seq 1 30); do
    [ "$(count start)" = 1 ] && break
    sleep 1
  done
}
not_running() { ! kill -0 "$1" 2>/dev/null; }
dead_pid() {
  true &
  local pid=$!
  wait "$pid"
  echo "$pid"
}
make_lock() { # make_lock <pid>
  mkdir "$FL_LOCK_DIR"
  echo "$1" >"$FL_LOCK_DIR/pid"
  echo "other: apk dev" >"$FL_LOCK_DIR/owner"
}

echo "== two callers never run together"
reset
FAKE_SLEEP=2 bash "$FL" one test >"$TMP/one.out" 2>&1 &
a=$!
FAKE_SLEEP=2 bash "$FL" two test >"$TMP/two.out" 2>&1 &
b=$!
wait $a
ca=$?
wait $b
cb=$?
cat "$TRACE"
check "both callers exit 0" [ "$ca$cb" = 00 ]
check "both commands ran" [ "$(count end)" = 2 ]
check "they did not overlap" no_overlap
check "lock removed afterwards" no_lock

echo "== a dead owner is replaced"
reset
make_lock "$(dead_pid)"
out=$(bash "$FL" next test 2>&1)
code=$?
echo "$out"
check "exit 0" [ "$code" = 0 ]
check "says it takes over" grep -q "stale lock of other: apk dev, taking over" <<<"$out"
check "command ran" [ "$(count end)" = 1 ]
check "lock removed afterwards" no_lock

echo "== a dead owner with several callers waiting: still one at a time"
reset
make_lock "$(dead_pid)"
pids=
for i in 1 2 3; do
  FAKE_SLEEP=1 bash "$FL" "c$i" test >"$TMP/c$i.out" 2>&1 &
  pids="$pids $!"
done
codes=
for p in $pids; do
  wait "$p"
  codes=$codes$?
done
cat "$TRACE"
check "all three exit 0" [ "$codes" = 000 ]
check "all three ran" [ "$(count end)" = 3 ]
check "they did not overlap" no_overlap
check "lock removed afterwards" no_lock

echo "== the lock is removed after an error"
reset
out=$(FAKE_EXIT=3 bash "$FL" err test 2>&1)
code=$?
echo "$out"
check "exit code of the command is kept" [ "$code" = 3 ]
check "result line shows the failure" grep -q "^result: exit 3 - Some tests failed" <<<"$out"
check "lock removed afterwards" no_lock

echo "== the lock is removed when the script is stopped"
reset
FAKE_SLEEP=3 bash "$FL" stop test >"$TMP/stop.out" 2>&1 &
a=$!
wait_for_start
kill -TERM "$a"
wait "$a"
code=$?
check "exit 143" [ "$code" = 143 ]
check "lock removed afterwards" no_lock

echo "== the lock is removed after Ctrl-C (INT)"
reset
set -m # a job of its own: INT is not ignored there, and can go to the whole group
FAKE_SLEEP=5 bash "$FL" int test >"$TMP/int.out" 2>&1 &
a=$!
set +m
wait_for_start
kill -INT -- "-$a"
wait "$a"
code=$?
check "exit 130" [ "$code" = 130 ]
check "the command was stopped too" [ "$(count end)" = 0 ]
check "lock removed afterwards" no_lock

echo "== killed hard: the lock stays while the command still runs"
reset
FAKE_SLEEP=20 bash "$FL" hard test >"$TMP/hard.out" 2>&1 &
a=$!
wait_for_start
child=$(cat "$FL_LOCK_DIR/child")
sampler_pid=$(cat "$FL_LOCK_DIR/sampler")
kill -9 "$a"
wait "$a" 2>/dev/null
check "the script is gone" not_running "$a"
check "the command still runs" kill -0 "$child"
out=$(FL_WAIT_S=2 bash "$FL" second test 2>&1)
code=$?
echo "$out"
check "a second caller exits 75" [ "$code" = 75 ]
check "the second command did not run" [ "$(count start)" = 1 ]
sleep 3
check "the memory sampler has ended" not_running "$sampler_pid"
for i in $(seq 1 40); do
  kill -0 "$child" 2>/dev/null || break
  sleep 1
done
out=$(bash "$FL" third test 2>&1)
code=$?
echo "$out"
check "after the command ends, the lock is taken over" [ "$code" = 0 ]
check "no overlap" no_overlap
check "lock removed afterwards" no_lock

echo "== a test build needs ADS_MODE test"
reset
mkdir -p "$FL_APP_DIR/config"
ids() { echo "{ \"ADS_MODE\": \"$2\" }" >"$FL_APP_DIR/config/service_ids.$1.json"; }
out=$(bash "$FL" t apk test 2>&1)
check "no ids file: refused with 65" [ "$?" = 65 ]
ids example test
bash "$FL" t apk test >"$TMP/t.out" 2>&1
check "example file with test: builds" [ "$?" = 0 ]
ids local live
: >"$TRACE"
out=$(bash "$FL" t apk test 2>&1)
code=$?
echo "$out"
check "local file with live: apk refused" [ "$code" = 65 ]
bash "$FL" t aab test >"$TMP/t.out" 2>&1
check "local file with live: aab refused" [ "$?" = 65 ]
check "local file with live: nothing ran" [ "$(count start)" = 0 ]
check "local file with live: no lock left" no_lock
bash "$FL" t aab store >"$TMP/t.out" 2>&1
check "local file with live: store still builds" [ "$?" = 0 ]
rm -rf "$FL_APP_DIR/config"

echo "== a build without a file fails"
reset
out=$(FAKE_NO_OUTPUT=1 bash "$FL" n apk dev 2>&1)
code=$?
echo "$out"
check "exit 70, although an older file was there" [ "$code" = 70 ]
check "the result line says why" grep -q "^result: exit 70 - no build file" <<<"$out"
check "lock removed afterwards" no_lock

echo "== busy gives code 75"
reset
sleep 60 &
sleeper=$!
make_lock "$sleeper"
out=$(FL_WAIT_S=3 bash "$FL" late test 2>&1)
code=$?
echo "$out"
kill "$sleeper" 2>/dev/null
wait "$sleeper" 2>/dev/null
sleeper=
check "exit 75" [ "$code" = 75 ]
check "names the owner" grep -q "busy: the lock is held by other: apk dev" <<<"$out"
check "command did not run" [ "$(count start)" = 0 ]
check "the lock of the other is still there" [ -f "$FL_LOCK_DIR/pid" ]

echo "== no build while Unity works or memory is low"
reset
mkdir "$FL_UNITY_LOCK"
out=$(bash "$FL" u apk dev 2>&1)
code=$?
echo "$out"
check "Unity lock: apk exits 75" [ "$code" = 75 ]
check "Unity lock: build did not run" [ "$(count start)" = 0 ]
check "Unity lock: it is left alone" [ -d "$FL_UNITY_LOCK" ]
check "Unity lock: own lock removed" no_lock
bash "$FL" u test >"$TMP/u.out" 2>&1
check "Unity lock: tests still run" [ "$?" = 0 ]
reset
out=$(FL_FREE_MB=900 bash "$FL" m aab store 2>&1)
code=$?
echo "$out"
check "low memory: aab exits 75" [ "$code" = 75 ]
check "low memory: build did not run" [ "$(count start)" = 0 ]
check "low memory: own lock removed" no_lock

echo "== the commands, the log and the report"
reset
out=$(bash "$FL" r apk dev 2>&1)
bash "$FL" r aab store >/dev/null 2>&1
bash "$FL" r test test/a_test.dart >/dev/null 2>&1
bash "$FL" r shots room_uv_old >/dev/null 2>&1
echo "$out"
cat "$TRACE.args"
check "apk dev" grep -qx "args build apk --release --dart-define=SERVICES=fake --target-platform android-arm64" "$TRACE.args"
check "aab store, all processor types" grep -qx "args build appbundle --release --dart-define=SERVICES=plugin" "$TRACE.args"
check "test with a path" grep -qx "args test --concurrency=1 test/a_test.dart" "$TRACE.args"
check "shots of one scene" grep -qx "args test --concurrency=1 tool/shots/shots_test.dart --dart-define=SHOTS_SCENE=room_uv_old" "$TRACE.args"
check "copies the builds" [ -f "$FL_BUILD_DIR/ghost_dev_0.apk" -a -f "$FL_BUILD_DIR/ghost_store_0.aab" ]
check "prints the time" grep -q "^time: [0-9]* s" <<<"$out"
check "prints the lowest free memory" grep -q "^lowest free memory: 4000 MB" <<<"$out"
check "prints the result line" grep -q "^result: exit 0" <<<"$out"
check "writes logs to builds/logs" [ "$(ls "$FL_BUILD_DIR"/logs/*_r_*.log | wc -l)" = 4 ]
bash "$FL" r nonsense >/dev/null 2>&1
check "a wrong call exits 64" [ "$?" = 64 ]
check "a wrong call leaves no lock" no_lock

echo
echo "test_fl: $passed passed, $failed failed"
[ "$failed" = 0 ]
