#!/bin/bash
set -euo pipefail
umask 077
ROOT="$GITHUB_WORKSPACE"
SOURCE="$ROOT/_private/source"
LOGS="$ROOT/_private/logs"
mkdir -p "$LOGS" "$ROOT/public-output/installers" "$SOURCE/build"
cd "$SOURCE"
# Do not stream compiler output: it can include private source excerpts.
quiet() {
  local stage="$1"; shift
  if "$@" >"$LOGS/$stage.log" 2>&1; then
    echo "Completed: $stage"
  else
    echo "::error::Stage failed: $stage. Detailed logs are encrypted for the owner."
    return 1
  fi
}
if ! command -v xcodegen >/dev/null; then quiet dependencies brew install xcodegen; fi
quiet generate python3 scripts/upgrade_v02.py
quiet configuration python3 scripts/validate_v02.py
quiet version-consistency python3 scripts/check_version_consistency.py
quiet version-tests python3 scripts/test_version_gate.py
quiet encoding python3 scripts/check_source_encoding.py
quiet project xcodegen generate --spec project-v02.json
quiet effective-settings bash -c 'xcodebuild -showBuildSettings -json -project MGControl.xcodeproj -alltargets -configuration Release -sdk iphoneos > build-settings.json && python3 scripts/check_v02_settings.py build-settings.json'
(
  SIMULATOR_ID=$(python3 scripts/select_simulator.py 2>"$LOGS/simulator.log")
  quiet simulator-boot python3 "$ROOT/public-build/build-support/boot-simulator.py" "$SIMULATOR_ID"
  # Retain failed native interaction attachments only in encrypted owner diagnostics.
  export_failed_previews() {
    if [ -d build/Tests.xcresult ]; then
      xcrun xcresulttool export attachments --path build/Tests.xcresult --output-path "$LOGS/previews" >"$LOGS/previews.log" 2>&1 || true
    fi
  }
  trap export_failed_previews EXIT
  # This owner build must never fall back to the entire scheme or to no tests.
  [[ "$EXPECTED_APP_BUILD" == 155 && "$EXPECTED_APP_VERSION" == 0.95 ]] || exit 1
  selection=scripts/owner-targets-155.txt
  [[ "$(shasum -a 256 "$selection" | cut -d' ' -f1)" == 545ed0e9b3f8432e327868fb9e17bef23a3804c3bad182b4a08d79da57120b71 ]] || exit 1
  set --
  while IFS= read -r target; do
    [[ "$target" =~ ^MGControl(UI)?Tests/[A-Za-z0-9_]+/test[A-Za-z0-9_]+$ ]] || exit 1
    set -- "$@" "-only-testing:$target"
  done < "$selection"
  [[ "$#" == 176 ]] || exit 1
  echo "Owner build 155: 176 targeted tests before regression"
  quiet tests xcodebuild test -project MGControl.xcodeproj -scheme MGControl -configuration Debug \
    "$@" \
    -parallel-testing-enabled NO -maximum-concurrent-test-simulator-destinations 1 \
    -test-timeouts-enabled YES -default-test-execution-time-allowance 90 -maximum-test-execution-time-allowance 180 \
    -destination "platform=iOS Simulator,id=$SIMULATOR_ID" -destination-timeout 120 \
    -resultBundlePath build/Tests.xcresult CODE_SIGNING_ALLOWED=NO CODE_SIGNING_REQUIRED=NO CODE_SIGN_IDENTITY=""
  if grep -Eq "Test Case .* (skipped|failed) " "$LOGS/tests.log"; then exit 1; fi
  grep -q "MGControlTests\." "$LOGS/tests.log"
  grep -q "MGControlUITests\." "$LOGS/tests.log"
  # Require every selected case exactly once; reject unexpected cases or a partial execution.
  python3 - "$selection" "$LOGS/tests.log" <<'PY' >"$LOGS/selection-check.log" 2>&1
import pathlib, re, sys
expected=pathlib.Path(sys.argv[1]).read_text().splitlines()
rows=re.findall(r"^Test Case '-\[(MGControlTests|MGControlUITests)\.(\w+) (\w+)\]' (passed|failed|skipped)",pathlib.Path(sys.argv[2]).read_text(errors='replace'),re.M)
actual=['/'.join(row[:3]) for row in rows if row[3]=='passed']
if sorted(expected)!=sorted(actual) or len(rows)!=len(expected): raise SystemExit(1)
PY
  mv "$LOGS/tests.log" "$LOGS/targeted.log"
  mv build/Tests.xcresult build/Targeted.xcresult
  echo "Targeted checks passed. Starting full regression."
  quiet tests xcodebuild test -project MGControl.xcodeproj -scheme MGControl -configuration Debug \
    -parallel-testing-enabled NO -maximum-concurrent-test-simulator-destinations 1 \
    -test-timeouts-enabled YES -default-test-execution-time-allowance 90 -maximum-test-execution-time-allowance 180 \
    -destination "platform=iOS Simulator,id=$SIMULATOR_ID" -destination-timeout 120 \
    -resultBundlePath build/Tests.xcresult CODE_SIGNING_ALLOWED=NO CODE_SIGNING_REQUIRED=NO CODE_SIGN_IDENTITY=""
  if grep -Eq "Test Case .* (skipped|failed) " "$LOGS/tests.log"; then exit 1; fi
  grep -q "MGControlTests\." "$LOGS/tests.log"
  grep -q "MGControlUITests\." "$LOGS/tests.log"
  grep -q 'TEST SUCCEEDED' "$LOGS/tests.log"
  quiet previews xcrun xcresulttool export attachments --path build/Tests.xcresult --output-path "$LOGS/previews"
  trap - EXIT
)
quiet widget bash scripts/build_v02.sh widget
quiet export python3 "$ROOT/public-build/build-support/export-installers.py" "$SOURCE" "$ROOT/public-output/installers"
echo "Widget device build completed; the main installer is ready for ordinary signing and TrollStore packaging."
