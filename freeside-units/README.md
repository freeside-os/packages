# freeside-units

System-level systemd units, network configuration, and stateless `/etc` defaults for Freeside OS (installed on the real rootfs, excluded from `base-initramfs`).

| Field | Value |
| :--- | :--- |
| **Package Name** | freeside-units |
| **Version** | 1.1.0 |
| **Group** | system |
| **Units & Configs** | `home.mount`, `systemd-firstboot.service.d/10-freeside.conf`, `systemd-networkd-wait-online.service.d/10-any.conf`, `89-ethernet.network`, `/usr/share/freeside/etc/resolv.conf` |
| **Enabled Services** | `systemd-networkd` (+ sockets, `systemd-network-generator`, `systemd-networkd-wait-online`), `systemd-resolved` (+ sockets), `systemd-timesyncd`, and `dbus-org.freedesktop.{network1,resolve1,timesync1}.service` aliases |
