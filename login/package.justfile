set shell := ["bash", "-euo", "pipefail", "-c"]

extract:
    tar -xf util-linux-$PKG_VERSION.tar.xz

build: extract
    cd util-linux-$PKG_VERSION && ./configure \
        --prefix=/usr \
        --sbindir=/usr/bin \
        --libdir=/usr/lib \
        --sysconfdir=/etc \
        --localstatedir=/var \
        --disable-all-programs \
        --enable-login \
        --disable-static \
        --disable-bash-completion \
        --disable-use-tty-group \
        --disable-makeinstall-chown \
        --disable-makeinstall-setuid \
        --disable-liblastlog2 \
        --disable-nls \
        --without-systemd \
        --without-python
    make -C util-linux-$PKG_VERSION -j$(nproc) login

package:
    install -Dm755 util-linux-$PKG_VERSION/login "$DESTDIR/usr/bin/login"
    install -Dm644 login.pam "$DESTDIR/usr/lib/pam.d/login"
