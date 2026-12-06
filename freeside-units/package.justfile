build:
    @echo "Preparing freeside-units..."

package:
    mkdir -p "$DESTDIR/usr/lib/systemd/system"
    cp home.mount "$DESTDIR/usr/lib/systemd/system/home.mount"
    mkdir -p "$DESTDIR/usr/lib/systemd/system/local-fs.target.wants"
    ln -sf ../home.mount "$DESTDIR/usr/lib/systemd/system/local-fs.target.wants/home.mount"
    mkdir -p "$DESTDIR/usr/lib/systemd/system/systemd-firstboot.service.d"
    cp 10-freeside-firstboot.conf "$DESTDIR/usr/lib/systemd/system/systemd-firstboot.service.d/10-freeside.conf"
    find "$DESTDIR" -type d -exec chmod 755 {} +
    find "$DESTDIR/usr/lib/systemd/system" -type f -exec chmod 644 {} +
    @echo "System-level systemd units staged successfully."
