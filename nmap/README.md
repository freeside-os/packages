# nmap

Nmap is a utility for network exploration and security auditing.

| Detail | Value |
| ------ | ----- |
| Name | nmap |
| Version | 7.993 |
| Source URL | https://nmap.org/dist/nmap-7.993.tar.bz2 |
| Checksum (SHA-256) | 270e55f04915bfcecb5db8feb959d4c5ba86a48c094520a4f1c07571e1c79c59 |

## Upgrade Notes

- **Aclocal and Autotools timestamp issues**: Avoided rebuilding autotools/aclocal.m4 files in included libraries (like libpcre) by touching generated files in dependency order (`aclocal.m4`, `configure`, `config.h.in`, `Makefile.in`) after source extraction.
- **Strict install command flags**: Overrode `INSTALL="/usr/bin/install"` during `./configure` and `make install` to avoid redundant `-c` flags (`-c -c`), which are rejected by stricter install implementations (such as rust/uutils-coreutils based `install`).
- **Python dependency removal**: Configured with `--without-zenmap` and `--without-ndiff` to completely omit Python-based tooling dependencies.
- **Included Libraries**: Used included options for standard helper dependencies (`libpcap`, `libpcre`, `libdnet`, `liblua`, `libssh2`, `liblinear`) for standalone, self-contained building on Musl.
