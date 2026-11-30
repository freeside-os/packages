# bmon

Maintainer reference documentation for package version upgrades and security updates.

| Field | Value |
| :--- | :--- |
| **Package Name** | bmon |
| **Version** | 5.0 |
| **Upstream Reference** | https://github.com/Jafaral/bmon |
| **Source URL** | https://github.com/Jafaral/bmon/releases/download/v5.0/bmon-5.0.tar.gz |
| **Source Checksum (SHA256)** | 6016e41fdda9166b86b09a0ac601a0c453c3b35acdf904c97a8a555459ad73c0 |

## Upgrade Notes
- Upgraded to bmon 5.0 (upstream moved from `tgraf/bmon` to `Jafaral/bmon`).
- Upstream v5.0 release tarball omits a pre-generated `./configure` script and the sandbox does not ship `autoconf`/`automake`, so `package.justfile` generates `include/bmon/defs.h` and compiles `src/*.c` directly with `cc`.
- Statically bundles libconfuse 3.3 and libnl 3.11.0 to satisfy dependency requirements without adding global overhead.
- Added `bison` and `flex` as build dependencies.
- Enforced UsrMerge and strict destination/permission compliance.
