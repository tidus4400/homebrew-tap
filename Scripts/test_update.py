import hashlib
from pathlib import Path
import tempfile
import unittest

from update import render, verify


class UpdateTests(unittest.TestCase):
    def setUp(self):
        work = tempfile.TemporaryDirectory()
        self.addCleanup(work.cleanup)
        self.directory = Path(work.name)
        self.release = {"tag_name": "v0.1.10", "draft": False, "prerelease": False, "assets": []}
        self.manifest = self.directory / "SHA256SUMS.txt"
        self.old = '  version "0.1.9"\n'
        for target in ("AppleSilicon", "Intel"):
            name = f"Paint4Mac-{target}.dmg"
            content = target.encode()
            (self.directory / name).write_bytes(content)
            digest = hashlib.sha256(content).hexdigest()
            with self.manifest.open("a") as output:
                output.write(f"{digest}  {name}\n")
            self.release["assets"].append({"name": name, "digest": "sha256:" + digest,
                                           "state": "uploaded"})

    def test_numeric_upgrade_matches_both_downloads_and_repeat_is_clean(self):
        verify(self.release, self.directory)
        cask = render(self.release, self.old)
        self.assertIn('version "0.1.10"', cask)
        self.assertIn('arch arm: "AppleSilicon", intel: "Intel"', cask)
        self.assertIn('v#{version}/Paint4Mac-#{arch}.dmg', cask)
        self.assertIn('app "Paint4Mac.app"', cask)
        for label, asset in zip(("arm", "intel"), self.release["assets"]):
            self.assertRegex(cask, label + r':\s+"' + asset["digest"][7:] + '"')
        self.assertEqual(render(self.release, cask), cask)

    def test_unstable_malformed_and_older_versions_fail(self):
        for changes in ({"draft": True}, {"prerelease": True}, {"tag_name": "v0.1.8"},
                        {"tag_name": "v1.0.0-rc.1"}, {"tag_name": "v1.0.0\nbad"}):
            with self.subTest(changes=changes), self.assertRaises(ValueError):
                render(dict(self.release, **changes), self.old)

    def test_must_have_one_uploaded_asset_per_architecture(self):
        assets = self.release["assets"]
        for invalid in (assets[1:], assets[:1], assets + assets, [assets[0], dict(assets[1], state="new")],
                        [assets[0], dict(assets[1], digest="sha256:bad")]):
            with self.assertRaises(ValueError):
                render(dict(self.release, assets=invalid), self.old)

    def test_replaced_release_fails(self):
        current = render(self.release, self.old)
        self.release["assets"][0]["digest"] = "sha256:" + "a" * 64
        with self.assertRaises(ValueError):
            render(self.release, current)
        with self.assertRaises(ValueError):
            verify(self.release, self.directory)

    def test_corrupt_missing_and_duplicate_checksums_fail(self):
        checksums = self.manifest.read_text()
        for bad in ("", checksums * 2, checksums.replace("Intel", "Other")):
            self.manifest.write_text(bad)
            with self.assertRaises(ValueError):
                verify(self.release, self.directory)
        self.manifest.write_text(checksums)
        (self.directory / "Paint4Mac-AppleSilicon.dmg").write_bytes(b"corrupt")
        with self.assertRaises(ValueError):
            verify(self.release, self.directory)
