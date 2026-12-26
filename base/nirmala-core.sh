pkgname=nirmala-core
pkgver=0.9
pkgrel=51
pkgdesc="Nirmala system programs, init and login"
depends="nirmala-libc"
source="dist/nirmala-core-0.9-r51.tar.gz"
sha256="7e2a6a21440b4746cdb04317143d2f7d324f241515e72ed2906390b1923b392b"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
