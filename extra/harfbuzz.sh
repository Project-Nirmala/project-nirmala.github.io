pkgname=harfbuzz
pkgver=10.2.0
pkgrel=1
pkgdesc="OpenType text shaping library (static)"
depends="devel freetype"
source="https://github.com/harfbuzz/harfbuzz/releases/download/10.2.0/harfbuzz-10.2.0.tar.xz"
sha256="620e3468faec2ea8685d32c46a58469b850ef63040b3565cde05959825b48227"

build() {
    cd "$srcdir/harfbuzz-10.2.0"

    if [ -z "${CXX:-}" ]; then
        echo "harfbuzz: set CXX to a C++ compiler targeting Nirmala" >&2
        return 1
    fi

    CC=cc CXX="$CXX" meson setup build \
        --prefix=/usr \
        --libdir=lib \
        --default-library=static \
        --wrap-mode=nofallback \
        -Dtests=disabled \
        -Ddocs=disabled \
        -Dintrospection=disabled \
        -Dutilities=disabled \
        -Dglib=disabled \
        -Dgobject=disabled \
        -Dfreetype=enabled \
        -Dicu=disabled \
        -Dgraphite2=disabled

    meson compile -C build
}

package() {
    cd "$srcdir/harfbuzz-10.2.0"

    DESTDIR="$pkgdir" meson install -C build --no-rebuild
}
