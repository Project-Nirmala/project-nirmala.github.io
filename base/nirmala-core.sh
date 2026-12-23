pkgname=nirmala-core
pkgver=0.9
pkgrel=44
pkgdesc="Nirmala system programs, init and login"
depends="nirmala-libc"
source="dist/nirmala-core-0.9-r44.tar.gz"
sha256="c94caec43471a6854cbe2e6a7a799169f255e6f1487e1b7842c6b11e1f1a84b6"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
