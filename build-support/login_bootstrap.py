"""Package the existing application-only login resource before IPA signing."""
import hashlib
import io
import json
from pathlib import Path
import string
import sys
import urllib.request
import zipfile

from ipa_permissions import normalized


RESOURCE = "Payload/MGControl.app/MGControl-Login-Configuration.json"
BOOTSTRAP_URL = (
    "https://github.com/alanpfx/MGControl-Public/releases/download/v0.54/"
    "MGControl-V0.54-app-only-ready-unsigned.ipa"
)
BOOTSTRAP_IPA_SHA256 = "89e6ca0c5905d44cdbea06715196a7c9b82f54e439a02596ee93f2155c11448d"
MAX_RESOURCE_BYTES = 64 * 1024


def validate_bootstrap(data):
    if not 0 < len(data) <= MAX_RESOURCE_BYTES:
        raise ValueError("Invalid packaged login configuration size")
    try:
        config = json.loads(data)
    except (UnicodeDecodeError, json.JSONDecodeError):
        raise ValueError("Invalid packaged login configuration encoding") from None
    fields = {"accountSigningKey", "vehicleSigningKey", "captchaID"}
    if not isinstance(config, dict) or set(config) != fields:
        raise ValueError("Packaged login configuration must contain application parameters only")
    for name in ("accountSigningKey", "vehicleSigningKey"):
        value = config[name]
        if not isinstance(value, str) or not 0 < len(value) <= 1024 or any(not 0 < ord(c) < 128 for c in value):
            raise ValueError("Invalid packaged login parameter")
    captcha = config["captchaID"]
    if not isinstance(captcha, str) or len(captcha) != 32 or any(c not in string.hexdigits for c in captcha):
        raise ValueError("Invalid packaged captcha identifier")
    return data


def read_packaged_bootstrap(ipa):
    with zipfile.ZipFile(ipa) as archive:
        entries = [entry for entry in archive.infolist() if entry.filename == RESOURCE]
        if len(entries) != 1 or not 0 < entries[0].file_size <= MAX_RESOURCE_BYTES:
            raise ValueError("Missing, duplicate or oversized packaged login configuration")
        return validate_bootstrap(archive.read(entries[0]))


def load_release_bootstrap():
    limit = 16 * 1024 * 1024
    request = urllib.request.Request(BOOTSTRAP_URL, headers={"User-Agent": "MGControl-release"})
    with urllib.request.urlopen(request, timeout=60) as response:
        reference = response.read(limit + 1)
    if len(reference) > limit or hashlib.sha256(reference).hexdigest() != BOOTSTRAP_IPA_SHA256:
        raise ValueError("Login configuration source does not match the verified public installer")
    return read_packaged_bootstrap(io.BytesIO(reference))


def package_login_bootstrap(source, destination, configuration):
    configuration = validate_bootstrap(configuration)
    if Path(source).resolve() == Path(destination).resolve():
        raise ValueError("Login configuration must be added to a new installer file")
    with zipfile.ZipFile(source) as original:
        entries = original.infolist()
        if len(entries) != len({entry.filename for entry in entries}) or any(
            entry.filename.endswith("/embedded.mobileprovision") or "/_CodeSignature/" in entry.filename
            for entry in entries
        ):
            raise ValueError("Expected a unique, unsigned installer before packaging login configuration")
        with zipfile.ZipFile(destination, "w", zipfile.ZIP_DEFLATED) as result:
            for entry in entries:
                if entry.filename == RESOURCE:
                    continue
                data = original.read(entry)
                result.writestr(normalized(entry, data), data)
            entry = zipfile.ZipInfo(RESOURCE, date_time=(2026, 1, 1, 0, 0, 0))
            entry.compress_type = zipfile.ZIP_DEFLATED
            result.writestr(normalized(entry, configuration), configuration)
        with zipfile.ZipFile(destination) as result:
            if result.testzip() is not None or any(
                result.read(entry) != original.read(entry)
                for entry in original.namelist() if entry != RESOURCE
            ):
                raise ValueError("Adding login configuration changed unrelated installer contents")
    if read_packaged_bootstrap(destination) != configuration:
        raise ValueError("Packaged login configuration failed readback")


if __name__ == "__main__":
    if len(sys.argv) != 4 or sys.argv[1] not in {"package", "verify-pair"}:
        raise SystemExit("Use package INPUT.ipa OUTPUT.ipa or verify-pair ORDINARY.ipa TROLLSTORE.ipa")
    action, first, second = sys.argv[1:]
    if action == "package":
        package_login_bootstrap(first, second, load_release_bootstrap())
    elif read_packaged_bootstrap(first) != read_packaged_bootstrap(second):
        raise SystemExit("Final installers have different application login configurations")
    print("Application-only login configuration verified.")
