"""Prepare an immutable, architecture-specific cask from a stable Paint4Mac release."""
import hashlib
import json
from pathlib import Path
import re
import sys
import subprocess

VERSION = r"(?:0|[1-9][0-9]*)\.(?:0|[1-9][0-9]*)\.(?:0|[1-9][0-9]*)"
TEMPLATE = Path(__file__).with_name("paint4mac.rb.in")


def render(release, current):
    tag = release["tag_name"]
    if release["draft"] or release["prerelease"] or not re.fullmatch("v" + VERSION, tag):
        raise ValueError("Expected a published stable Paint4Mac version")
    version = tag[1:]
    result = TEMPLATE.read_text().replace("@VERSION@", version)
    for target in ("AppleSilicon", "Intel"):
        name = f"Paint4Mac-{target}.dmg"
        assets = [a for a in release["assets"] if a["name"] == name]
        if len(assets) != 1 or assets[0]["state"] != "uploaded":
            raise ValueError(f"Expected one published {name}")
        digest = assets[0]["digest"]
        if not re.fullmatch(r"sha256:[a-f0-9]{64}", digest or ""):
            raise ValueError(f"Invalid digest for {name}")
        result = result.replace(f"@{target}@", digest[7:])
    previous = re.findall(r'^  version "(' + VERSION + r')"$', current, re.MULTILINE)
    if len(previous) != 1:
        raise ValueError("Unrecognized current cask version")
    if tuple(map(int, previous[0].split("."))) > tuple(map(int, version.split("."))):
        raise ValueError("Refusing to downgrade the cask")
    if previous[0] == version:
        hashes = r'"([a-f0-9]{64})"'
        if re.findall(hashes, current) != re.findall(hashes, result):
            raise ValueError("Release hashes changed at the same version")
    return result


def verify(release, directory):
    manifest = (directory / "SHA256SUMS.txt").read_text().splitlines()
    for target in ("AppleSilicon", "Intel"):
        name = f"Paint4Mac-{target}.dmg"
        digest = hashlib.sha256((directory / name).read_bytes()).hexdigest()
        assets = [a["digest"] for a in release["assets"] if a["name"] == name]
        entries = [line.split() for line in manifest if line.split()[-1:] == [name]]
        if assets != ["sha256:" + digest] or entries != [[digest, name]]:
            raise ValueError(f"{name} does not match GitHub and SHA256SUMS.txt")


if __name__ == "__main__":
    directory = Path(sys.argv[1])
    release = json.loads((directory / "release.json").read_text())
    current = Path("Casks/paint4mac.rb").read_text()
    candidate = render(release, current)
    if candidate != current:
        subprocess.run(["gh", "release", "download", release["tag_name"],
                        "--repo", "tidus4400/Paint4Mac", "--dir", str(directory),
                        "-p", "Paint4Mac-AppleSilicon.dmg", "-p", "Paint4Mac-Intel.dmg",
                        "-p", "SHA256SUMS.txt"], check=True, stdout=sys.stderr)
        verify(release, directory)
        (directory / "paint4mac.rb").write_text(candidate)
        print(release["tag_name"])
