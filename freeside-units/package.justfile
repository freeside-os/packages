build:
    @echo "Preparing freeside-units..."

package:
    mkdir -p "$DESTDIR/usr/lib/systemd/system"
    cp var.mount "$DESTDIR/usr/lib/systemd/system/var.mount"
    cp home.mount "$DESTDIR/usr/lib/systemd/system/home.mount"
    cp etc.mount "$DESTDIR/usr/lib/systemd/system/etc.mount"
    mkdir -p "$DESTDIR/usr/lib/systemd/system/local-fs.target.wants"
    ln -sf ../var.mount "$DESTDIR/usr/lib/systemd/system/local-fs.target.wants/var.mount"
    ln -sf ../home.mount "$DESTDIR/usr/lib/systemd/system/local-fs.target.wants/home.mount"
    ln -sf ../etc.mount "$DESTDIR/usr/lib/systemd/system/local-fs.target.wants/etc.mount"
    find "$DESTDIR" -type d -exec chmod 755 {} +
    find "$DESTDIR/usr/lib/systemd/system" -type f -exec chmod 644 {} +
    @echo "System-level systemd units staged successfully."
