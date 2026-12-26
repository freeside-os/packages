build:
    #!/usr/bin/env bash
    set -euo pipefail
    tar -xf "$PKG_NAME-$PKG_VERSION.tar.gz"
    mkdir -p compat-lib compat-bin
    ln -sf /usr/lib/libunwind.so.1 compat-lib/libgcc_s.so
    # Freeside's LLVM/clang installs compiler-rt and CRT objects under x86_64-freeside-linux-musl,
    # while Rust's cc/cmake crates pass --target=x86_64-unknown-linux-musl.
    for pair in "cc:clang" "c++:clang++"; do
        name="${pair%%:*}"
        real="${pair##*:}"
        cat > "compat-bin/$name" <<EOF
    #!/usr/bin/env bash
    args=()
    for arg in "\$@"; do
        case "\$arg" in
            --target=x86_64-unknown-linux-musl)
                args+=("--target=x86_64-freeside-linux-musl")
                ;;
            x86_64-unknown-linux-musl)
                args+=("x86_64-freeside-linux-musl")
                ;;
            *)
                args+=("\$arg")
                ;;
        esac
    done
    exec "/usr/bin/$real" "\${args[@]}"
    EOF
        chmod +x "compat-bin/$name"
    done
    COMPAT_LIB="$PWD/compat-lib"
    COMPAT_BIN="$PWD/compat-bin"
    cd "$PKG_NAME-$PKG_VERSION"
    # straylight exports DESTDIR for the package stage; unset it during build so
    # cmake --install inside build.rs (e.g. libz-ng-sys) writes to OUT_DIR/lib.
    unset DESTDIR
    # Limit parallelism and opt-level to avoid OOM SIGKILL when compiling mise (lib).
    PATH="$COMPAT_BIN:$PATH" \
    CC="$COMPAT_BIN/cc" \
    CXX="$COMPAT_BIN/c++" \
    CC_x86_64_unknown_linux_musl="$COMPAT_BIN/cc" \
    CXX_x86_64_unknown_linux_musl="$COMPAT_BIN/c++" \
    RUSTFLAGS="-L native=$COMPAT_LIB" \
    cargo build --release --no-default-features --features "native-tls,vfox/vendored-lua"

package:
    install -Dm755 "$PKG_NAME-$PKG_VERSION/target/release/$PKG_NAME" "$DESTDIR/usr/bin/$PKG_NAME"
    install -Dm644 "$PKG_NAME-$PKG_VERSION/LICENSE" "$DESTDIR/usr/share/licenses/$PKG_NAME/LICENSE"
    install -Dm644 "$PKG_NAME-$PKG_VERSION/man/man1/$PKG_NAME.1" "$DESTDIR/usr/share/man/man1/$PKG_NAME.1"
    install -Dm644 "$PKG_NAME-$PKG_VERSION/completions/$PKG_NAME.bash" "$DESTDIR/usr/share/bash-completion/completions/$PKG_NAME"
    install -Dm644 "$PKG_NAME-$PKG_VERSION/completions/$PKG_NAME.fish" "$DESTDIR/usr/share/fish/vendor_completions.d/$PKG_NAME.fish"
    install -Dm644 "$PKG_NAME-$PKG_VERSION/completions/_$PKG_NAME" "$DESTDIR/usr/share/zsh/site-functions/_$PKG_NAME"
    find "$DESTDIR" -type d -exec chmod 755 {} +
    find "$DESTDIR/usr/bin" -type f -exec chmod 755 {} +
