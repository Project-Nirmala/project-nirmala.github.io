pkgname=nirmala-core
pkgver=0.9
pkgrel=36
pkgdesc="Nirmala system programs, init and login"
depends="nirmala-libc"
source="dist/nirmala-core-0.9-r36.tar.gz"
sha256="d5f54d14bdcb23809ab4bd0a65dfb9ffa923c25a889d0b6d8048f5f8e8167f99"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
