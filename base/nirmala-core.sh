pkgname=nirmala-core
pkgver=0.1
pkgrel=66
pkgdesc="Nirmala system programs, init and login"
depends="nirmala-libc"
source="dist/nirmala-core-0.1-r66.tar.gz"
sha256="8a9078082c0c3d8675735f60dead442ad148d8ca2923b8b67ebd18f157df294b"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
