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
[[ "$EXPECTED_APP_BUILD" == "142" && "$EXPECTED_APP_VERSION" == "0.93.2" ]] || exit 1
quiet encoding python3 scripts/check_source_encoding.py
quiet project xcodegen generate --spec project-v02.json
quiet effective-settings bash -c 'xcodebuild -showBuildSettings -json -project MGControl.xcodeproj -alltargets -configuration Release -sdk iphoneos > build-settings.json && python3 scripts/check_v02_settings.py build-settings.json'
  SIMULATOR_ID=$(python3 scripts/select_simulator.py 2>"$LOGS/simulator.log")
  quiet simulator-boot python3 "$ROOT/public-build/build-support/boot-simulator.py" "$SIMULATOR_ID"
  # Retain failed native interaction attachments only in encrypted owner diagnostics.
  export_failed_previews() {
    if [ -d build/Tests.xcresult ]; then
      xcrun xcresulttool export attachments --path build/Tests.xcresult --output-path "$LOGS/previews" >"$LOGS/previews.log" 2>&1 || true
    fi
  }
  trap export_failed_previews EXIT
  set -- -only-testing:MGControlTests/SharedVehicleStoreTests \
    -only-testing:MGControlUITests/ControlInteractionTests/testAITrialAcceptsQQEmailAndShowsConsentWithoutRegistration
  quiet tests xcodebuild test -project MGControl.xcodeproj -scheme MGControl -configuration Debug \
    "$@" \
    -parallel-testing-enabled NO -maximum-concurrent-test-simulator-destinations 1 \
    -test-timeouts-enabled YES -default-test-execution-time-allowance 90 -maximum-test-execution-time-allowance 180 \
    -destination "platform=iOS Simulator,id=$SIMULATOR_ID" -destination-timeout 120 \
    -resultBundlePath build/Tests.xcresult CODE_SIGNING_ALLOWED=NO CODE_SIGNING_REQUIRED=NO CODE_SIGN_IDENTITY=""
  quiet targeted-receipt python3 - "$LOGS/tests.log" <<'PY'
import re,sys
from pathlib import Path
text=Path(sys.argv[1]).read_text(errors="replace")
assert "** TEST SUCCEEDED **" in text and "** TEST FAILED **" not in text
rows=re.findall(r"^Test Case '-\[(MGControlTests|MGControlUITests)\.([^\]]+)\]' (passed|failed|skipped)",text,re.M)
assert len(rows)==12 and all(status=="passed" for _,_,status in rows)
cases={(target,case) for target,case,_ in rows}
assert len(cases)==12
assert ("MGControlUITests","ControlInteractionTests testAITrialAcceptsQQEmailAndShowsConsentWithoutRegistration") in cases
assert ("MGControlTests","SharedVehicleStoreTests testSupportTimelineEvidenceExcludesPreviewsAndExpiredReceipts") in cases
assert sum(t=="MGControlTests" and c.startswith("SharedVehicleStoreTests ") for t,c in cases)==11
PY
  trap - EXIT
quiet widget bash scripts/build_v02.sh widget
quiet export python3 "$ROOT/public-build/build-support/export-installers.py" "$SOURCE" "$ROOT/public-output/installers"
echo "Widget device build completed; the main installer is ready for ordinary signing and TrollStore packaging."
