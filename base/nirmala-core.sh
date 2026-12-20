pkgname=nirmala-core
pkgver=0.9
pkgrel=36
pkgdesc="Nirmala system programs, init and login"
depends="nirmala-libc"
source="dist/nirmala-core-0.9-r36.tar.gz"
sha256="02d8b778efb828d138d6560d07373244e6db3902f22ae99b321be01d7edb77a1"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
