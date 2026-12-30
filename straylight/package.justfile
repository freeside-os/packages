build:
    tar -xf "$PKG_NAME-$PKG_VERSION.tar.gz"
    mkdir -p compat-lib && ln -sf /usr/lib/libunwind.so.1 compat-lib/libgcc_s.so
    COMPAT_LIB="$PWD/compat-lib"; cd "$PKG_NAME" && RUSTFLAGS="-L native=$COMPAT_LIB" cargo build --release --bins

package:
    mkdir -p "$DESTDIR/usr/bin" \
             "$DESTDIR/usr/libexec" \
             "$DESTDIR/usr/lib/freeside" \
             "$DESTDIR/usr/lib/freeside/keys/default" \
             "$DESTDIR/usr/share/freeside/etc/freeside" \
             "$DESTDIR/usr/lib/systemd/system/sockets.target.wants" \
             "$DESTDIR/usr/lib/systemd/system/multi-user.target.wants" \
             "$DESTDIR/usr/lib/systemd/system/timers.target.wants" \
             "$DESTDIR/usr/share/polkit-1/actions" \
             "$DESTDIR/usr/share/polkit-1/rules.d"
    cp "$PKG_NAME/target/release/straylight" "$DESTDIR/usr/bin/straylight"
    cp "$PKG_NAME/target/release/straylight-registry" "$DESTDIR/usr/bin/straylight-registry"
    cp "$PKG_NAME/target/release/straylightd" "$DESTDIR/usr/libexec/straylightd"
    cp "$PKG_NAME/repos.toml" "$DESTDIR/usr/share/freeside/etc/freeside/repos.toml"
    cp "$PKG_NAME/straylight.toml" "$DESTDIR/usr/share/freeside/etc/freeside/straylight.toml"
    cp "$PKG_NAME/systemd/straylightd.socket" "$DESTDIR/usr/lib/systemd/system/straylightd.socket"
    cp "$PKG_NAME/systemd/straylightd.service" "$DESTDIR/usr/lib/systemd/system/straylightd.service"
    cp "$PKG_NAME/systemd/straylight-recover.service" "$DESTDIR/usr/lib/systemd/system/straylight-recover.service"
    cp "$PKG_NAME/systemd/straylight-check.service" "$DESTDIR/usr/lib/systemd/system/straylight-check.service"
    cp "$PKG_NAME/systemd/straylight-check.timer" "$DESTDIR/usr/lib/systemd/system/straylight-check.timer"
    ln -sf ../straylightd.socket "$DESTDIR/usr/lib/systemd/system/sockets.target.wants/straylightd.socket"
    ln -sf ../straylight-recover.service "$DESTDIR/usr/lib/systemd/system/multi-user.target.wants/straylight-recover.service"
    ln -sf ../straylight-check.timer "$DESTDIR/usr/lib/systemd/system/timers.target.wants/straylight-check.timer"
    cp "$PKG_NAME/polkit/org.freeside.straylight.policy" "$DESTDIR/usr/share/polkit-1/actions/org.freeside.straylight.policy"
    cp "$PKG_NAME/polkit/10-straylight.rules" "$DESTDIR/usr/share/polkit-1/rules.d/10-straylight.rules"
    find "$DESTDIR" -type d -exec chmod 755 {} +
    chmod 755 "$DESTDIR/usr/bin/straylight" "$DESTDIR/usr/bin/straylight-registry" "$DESTDIR/usr/libexec/straylightd"
    chmod 644 "$DESTDIR/usr/share/freeside/etc/freeside/repos.toml" \
              "$DESTDIR/usr/share/freeside/etc/freeside/straylight.toml" \
              "$DESTDIR/usr/lib/systemd/system/straylightd.socket" \
              "$DESTDIR/usr/lib/systemd/system/straylightd.service" \
              "$DESTDIR/usr/lib/systemd/system/straylight-recover.service" \
              "$DESTDIR/usr/lib/systemd/system/straylight-check.service" \
              "$DESTDIR/usr/lib/systemd/system/straylight-check.timer" \
              "$DESTDIR/usr/share/polkit-1/actions/org.freeside.straylight.policy" \
              "$DESTDIR/usr/share/polkit-1/rules.d/10-straylight.rules"
