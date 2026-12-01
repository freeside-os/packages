# pambase

Maintainer reference documentation for package version upgrades and security updates.

| Field | Value |
| :--- | :--- |
| **Package Name** | pambase |
| **Version** | 20260616-1 |
| **Upstream Reference** | Freeside OS (local PAM configs) |
| **Source URL** | `system-auth`, `system-login`, `other`, `system-local-login`, `system-remote-login`, `system-services` |
| **Source Checksum (SHA256)** | `9c19199617b752bb086d1f4f161e86aa636299fe26c5dfeb189852b2b25f8f56`<br>`0f06cbc63a4b95fd3f863561e2ff193f231d749f69ce23c57393234dbca6edfd`<br>`9a4fc88e659f8167b557bcad3d88c38c6f2219dd453d16e8cc4f6ceb6e7c87a2`<br>`005736b9bd650ff5e5d82a7e288853776d5bb8c90185d5774c07231c1e1c64a9`<br>`005736b9bd650ff5e5d82a7e288853776d5bb8c90185d5774c07231c1e1c64a9`<br>`1cb5b3ab255b16f839486e35667776c985e0fac31b58e348a71ebd7ce4156e05` |

## Upgrade Notes
<!-- Wintermute or maintainers will add valuable upgrade notes below -->
- Resolved dependency cycle (`pambase -> pam -> pambase`) by removing explicit `pam` dependency.
- Fixed `package.justfile` to include an empty `build:` target.
- Switched to Freeside-native local PAM configuration files (Linux-PAM 1.7.3 + musl + systemd with `pam_systemd.so`, without `pam_systemd_home.so`) installed into `/usr/lib/pam.d/` so configs survive the stateless `/etc` overlay.
