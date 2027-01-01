pkgname=nirmala-core
pkgver=0.1
pkgrel=73
pkgdesc="Nirmala system programs, init and login"
depends="nirmala-libc"
source="dist/nirmala-core-0.1-r73.tar.gz"
sha256="30b2d3a9cc3f44bbd871e21733c5759340fbcfa087982000ecb34b87ffd863ca"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
