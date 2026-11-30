build:
    tar xzf "$PKG_NAME-$PKG_VERSION.tar.gz"
    cd "$PKG_NAME-$PKG_VERSION" && ./configure \
                --prefix=/usr \
                --sbindir=/usr/bin \
                --libdir=/usr/lib \
                --sysconfdir=/etc \
                --localstatedir=/var \
                --disable-static
    cd "$PKG_NAME-$PKG_VERSION" && make

package:
    cd "$PKG_NAME-$PKG_VERSION" && make DESTDIR="$DESTDIR" install
    find "$DESTDIR" -type d -exec chmod 755 {} +
    [ -d "$DESTDIR/usr/bin" ] && find "$DESTDIR/usr/bin" -type f -exec chmod 755 {} + || true
    [ -d "$DESTDIR/usr/sbin" ] && find "$DESTDIR/usr/sbin" -type f -exec chmod 755 {} + || true
    [ -d "$DESTDIR/usr/libexec" ] && find "$DESTDIR/usr/libexec" -type f -exec chmod 755 {} + || true
    find "$DESTDIR" -type f -name "*.so*" -exec chmod 755 {} + || true
