pkgname=nirmala-core
pkgver=0.9
pkgrel=33
pkgdesc="Nirmala system programs, init and login"
depends="nirmala-libc"
source="dist/nirmala-core-0.9-r33.tar.gz"
sha256="7fd8b0026e77bc485b88b65386d64aa412116e9538f7415c115aa386a5d26a4b"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
