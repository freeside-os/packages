build:
    @echo "freeside-installer uses pre-built freeside-install zipapp"

package:
    mkdir -p "$DESTDIR/usr/bin"
    cp freeside-install "$DESTDIR/usr/bin/freeside-install"
    chmod 755 "$DESTDIR/usr/bin/freeside-install"
