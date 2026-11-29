build:
    tar -xf $PKG_VERSION.tar.gz
    mkdir -p compat-lib && ln -sf /usr/lib/libunwind.so.1 compat-lib/libgcc_s.so
    COMPAT_LIB="$PWD/compat-lib"; cd $PKG_NAME-$PKG_VERSION && RUSTFLAGS="-L native=$COMPAT_LIB" cargo build --release

package:
    mkdir -p "$DESTDIR/usr/bin"
    cp $PKG_NAME-$PKG_VERSION/target/release/just "$DESTDIR/usr/bin/just"
    find "$DESTDIR" -type d -exec chmod 755 {} +
    find "$DESTDIR/usr/bin" -type f -exec chmod 755 {} +
