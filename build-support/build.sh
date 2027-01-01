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
  [[ "$EXPECTED_APP_BUILD" == 167 && "$EXPECTED_APP_VERSION" == 0.96.1 ]] || exit 1
  # Source-derived manifest: names never leave the owner-only log boundary.
  selection="$LOGS/full-selection.txt"
  python3 - "$selection" <<'PYTHON'
import pathlib, re, subprocess, sys
rows=[]; owner=None; previous=None
for line in subprocess.check_output(["git","grep","-n","-E","class .*XCTestCase|func test","HEAD","--","MGControlTests","MGControlUITests"]).decode().splitlines():
    _,f,_,line=line.split(":",3)
    if f!=previous: owner=None; previous=f
    c=re.match(r"\s*(?:final\s+)?class\s+(\w+)\s*:\s*XCTestCase\b",line)
    if c: owner=c[1]
    t=re.search(r"\bfunc\s+(test\w+)\s*\(",line)
    if t:
        assert owner
        rows.append("/".join([f.split("/")[0],owner,t[1]]))
assert len(rows)==len(set(rows))==973
assert sum(x.startswith("MGControlUITests/") for x in rows)==50
pathlib.Path(sys.argv[1]).write_text("\n".join(sorted(rows))+"\n")
PYTHON
  [[ "$(shasum -a 256 "$selection" | cut -d' ' -f1)" == d284f2f4286b80d26f2463044f2812e5cf74bf683430cb197e7408ba2286e59b ]] || exit 1
  quiet lab python3 scripts/check_tailgate_shortcut.py
  quiet focused-check bash scripts/test_home_focus.sh "$SIMULATOR_ID"
  echo "Running full XCTest scheme"
  quiet tests xcodebuild test -project MGControl.xcodeproj -scheme MGControl -configuration Debug \
    -parallel-testing-enabled NO -maximum-concurrent-test-simulator-destinations 1 \
    -test-timeouts-enabled YES -default-test-execution-time-allowance 90 -maximum-test-execution-time-allowance 600 \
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
  mv "$LOGS/tests.log" "$LOGS/full.log"
  mv build/Tests.xcresult build/Full.xcresult
  grep -q 'TEST SUCCEEDED' "$LOGS/full.log"
  echo "Full checks passed: 923 unit, 50 UI, 0 skipped or failed."
  trap - EXIT
)
quiet widget bash scripts/build_v02.sh widget
quiet export python3 "$ROOT/public-build/build-support/export-installers.py" "$SOURCE" "$ROOT/public-output/installers"
echo "Widget device build completed; the main installer is ready for ordinary signing and TrollStore packaging."
