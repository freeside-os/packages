build:
    tar -xf $PKG_VERSION.tar.gz
    mkdir -p compat-lib && ln -sf /usr/lib/libunwind.so.1 compat-lib/libgcc_s.so
    COMPAT_LIB="$PWD/compat-lib"; cd shadow-$PKG_VERSION && RUSTFLAGS="-L native=$COMPAT_LIB -C target-feature=-crt-static" make build

package:
    COMPAT_LIB="$PWD/compat-lib"; cd shadow-$PKG_VERSION && RUSTFLAGS="-L native=$COMPAT_LIB -C target-feature=-crt-static" make install DESTDIR="$DESTDIR" PREFIX="/usr" BINDIR="/usr/bin" SBINDIR="/usr/bin"
    if [ -d "$DESTDIR/usr/sbin" ]; then \
        mkdir -p "$DESTDIR/usr/bin"; \
        mv "$DESTDIR/usr/sbin"/* "$DESTDIR/usr/bin/"; \
        rmdir "$DESTDIR/usr/sbin"; \
    fi
    rm -f "$DESTDIR/usr/bin/login"
    find "$DESTDIR" -type d -exec chmod 755 {} +
    if [ -d "$DESTDIR/usr/bin" ]; then \
        find "$DESTDIR/usr/bin" -type f -exec chmod 755 {} +; \
    fi
    install -Dm644 login.pam "$DESTDIR/usr/lib/pam.d/login"
