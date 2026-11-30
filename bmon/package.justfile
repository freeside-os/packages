set shell := ["/bin/bash", "-cu"]

build:
    #!/usr/bin/env bash
    set -euo pipefail

    tar xf confuse-3.3.tar.xz
    tar xf libnl-3.11.0.tar.gz
    tar xf "${PKG_NAME}-${PKG_VERSION}.tar.gz"

    # Build libconfuse
    (cd confuse-3.3 && ./configure --prefix=/usr --disable-shared --enable-static --disable-examples && make -j"$(nproc)")

    # Build libnl
    (cd libnl-3.11.0 && ./configure --prefix=/usr --sysconfdir=/etc --disable-shared --enable-static && make -j"$(nproc)")

    # Build bmon (v5.0 release tarball omits pre-generated configure and sandbox lacks autotools)
    cd "${PKG_NAME}-${PKG_VERSION}"
    cat <<EOF > include/bmon/defs.h
    #define PACKAGE "${PKG_NAME}"
    #define PACKAGE_NAME "${PKG_NAME}"
    #define PACKAGE_VERSION "${PKG_VERSION}"
    #define PACKAGE_STRING "${PKG_NAME} ${PKG_VERSION}"
    #define VERSION "${PKG_VERSION}"
    #define STDC_HEADERS 1
    #define RETSIGTYPE void
    #define SYS_LINUX "1"
    #define HAVE_SYS_TIME_H 1
    #define HAVE_DIRENT_H 1
    #define HAVE_GETOPT_H 1
    #define HAVE_NCURSES_H 1
    #define HAVE_CURSES_H 1
    #define HAVE_SYS_UTSNAME_H 1
    #define HAVE_FCNTL_H 1
    #define HAVE_NETDB_H 1
    #define HAVE_NETINET_IN_H 1
    #define HAVE_SYS_PARAM_H 1
    #define HAVE_SYS_SOCKET_H 1
    #define HAVE_STRING_H 1
    #define HAVE_STRINGS_H 1
    #define HAVE_UNISTD_H 1
    #define HAVE_STDLIB_H 1
    #define HAVE_STDINT_H 1
    #define HAVE_INTTYPES_H 1
    #define HAVE_SYS_TYPES_H 1
    #define HAVE_WORKING_VFORK 1
    #define HAVE_SUSECONDS_T 1
    #define HAVE_ATEXIT 1
    #define HAVE_CLOCK_GETTIME 1
    #define HAVE_MEMSET 1
    #define HAVE_POW 1
    #define HAVE_SOCKET 1
    #define HAVE_STRCASECMP 1
    #define HAVE_STRCHR 1
    #define HAVE_STRDUP 1
    #define HAVE_STRERROR 1
    #define HAVE_STRNCASECMP 1
    #define HAVE_STRSTR 1
    #define HAVE_STRTOL 1
    #define HAVE_UNAME 1
    #define HAVE_CURSES 1
    #define HAVE_CURSES_ENHANCED 1
    #define HAVE_CURSES_COLOR 1
    #define HAVE_CURSES_OBSOLETE 1
    #define HAVE_NCURSESW 1
    #define HAVE_NCURSES "1"
    #define HAVE_REDRAWWIN "1"
    #define HAVE_USE_DEFAULT_COLORS "1"
    EOF

    CURSES_CFLAGS="$(pkg-config --cflags ncurses)"
    CURSES_LIBS="$(pkg-config --libs ncurses)"
    ${CC:-cc} ${CFLAGS:-} -O2 -Wall \
        -Iinclude \
        -DSYSCONFDIR=\"/etc\" \
        -D_GNU_SOURCE \
        ${CURSES_CFLAGS} \
        -I../confuse-3.3/src \
        -I../libnl-3.11.0/include \
        src/utils.c src/unit.c src/conf.c src/input.c src/output.c \
        src/group.c src/element.c src/attr.c src/element_cfg.c \
        src/history.c src/graph.c src/bmon.c src/module.c \
        src/in_netlink.c src/in_null.c src/in_dummy.c src/in_proc.c src/in_sysctl.c \
        src/out_null.c src/out_format.c src/out_ascii.c src/out_json.c src/out_curses.c \
        -o src/bmon \
        ${LDFLAGS:-} \
        ${CURSES_LIBS} \
        -L../confuse-3.3/src/.libs -lconfuse \
        -L../libnl-3.11.0/lib/.libs -lnl-route-3 -lnl-3 \
        -lm

package:
    install -Dm755 ${PKG_NAME}-${PKG_VERSION}/src/bmon ${DESTDIR}/usr/bin/bmon
    install -Dm644 ${PKG_NAME}-${PKG_VERSION}/man/bmon.8 ${DESTDIR}/usr/share/man/man8/bmon.8
    install -Dm644 ${PKG_NAME}-${PKG_VERSION}/examples/bmon.conf ${DESTDIR}/usr/share/doc/${PKG_NAME}/examples/bmon.conf
