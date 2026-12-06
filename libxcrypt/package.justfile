# libxcrypt package build recipe

prepare:
    tar -xf "$PKG_NAME-$PKG_VERSION.tar.xz" --strip-components=1

build: prepare
    ./configure $CONFIGURE_ARGS
    make -j$(nproc)

package destdir=env_var("DESTDIR"):
    make DESTDIR="{{destdir}}" install
    find "{{destdir}}" -type d -exec chmod 755 {} +
    if [ -d "{{destdir}}/usr/lib" ]; then find "{{destdir}}/usr/lib" -name "*.so*" -exec chmod 755 {} + || true; fi
    if [ -d "{{destdir}}/usr/include" ]; then find "{{destdir}}/usr/include" -name "*.h" -exec chmod 644 {} + || true; fi
