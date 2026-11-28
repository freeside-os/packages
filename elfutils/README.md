# elfutils

Maintainer reference documentation for package version upgrades and security updates.

| Field | Value |
| :--- | :--- |
| **Package Name** | elfutils |
| **Version** | 0.197 |
| **Upstream Reference** | https://gitlab.archlinux.org/archlinux/packaging/packages/elfutils/-/raw/main/PKGBUILD |
| **Source URL** | https://sourceware.org/elfutils/ftp/0.197/elfutils-0.197.tar.bz2 |
| **Source Checksum (SHA256)** | `1fdf525f22dcf796d99a99ba3ea00a1f7b1ae5421bc62e8443a708920b99b904` |

## Upgrade Notes
<!-- Wintermute or maintainers will add valuable upgrade notes below -->
- Upgraded from `0.195` to `0.197` using the upstream sourceware release tarball.
- Requires `musl-fts` and `musl-obstack` installed in the build sandbox (`build/fstools`).
