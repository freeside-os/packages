build:
    @echo "freeside-installer uses pre-built freeside-install zipapp and unit file"

package:
    mkdir -p "$DESTDIR/usr/bin" \
             "$DESTDIR/usr/lib/systemd/system/multi-user.target.wants"
    cp freeside-install "$DESTDIR/usr/bin/freeside-install"
    chmod 755 "$DESTDIR/usr/bin/freeside-install"
    cp freeside-post-install.service "$DESTDIR/usr/lib/systemd/system/freeside-post-install.service"
    chmod 644 "$DESTDIR/usr/lib/systemd/system/freeside-post-install.service"
    ln -sf ../freeside-post-install.service "$DESTDIR/usr/lib/systemd/system/multi-user.target.wants/freeside-post-install.service"
