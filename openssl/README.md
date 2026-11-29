# openssl

Maintainer reference documentation for package version upgrades and security updates.

| Field | Value |
| :--- | :--- |
| **Package Name** | openssl |
| **Version** | 3.5.9 |
| **Source URL** | https://github.com/openssl/openssl/releases/download/openssl-3.5.9/openssl-3.5.9.tar.gz |
| **Source Checksum (SHA256)** | 603f5602e2eef00d77fbd429d34dcd5822bb301757a1bc9cdb24c670f1eb859a |

## Upgrade Notes
- Upgraded to OpenSSL 3.5.9 (3.5 LTS branch, EOL 2030-04-08).
- Initial recipe configuration for OpenSSL 3.3.1.
- Refined build script for UsrMerge and Musl compliance.
- Explicitly enabled shared library support and configured installation with standard paths.
- Enforced strict permissions on binaries and directories.
