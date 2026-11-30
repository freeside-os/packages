set shell := ["/bin/bash", "-cu"]

build:
    #!/usr/bin/env bash
    set -euo pipefail

    tar -xf "${PKG_VERSION}.tar.gz"
    cd "${PKG_NAME}-${PKG_VERSION}"

    cat <<'EOF' > config.h
    #define _GNU_SOURCE 1
    #define STDC_HEADERS 1
    #define HAVE_LIMITS_H 1
    #define HAVE_MALLOC_H 1
    #define HAVE_UNISTD_H 1
    #define HAVE_LIBINTL_H 1
    #define HAVE_GCC_ATTRIBUTE 1
    #define HAVE_ALLOCA_H 1
    #define HAVE_ALLOCA 1
    #define HAVE_VPRINTF 1
    #define HAVE_STRERROR 1
    #define HAVE_MEMPCPY 1
    #define HAVE_STRNDUP 1
    #define HAVE_STRCHRNUL 1
    #define HAVE_PUTC_UNLOCKED 1
    #define HAVE_FLOCKFILE 1
    #define HAVE_FPUTS_UNLOCKED 1
    #define HAVE_FWRITE_UNLOCKED 1
    #define HAVE_STRDUP 1
    #define HAVE_ASPRINTF 1
    #define HAVE_DECL_PROGRAM_INVOCATION_NAME 1
    #define HAVE_DECL_PROGRAM_INVOCATION_SHORT_NAME 1
    EOF

    srcs=(
        argp-ba.c
        argp-eexst.c
        argp-fmtstream.c
        argp-help.c
        argp-parse.c
        argp-pv.c
        argp-pvh.c
    )

    for src in "${srcs[@]}"; do
        ${CC:-cc} ${CFLAGS:-} -g -O2 -fgnu89-inline -DHAVE_CONFIG_H -D_GNU_SOURCE -I. -c "$src"
    done

    ${AR:-ar} rcs libargp.a ./*.o

package:
    #!/usr/bin/env bash
    set -euo pipefail

    install -Dm644 "${PKG_NAME}-${PKG_VERSION}/libargp.a" "${DESTDIR}/usr/lib/libargp.a"
    install -Dm644 "${PKG_NAME}-${PKG_VERSION}/argp.h" "${DESTDIR}/usr/include/argp.h"
