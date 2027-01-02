pkgname=eve-data
pkgver=1.0
pkgrel=1
pkgdesc="Tango icons, MIME database and GTK defaults for Eve"
depends=""
source="dist/eve-data-1.0.tar.gz"
sha256="369bf4d7e6405b8d429d4c3278cbcce047a9ed7d4e1c88328b960e2a360187e1"

build() {
    :
}

package() {
    cp -R "$srcdir/eve-data-$pkgver/." "$pkgdir/"
}
