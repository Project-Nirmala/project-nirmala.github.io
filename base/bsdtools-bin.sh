pkgname=bsdtools-bin
pkgver=0.9
pkgrel=49
pkgdesc="OpenBSD userland tools, including netcat"
depends="nirmala-libc"
source="dist/bsdtools-bin-0.9-r49.tar.gz"
sha256="ee0bd1745e07465d682d13c50e1122abf1bb8e48acebbd2d4dbc47be572268bb"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
