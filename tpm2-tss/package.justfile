build:
    tar xzf "$PKG_NAME-$PKG_VERSION.tar.gz"
    mkdir -p dummy-bin
    echo '#!/bin/sh' > dummy-bin/groupadd
    echo 'exit 0' >> dummy-bin/groupadd
    echo '#!/bin/sh' > dummy-bin/useradd
    echo 'exit 0' >> dummy-bin/useradd
    chmod +x dummy-bin/*
    
    cd "$PKG_NAME-$PKG_VERSION" && PATH="$PWD/../dummy-bin:$PATH" ./configure \
                --prefix=/usr \
                --sbindir=/usr/bin \
                --libdir=/usr/lib \
                --sysconfdir=/etc \
                --localstatedir=/var \
                --with-runstatedir=/run \
                --with-sysusersdir=/usr/lib/sysusers.d \
                --with-tmpfilesdir=/usr/lib/tmpfiles.d \
                --with-udevrulesprefix=60- \
                --disable-tcti-libtpms \
                --disable-tcti-spi-ltt2go \
                --disable-tcti-spi-ftdi \
                --disable-tcti-i2c-ftdi \
                --disable-defaultflags \
                --disable-weakcrypto
    cd "$PKG_NAME-$PKG_VERSION" && PATH="$PWD/../dummy-bin:$PATH" make

package:
    cd "$PKG_NAME-$PKG_VERSION" && make DESTDIR="$DESTDIR" install
    # /run is an ephemeral tmpfs mounted at boot; runtime dirs are created via /usr/lib/tmpfiles.d
    rm -rf "$DESTDIR/run"
    cd "$PKG_NAME-$PKG_VERSION" && install -Dm644 LICENSE -t "$DESTDIR/usr/share/licenses/$PKG_NAME"
    find "$DESTDIR" -type d -exec chmod 755 {} +
    [ -d "$DESTDIR/usr/bin" ] && find "$DESTDIR/usr/bin" -type f -exec chmod 755 {} + || true
    [ -d "$DESTDIR/usr/sbin" ] && find "$DESTDIR/usr/sbin" -type f -exec chmod 755 {} + || true
    [ -d "$DESTDIR/usr/libexec" ] && find "$DESTDIR/usr/libexec" -type f -exec chmod 755 {} + || true
    find "$DESTDIR" -type f -name "*.so*" -exec chmod 755 {} + || true
