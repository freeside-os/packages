build:

package:
    install -vDm 644 system-auth "$DESTDIR/usr/lib/pam.d/system-auth"
    install -vDm 644 system-login "$DESTDIR/usr/lib/pam.d/system-login"
    install -vDm 644 other "$DESTDIR/usr/lib/pam.d/other"
    install -vDm 644 system-local-login "$DESTDIR/usr/lib/pam.d/system-local-login"
    install -vDm 644 system-remote-login "$DESTDIR/usr/lib/pam.d/system-remote-login"
    install -vDm 644 system-services "$DESTDIR/usr/lib/pam.d/system-services"
    find "$DESTDIR" -type d -exec chmod 755 {} +
    find "$DESTDIR" -type f -exec chmod 644 {} +
