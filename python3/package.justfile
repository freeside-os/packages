build:
    tar -xf Python-{{env_var("PKG_VERSION")}}.tar.xz
    cd Python-{{env_var("PKG_VERSION")}} && ./configure {{env_var("CONFIGURE_ARGS")}} && make -j$(nproc)

package:
    cd Python-{{env_var("PKG_VERSION")}} && make DESTDIR="{{env_var("DESTDIR")}}" install
    PIP_WHL="$(ls -1 "{{env_var("DESTDIR")}}"/usr/lib/python*/ensurepip/_bundled/pip-*.whl | head -n 1)" && \
    test -n "$PIP_WHL" && \
    LD_LIBRARY_PATH="{{env_var("DESTDIR")}}/usr/lib" PYTHONNOUSERSITE=1 PYTHONPATH="$PIP_WHL" \
        "{{env_var("DESTDIR")}}/usr/bin/python3" -m pip install \
        --ignore-installed --no-deps --no-index --no-cache-dir \
        --root="{{env_var("DESTDIR")}}" --prefix=/usr "$PIP_WHL" && \
    sed -i '1s|^#!.*|#!/usr/bin/python3|' "{{env_var("DESTDIR")}}"/usr/bin/pip*
    # Enforce strict permissions compliance (chmod 755 on directories and binaries)
    find "{{env_var("DESTDIR")}}" -type d -exec chmod 755 {} +
    if [ -d "{{env_var("DESTDIR")}}/usr/bin" ]; then find "{{env_var("DESTDIR")}}/usr/bin" -type f -exec chmod 755 {} +; fi
    if [ -d "{{env_var("DESTDIR")}}/usr/lib" ]; then find "{{env_var("DESTDIR")}}/usr/lib" -name "*.so*" -exec chmod 755 {} + || true; fi
    test -x "{{env_var("DESTDIR")}}/usr/bin/pip3"
    test -d "{{env_var("DESTDIR")}}"/usr/lib/python*/site-packages/pip
