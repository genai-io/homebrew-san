#!/usr/bin/env python3
"""
Homebrew tap cask updater for genai-io/san-desktop.

Regenerates Casks/san-desktop.rb from san-desktop.rb.tmpl, substituting the
release tag, version, and sha256 of San-darwin-arm64.dmg.
"""

import argparse
import hashlib
import re
from pathlib import Path

TEMPLATE = Path(__file__).resolve().parent / "san-desktop.rb.tmpl"


def sha256_of(path: Path) -> str:
    digest = hashlib.sha256()
    with open(path, "rb") as f:
        for chunk in iter(lambda: f.read(1 << 20), b""):
            digest.update(chunk)
    return digest.hexdigest()


def generate_cask(tag: str, dmg_path: Path) -> str:
    version = tag.lstrip("v")
    mapping = {
        "__TAG__": tag,
        "__VERSION__": version,
        "__SHA256_DARWIN_ARM64__": sha256_of(dmg_path),
    }
    cask = TEMPLATE.read_text()
    for token, value in mapping.items():
        cask = cask.replace(token, value)

    leftovers = re.findall(r"__[A-Z0-9_]+__", cask)
    if leftovers:
        raise SystemExit(f"::error:: unreplaced tokens: {', '.join(sorted(set(leftovers)))}")
    return cask


def main() -> None:
    parser = argparse.ArgumentParser(description="Update Homebrew cask for san-desktop")
    parser.add_argument("--version", required=True, help="release tag, e.g. v1.26.0")
    parser.add_argument("--dmg", required=True, help="path to San-darwin-arm64.dmg")
    parser.add_argument("--out", help="output cask path")
    parser.add_argument("--dry-run", action="store_true", help="print to stdout")
    args = parser.parse_args()

    cask = generate_cask(args.version, Path(args.dmg))
    if args.dry_run:
        print(cask)
        return
    if args.out:
        out = Path(args.out)
        out.parent.mkdir(parents=True, exist_ok=True)
        out.write_text(cask)
        print(f"wrote {args.out}")
        return
    parser.error("one of --out or --dry-run is required")


if __name__ == "__main__":
    main()
