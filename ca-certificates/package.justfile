build:
    echo "No compilation required — certificate bundle is pre-built."

package:
    mkdir -p "$DESTDIR/usr/share/ca-certificates"
    mkdir -p "$DESTDIR/etc/ssl/certs"
    cp "cacert-$(printf '%s' "$PKG_VERSION" | tr '.' '-').pem" "$DESTDIR/usr/share/ca-certificates/ca-certificates.crt"
    ln -sf /usr/share/ca-certificates/ca-certificates.crt "$DESTDIR/etc/ssl/certs/ca-certificates.crt"
    ln -sf certs/ca-certificates.crt "$DESTDIR/etc/ssl/cert.pem"
    chmod 644 "$DESTDIR/usr/share/ca-certificates/ca-certificates.crt"
    find "$DESTDIR" -type d -exec chmod 755 {} +
