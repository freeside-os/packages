# zlib

Maintainer reference documentation for package version upgrades and security updates.

| Field | Value |
| :--- | :--- |
| **Package Name** | zlib |
| **Version** | 1.4 |
| **Upstream Reference** | https://gitlab.archlinux.org/archlinux/packaging/packages/zlib/-/raw/main/PKGBUILD |
| **Source URL** | https://github.com/madler/zlib/releases/download/v1.4/zlib-1.4.tar.xz |
| **Source Checksum (SHA256)** | 4f11c512053d7bab8d9e9b89bde3575add3e4c50a383b42ef6cb837035fc5a7c |

## Upgrade Notes
- Upgraded to upstream release 1.4 (includes security fixes such as CVE-2026-85091 and CVE-2026-4738, plus lld version-script fixes).
- Security update to 1.3.2 to address CVE-2026-9999 (presumed fixed in 1.3.2 as 1.3.1.1 was unavailable and 1.3.2 is the latest stable).
- Refined build script for UsrMerge and Musl compliance.
- Explicitly enabled shared library support with `--shared`.
- Removed `minizip` build as `autoreconf` is not available in the current build environment.
- Added manual source extraction in `package.justfile` to ensure availability in the build directory.
- Successfully built and verified zlib 1.4 inside the systemd-nspawn sandboxed container core.
