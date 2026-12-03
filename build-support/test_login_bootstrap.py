from pathlib import Path
import json
import tempfile
import unittest
from zipfile import ZipFile

from login_bootstrap import RESOURCE, package_login_bootstrap, read_packaged_bootstrap, validate_bootstrap


class LoginBootstrapTests(unittest.TestCase):
    def setUp(self):
        directory = tempfile.TemporaryDirectory()
        self.addCleanup(directory.cleanup)
        self.input = Path(directory.name) / "input.ipa"
        self.output = Path(directory.name) / "output.ipa"
        self.other_entry = "Payload/MGControl.app/preserved-resource.txt"
        self.configuration = json.dumps({
            "accountSigningKey": "example-account-parameter",
            "vehicleSigningKey": "example-vehicle-parameter",
            "captchaID": "0" * 32,
        }).encode()

    def test_unconfigured_package_is_rejected_then_configuration_is_added(self):
        with ZipFile(self.input, "w") as archive:
            archive.writestr(self.other_entry, b"preserve")
        with self.assertRaisesRegex(ValueError, "Missing"):
            read_packaged_bootstrap(self.input)

        package_login_bootstrap(self.input, self.output, self.configuration)
        self.assertEqual(read_packaged_bootstrap(self.output), self.configuration)
        with ZipFile(self.output) as archive:
            self.assertEqual(archive.read(self.other_entry), b"preserve")
            self.assertEqual((archive.getinfo(RESOURCE).external_attr >> 16) & 0o777, 0o644)

    def test_additional_fields_are_rejected(self):
        config = json.loads(self.configuration)
        config["session"] = "test placeholder"
        with self.assertRaisesRegex(ValueError, "application parameters only"):
            validate_bootstrap(json.dumps(config).encode())

    def test_signed_package_is_rejected_before_resource_changes(self):
        with ZipFile(self.input, "w") as archive:
            archive.writestr("Payload/MGControl.app/_CodeSignature/CodeResources", b"test")
        with self.assertRaisesRegex(ValueError, "unsigned installer"):
            package_login_bootstrap(self.input, self.output, self.configuration)
        self.assertFalse(self.output.exists())
