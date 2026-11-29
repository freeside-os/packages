build:
    tar xzf "$PKG_NAME-$PKG_VERSION"-*.tar.gz
    cd "$PKG_NAME-$PKG_NAME-$PKG_VERSION"-* && \
    cmake -B build -G Ninja \
        -DCMAKE_INSTALL_PREFIX=/usr \
        -DCMAKE_INSTALL_LIBDIR=lib \
        -DBUILD_SHARED_LIBS=ON \
        -DENABLE_THREADING=ON \
        -DCMAKE_BUILD_TYPE=Release
    cd "$PKG_NAME-$PKG_NAME-$PKG_VERSION"-* && cmake --build build

package:
    cd "$PKG_NAME-$PKG_NAME-$PKG_VERSION"-* && DESTDIR="$DESTDIR" cmake --install build
    find "$DESTDIR" -type d -exec chmod 755 {} +
    find "$DESTDIR" -type f -name "*.so*" -exec chmod 755 {} + || true
