build:
    tar -xf "$PKG_NAME-$PKG_VERSION.tar.gz"
    mkdir -p compat-lib && ln -sf /usr/lib/libunwind.so.1 compat-lib/libgcc_s.so
    COMPAT_LIB="$PWD/compat-lib"; cd "$PKG_NAME" && RUSTFLAGS="-L native=$COMPAT_LIB" cargo build --release

package:
    mkdir -p "$DESTDIR/usr/bin"
    cp "$PKG_NAME"/target/release/"$PKG_NAME" "$DESTDIR/usr/bin/$PKG_NAME"
    find "$DESTDIR" -type d -exec chmod 755 {} +
    find "$DESTDIR/usr/bin" -type f -exec chmod 755 {} +
