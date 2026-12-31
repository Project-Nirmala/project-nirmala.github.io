pkgname=libintl
pkgver=1
pkgrel=1
pkgdesc="Pass-through gettext library (static)"
depends="devel"
source="dist/libintl-stub-1.tar.gz"
sha256="71b94a168bf0771f94f13c010233d2d8a1e3d61fa88f49da084363b9a19722b6"

build() {
    cd "$srcdir/libintl-stub"
    cc -O2 -c libintl.c -o libintl.o
    ar rcs libintl.a libintl.o
}

package() {
    cd "$srcdir/libintl-stub"
    mkdir -p "$pkgdir/usr/include" "$pkgdir/usr/lib"
    cp libintl.h "$pkgdir/usr/include/"
    cp libintl.a "$pkgdir/usr/lib/"
}
