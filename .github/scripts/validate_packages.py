#!/usr/bin/env python3
"""Static validation for Freeside OS package manifests and recipes."""

from __future__ import annotations

import argparse
import hashlib
import os
import shutil
import subprocess
import sys
import tomllib
from pathlib import Path


# Generated PEX/zipapp binaries that are gitignored in this repository
GITIGNORED_LOCAL_SOURCES = {
    ("fstools", "fstools"),
    ("freeside-installer", "freeside-install"),
}


def compute_sha256(path: Path) -> str:
    """Return lowercase SHA256 hex digest for a file."""
    digest = hashlib.sha256()
    with path.open("rb") as f:
        for chunk in iter(lambda: f.read(65536), b""):
            digest.update(chunk)
    return digest.hexdigest()


def check_local_checksums(pkg_dir: Path, manifest: dict) -> list[str]:
    """Verify SHA256 checksums for all local file [[sources]] entries."""
    errors: list[str] = []
    for idx, src in enumerate(manifest.get("sources", [])):
        if not isinstance(src, dict) or "file" not in src:
            continue
        rel_file = src["file"]
        file_path = pkg_dir / rel_file
        if not file_path.is_file():
            if (pkg_dir.name, rel_file) in GITIGNORED_LOCAL_SOURCES:
                continue
            errors.append(f"sources[{idx}]: local file '{rel_file}' is missing.")
            continue
        expected = str(src.get("checksum", {}).get("value", "")).lower()
        actual = compute_sha256(file_path).lower()
        if actual != expected:
            errors.append(
                f"sources[{idx}]: SHA256 mismatch for '{rel_file}' "
                f"(expected {expected}, got {actual})."
            )
    return errors


def check_justfile(
    pkg_name: str,
    pkg_dir: Path,
    version: str,
    just_bin: str | None,
    require_just: bool,
) -> list[str]:
    """Validate package.justfile syntax, DESTDIR usage, and hardcoded versions."""
    errors: list[str] = []
    justfile = pkg_dir / "package.justfile"
    if not justfile.is_file():
        return [f"Missing package.justfile in '{pkg_name}'."]

    content = justfile.read_text(encoding="utf-8")

    if "DESTDIR" not in content and "destdir" not in content:
        errors.append("package.justfile does not reference DESTDIR.")

    if len(version) >= 3:
        for line in content.splitlines():
            stripped = line.strip()
            if stripped.startswith("#"):
                continue
            if version in stripped:
                print(
                    f"::warning file={pkg_name}/package.justfile::"
                    f"Hardcoded version '{version}' detected; prefer $PKG_VERSION."
                )
                break

    if just_bin is None:
        if require_just:
            errors.append("just binary not found on PATH (--require-just).")
        else:
            print(f"  [warn] just not found on PATH; skipping syntax parse for {pkg_name}")
        return errors

    env = os.environ.copy()
    env.update(
        {
            "DESTDIR": "/tmp/freeside-destdir",
            "PKG_NAME": pkg_name,
            "PKG_VERSION": version,
            "PKG_DEPENDENCIES": "",
        }
    )
    proc = subprocess.run(
        [just_bin, "--justfile", str(justfile), "--summary"],
        env=env,
        capture_output=True,
        text=True,
        check=False,
    )
    if proc.returncode != 0:
        stderr = proc.stderr.strip() or proc.stdout.strip()
        errors.append(f"justfile parse failed: {stderr}")

    return errors


def validate_package(
    pkg_name: str, packages_dir: Path, just_bin: str | None, require_just: bool
) -> list[str]:
    """Run all strict static checks for a single package."""
    pkg_dir = packages_dir / pkg_name
    manifest_path = pkg_dir / "package.manifest"
    if not manifest_path.is_file():
        return [f"Missing package.manifest in '{pkg_name}'."]

    try:
        with manifest_path.open("rb") as f:
            manifest = tomllib.load(f)
    except (OSError, tomllib.TOMLDecodeError) as exc:
        return [f"Invalid TOML in package.manifest: {exc}"]

    version = str(manifest.get("package", {}).get("version", ""))
    errors: list[str] = []
    errors.extend(check_local_checksums(pkg_dir, manifest))
    errors.extend(check_justfile(pkg_name, pkg_dir, version, just_bin, require_just))
    return errors


def discover_packages(packages_dir: Path) -> list[str]:
    """Return sorted list of package directory names containing package.manifest."""
    return sorted(
        p.name
        for p in packages_dir.iterdir()
        if p.is_dir() and not p.name.startswith(".") and (p / "package.manifest").is_file()
    )


def main() -> int:
    parser = argparse.ArgumentParser(description="Static validator for Freeside packages.")
    parser.add_argument("--packages-dir", required=True, type=Path, help="Path to packages repo")
    group = parser.add_mutually_exclusive_group(required=True)
    group.add_argument("--all", action="store_true", help="Validate all packages")
    group.add_argument("--packages", nargs="*", default=[], help="Package names to validate")
    parser.add_argument(
        "--require-just",
        action="store_true",
        help="Fail if `just` is not installed on PATH",
    )
    args = parser.parse_args()

    packages_dir = args.packages_dir.resolve()
    targets = discover_packages(packages_dir) if args.all else list(dict.fromkeys(args.packages))

    if not targets:
        print("No packages to validate.")
        return 0

    just_bin = shutil.which("just")
    failed = 0
    for pkg_name in targets:
        errs = validate_package(pkg_name, packages_dir, just_bin, args.require_just)
        if errs:
            failed += 1
            print(f"✗ [{pkg_name}] Static validation failed:")
            for err in errs:
                print(f"  - {err}")
        else:
            print(f"✓ [{pkg_name}] Static validation passed.")

    if failed:
        print(f"\nStatic validation failed: {failed}/{len(targets)} package(s) failed.")
        return 1

    print(f"\nStatic validation passed: {len(targets)}/{len(targets)} package(s) valid.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
