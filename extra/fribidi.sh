pkgname=fribidi
pkgver=1.0.16
pkgrel=1
pkgdesc="Unicode bidirectional algorithm library (static)"
depends="devel"
source="https://github.com/fribidi/fribidi/releases/download/v1.0.16/fribidi-1.0.16.tar.xz"
sha256="1b1cde5b235d40479e91be2f0e88a309e3214c8ab470ec8a2744d82a5a9ea05c"

build() {
    cd "$srcdir/fribidi-1.0.16"
    printf '#define HAVE_STDLIB_H 1\n#define HAVE_STRING_H 1\n#define STDC_HEADERS 1\n#define HAVE_STRINGIZE 1\n' > config.h
    sed -e 's/@PACKAGE@/fribidi/' -e 's/@PACKAGE_NAME@/GNU FriBidi/' \
        -e 's/@PACKAGE_BUGREPORT@//' -e 's/@FRIBIDI_VERSION@/1.0.16/' \
        -e 's/@FRIBIDI_MAJOR_VERSION@/1/' -e 's/@FRIBIDI_MINOR_VERSION@/0/' \
        -e 's/@FRIBIDI_MICRO_VERSION@/16/' -e 's/@FRIBIDI_INTERFACE_VERSION@/4/g' \
        -e 's/@SIZEOF_INT@/4/' -e 's/@FRIBIDI_MSVC_BUILD_PLACEHOLDER@//' \
        lib/fribidi-config.h.in > lib/fribidi-config.h
    OBJS=
    for f in lib/*.c; do
        o=${f%.c}.o
        echo "  CC $f"
        cc -O2 -DHAVE_CONFIG_H -I. -Ilib -c "$f" -o "$o"
        OBJS="$OBJS $o"
    done
    rm -f libfribidi.a
    ar rcs libfribidi.a $OBJS
}

package() {
    cd "$srcdir/fribidi-1.0.16"
    mkdir -p "$pkgdir/usr/lib/pkgconfig" "$pkgdir/usr/include/fribidi"
    cp libfribidi.a "$pkgdir/usr/lib/"
    cp lib/fribidi*.h "$pkgdir/usr/include/fribidi/"
    printf 'Name: GNU FriBidi\nDescription: Unicode bidirectional algorithm\nVersion: 1.0.16\nLibs: -L/usr/lib -lfribidi\nCflags: -I/usr/include/fribidi\n' > "$pkgdir/usr/lib/pkgconfig/fribidi.pc"
}
