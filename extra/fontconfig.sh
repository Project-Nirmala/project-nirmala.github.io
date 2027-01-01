pkgname=fontconfig
pkgver=2.14.2
pkgrel=1
pkgdesc="Font discovery and configuration library (static)"
depends="devel freetype expat"
source="https://www.freedesktop.org/software/fontconfig/release/fontconfig-2.14.2.tar.xz"
sha256="dba695b57bce15023d2ceedef82062c2b925e51f5d4cc4aef736cf13f60a468b"

build() {
    cd "$srcdir/fontconfig-2.14.2"

    meson setup build \
        --prefix=/usr \
        --libdir=lib \
        --sysconfdir=/etc \
        --default-library=static \
        --wrap-mode=nofallback \
        -Dtests=disabled \
        -Ddoc=disabled \
        -Dnls=disabled

    meson compile -C build
}

package() {
    cd "$srcdir/fontconfig-2.14.2"

    DESTDIR="$pkgdir" meson install -C build --no-rebuild
}
