pkgname=nirmala-core
pkgver=0.9
pkgrel=49
pkgdesc="Nirmala system programs, init and login"
depends="nirmala-libc"
source="dist/nirmala-core-0.9-r49.tar.gz"
sha256="ddfd4d50517d2769d13e9177f68a4c0ffcf46716b5b9b08449f422d24b699262"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
