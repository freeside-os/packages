build:
    tar -xf $PKG_NAME-$PKG_VERSION.tar.gz
    cd $PKG_NAME-$PKG_VERSION && ./configure $CONFIGURE_ARGS && make -j$(nproc)

package:
    cd $PKG_NAME-$PKG_VERSION && make DESTDIR="$DESTDIR" install
    install -Dm644 /workspace/packages/$PKG_NAME/sshd.service "$DESTDIR/usr/lib/systemd/system/sshd.service"
    install -Dm644 /workspace/packages/$PKG_NAME/openssh.sysusers "$DESTDIR/usr/lib/sysusers.d/openssh.conf"
    install -Dm644 /workspace/packages/$PKG_NAME/openssh.tmpfiles "$DESTDIR/usr/lib/tmpfiles.d/openssh.conf"
    install -Dm644 /workspace/packages/$PKG_NAME/sshd.pam "$DESTDIR/usr/lib/pam.d/sshd"
    sed -i 's/^#UsePAM no/UsePAM yes/' "$DESTDIR/etc/ssh/sshd_config"
    find "$DESTDIR" -type d -exec chmod 755 {} +
    if [ -d "$DESTDIR/usr/lib" ]; then find "$DESTDIR/usr/lib" -name "*.so*" -exec chmod 755 {} + || true; fi
