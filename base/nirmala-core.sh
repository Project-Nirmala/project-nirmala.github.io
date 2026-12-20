pkgname=nirmala-core
pkgver=0.9
pkgrel=36
pkgdesc="Nirmala system programs, init and login"
depends="nirmala-libc"
source="dist/nirmala-core-0.9-r36.tar.gz"
sha256="0d879bea9ff7d50c249117cb8b1a6ccb6abb62d13865acc429380545b2cbc661"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
