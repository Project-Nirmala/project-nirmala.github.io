pkgname=nirmala-core
pkgver=0.9
pkgrel=36
pkgdesc="Nirmala system programs, init and login"
depends="nirmala-libc"
source="dist/nirmala-core-0.9-r36.tar.gz"
sha256="d4d5a8c4cb560b4f7782b103e0f6e322737311abc60f0e40da54759a3c2b8a5b"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
