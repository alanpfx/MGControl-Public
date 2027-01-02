#!/bin/bash
set -euo pipefail
umask 077
ROOT="$GITHUB_WORKSPACE"
CERT="$ROOT/public-build/build-support/diagnostics-certificate.pem"
LOGS="$ROOT/_private/logs"
if [ ! -d "$LOGS" ] || [ ! -f "$CERT" ]; then exit 0; fi
mkdir -p "$ROOT/public-output/diagnostics"
# No source archive, xcresult or raw diagnostic log is published.
tar -czf "$ROOT/_private/build-logs.tar.gz" -C "$LOGS" .
RECIPIENTS=("$CERT")
EXTRA="$ROOT/public-build/build-support/diagnostics-build66-certificate.pem"
case "${EXPECTED_APP_BUILD:-}" in
  80|83|84|85|86|87|88|89|90|91|92|93|94|95|96|97|98|99|100|101|102|103|104|105|106|107|108|109|110|111|112|113|114|115|116|117|118|119|120|121|122|123|124|125|126|127|128|129|130|131|132|133|134|135|136|137|138|139|141|145|146|147|149|150|151|152|153|154|155|156|157|158|159|160|161|162|163|164|165|166|167|169) if [ -f "$EXTRA" ]; then RECIPIENTS+=("$EXTRA"); fi ;;
esac
openssl cms -encrypt -binary -aes-256-cbc -outform DER \
  -in "$ROOT/_private/build-logs.tar.gz" \
  -out "$ROOT/public-output/diagnostics/build-logs.p7m" "${RECIPIENTS[@]}" >/dev/null 2>&1
echo "Encrypted diagnostics prepared; the decryption key is not stored in GitHub."
