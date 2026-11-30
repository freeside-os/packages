# openssl

Maintainer reference documentation for package version upgrades and security updates.

| Field | Value |
| :--- | :--- |
| **Package Name** | openssl |
| **Version** | 4.1.0 |
| **Source URL** | https://github.com/openssl/openssl/releases/download/openssl-4.1.0/openssl-4.1.0.tar.gz |
| **Source Checksum (SHA256)** | 50c17baf54cb008f6ce42d50deb4b28050a1aad711636cabd4b241c7e90cc2fd |

## Upgrade Notes
- Upgraded to OpenSSL 4.1.0.
- Upgraded to OpenSSL 3.5.9 (3.5 LTS branch, EOL 2030-04-08).
- Initial recipe configuration for OpenSSL 3.3.1.
- Refined build script for UsrMerge and Musl compliance.
- Explicitly enabled shared library support and configured installation with standard paths.
- Enforced strict permissions on binaries and directories.
