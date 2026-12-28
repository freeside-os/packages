# mise

Maintainer reference documentation for package version upgrades and security updates.

| Field | Value |
| :--- | :--- |
| **Package Name** | mise |
| **Version** | 2026.12.19 |
| **Upstream Reference** | https://github.com/jdx/mise |
| **Source URL** | https://github.com/jdx/mise/archive/v2026.12.19/mise-2026.12.19.tar.gz |
| **Source Checksum (SHA256)** | `6eab6f327c5e3ef0af8266291c7668edd90c7cdd01d492e371472b54f21abf97` |

## Upgrade Notes
- Builds with `--no-default-features --features "native-tls,vfox/vendored-lua"` since Freeside has no `lua51` package.
- Uses `compat-bin/{cc,c++}` wrappers to rewrite `--target=x86_64-unknown-linux-musl` to `--target=x86_64-freeside-linux-musl` for Freeside's LLVM/clang toolchain.
- Unsets `DESTDIR` during `cargo build` so `cmake --install` inside `build.rs` (e.g. `libz-ng-sys`) writes to `OUT_DIR/lib`.
- Sets `AWS_LC_SYS_NO_JITTER_ENTROPY = "1"`, `OPENSSL_NO_VENDOR = "true"`, and `ZSTD_SYS_USE_PKG_CONFIG = "1"` in `[build.environment]`.
- Sets `CARGO_BUILD_JOBS = "1"`, `CARGO_PROFILE_RELEASE_CODEGEN_UNITS = "16"`, and `CARGO_PROFILE_RELEASE_OPT_LEVEL = "2"` in `[build.environment]` to avoid OOM SIGKILL when compiling `mise` (lib) on memory-constrained hosts.
