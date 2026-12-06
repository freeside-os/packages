build:
    @echo "Preparing freeside-units..."

package:
    mkdir -p "$DESTDIR/usr/lib/systemd/system"
    cp home.mount "$DESTDIR/usr/lib/systemd/system/home.mount"
    mkdir -p "$DESTDIR/usr/lib/systemd/system/local-fs.target.wants"
    ln -sf ../home.mount "$DESTDIR/usr/lib/systemd/system/local-fs.target.wants/home.mount"

    mkdir -p "$DESTDIR/usr/lib/systemd/system/systemd-firstboot.service.d"
    cp 10-freeside-firstboot.conf "$DESTDIR/usr/lib/systemd/system/systemd-firstboot.service.d/10-freeside.conf"

    mkdir -p "$DESTDIR/usr/lib/systemd/network"
    cp 89-ethernet.network "$DESTDIR/usr/lib/systemd/network/89-ethernet.network"

    mkdir -p "$DESTDIR/usr/lib/systemd/system/systemd-networkd-wait-online.service.d"
    cp 10-wait-online-any.conf "$DESTDIR/usr/lib/systemd/system/systemd-networkd-wait-online.service.d/10-any.conf"

    mkdir -p "$DESTDIR/usr/lib/systemd/system/multi-user.target.wants"
    mkdir -p "$DESTDIR/usr/lib/systemd/system/sysinit.target.wants"
    mkdir -p "$DESTDIR/usr/lib/systemd/system/sockets.target.wants"
    mkdir -p "$DESTDIR/usr/lib/systemd/system/network-online.target.wants"

    # systemd-networkd
    ln -sf ../systemd-networkd.service "$DESTDIR/usr/lib/systemd/system/multi-user.target.wants/systemd-networkd.service"
    ln -sf ../systemd-networkd.socket "$DESTDIR/usr/lib/systemd/system/sockets.target.wants/systemd-networkd.socket"
    ln -sf ../systemd-networkd-varlink.socket "$DESTDIR/usr/lib/systemd/system/sockets.target.wants/systemd-networkd-varlink.socket"
    ln -sf ../systemd-networkd-varlink-metrics.socket "$DESTDIR/usr/lib/systemd/system/sockets.target.wants/systemd-networkd-varlink-metrics.socket"
    ln -sf ../systemd-networkd-resolve-hook.socket "$DESTDIR/usr/lib/systemd/system/sockets.target.wants/systemd-networkd-resolve-hook.socket"
    ln -sf ../systemd-network-generator.service "$DESTDIR/usr/lib/systemd/system/sysinit.target.wants/systemd-network-generator.service"
    ln -sf ../systemd-networkd-wait-online.service "$DESTDIR/usr/lib/systemd/system/network-online.target.wants/systemd-networkd-wait-online.service"
    ln -sf systemd-networkd.service "$DESTDIR/usr/lib/systemd/system/dbus-org.freedesktop.network1.service"

    # systemd-resolved
    ln -sf ../systemd-resolved.service "$DESTDIR/usr/lib/systemd/system/sysinit.target.wants/systemd-resolved.service"
    ln -sf ../systemd-resolved-varlink.socket "$DESTDIR/usr/lib/systemd/system/sockets.target.wants/systemd-resolved-varlink.socket"
    ln -sf ../systemd-resolved-monitor.socket "$DESTDIR/usr/lib/systemd/system/sockets.target.wants/systemd-resolved-monitor.socket"
    ln -sf systemd-resolved.service "$DESTDIR/usr/lib/systemd/system/dbus-org.freedesktop.resolve1.service"

    # systemd-timesyncd
    ln -sf ../systemd-timesyncd.service "$DESTDIR/usr/lib/systemd/system/sysinit.target.wants/systemd-timesyncd.service"
    ln -sf systemd-timesyncd.service "$DESTDIR/usr/lib/systemd/system/dbus-org.freedesktop.timesync1.service"

    # Lower-layer /etc/resolv.conf symlink for musl + systemd-resolved
    mkdir -p "$DESTDIR/usr/share/freeside/etc"
    ln -sf ../run/systemd/resolve/stub-resolv.conf "$DESTDIR/usr/share/freeside/etc/resolv.conf"

    find "$DESTDIR" -type d -exec chmod 755 {} +
    find "$DESTDIR/usr/lib/systemd" -type f -exec chmod 644 {} +
    @echo "System-level systemd units staged successfully."
