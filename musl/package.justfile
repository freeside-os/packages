build:
    tar -xf $PKG_NAME-$PKG_VERSION.tar.gz
    cd $PKG_NAME-$PKG_VERSION && ./configure $CONFIGURE_ARGS && make -j$(nproc)

package:
    cd $PKG_NAME-$PKG_VERSION && make DESTDIR="$DESTDIR" install
    # libxcrypt provides usr/include/crypt.h; drop musl's copy to avoid package file conflicts
    rm -f "$DESTDIR/usr/include/crypt.h"
    # Use relative path; absolute paths fail to resolve during switch_root namespace transition
    rm -f "$DESTDIR/usr/lib/ld-musl-x86_64.so.1"
    ln -sf libc.so "$DESTDIR/usr/lib/ld-musl-x86_64.so.1"
    # Enforce strict permissions compliance
    find "$DESTDIR" -type d -exec chmod 755 {} +
    find "$DESTDIR/usr/lib" -name "*.so*" -exec chmod 755 {} + || true
    find "$DESTDIR/usr/lib" -name "*.a" -exec chmod 644 {} + || true
    find "$DESTDIR/usr/include" -type f -exec chmod 644 {} + || true
    if [ -d "$DESTDIR/usr/bin" ]; then find "$DESTDIR/usr/bin" -type f -exec chmod 755 {} +; fi
