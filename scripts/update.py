#!/usr/bin/env python3
"""Point the cask at the latest published Glyvox release. Prints the new version, or nothing."""
import json
import os
import re
import urllib.request
from pathlib import Path

CASK = Path(__file__).resolve().parent.parent / "Casks/glyvox.rb"
API = "https://api.github.com/repos/ixchen0123/glyvox/releases/latest"

headers = {"Accept": "application/vnd.github+json", "User-Agent": "homebrew-tap-update"}
if token := os.environ.get("GH_TOKEN"):
    headers["Authorization"] = f"Bearer {token}"
with urllib.request.urlopen(urllib.request.Request(API, headers=headers), timeout=30) as response:
    release = json.load(response)

tag = re.fullmatch(r"v(\d+\.\d+\.\d+)-build\.(\d+)", release["tag_name"])
if not tag:
    raise SystemExit(f"Unexpected release tag: {release['tag_name']!r}")
version, build = tag.groups()
name = f"Glyvox-{version}-{build}-arm64.dmg"
digests = [asset["digest"] for asset in release["assets"] if asset["name"] == name]
if len(digests) != 1 or not re.fullmatch(r"sha256:[0-9a-f]{64}", digests[0] or ""):
    raise SystemExit(f"{name} is missing or has no SHA-256 digest")

old = CASK.read_text()
new, versions = re.subn(r'^  version ".*"$', f'  version "{version},{build}"', old, flags=re.M)
new, hashes = re.subn(r'^  sha256 ".*"$', f'  sha256 "{digests[0][7:]}"', new, flags=re.M)
if versions != 1 or hashes != 1:
    raise SystemExit("The cask no longer has exactly one version and one sha256 line")
if new != old:
    CASK.write_text(new)
    print(f"{version} (build {build})")
