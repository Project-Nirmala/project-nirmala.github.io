pkgname=nirmala-core
pkgver=0.9
pkgrel=33
pkgdesc="Nirmala system programs, init and login"
depends="nirmala-libc"
source="dist/nirmala-core-0.9-r33.tar.gz"
sha256="acc406ba6d8699a38a56969b974cc4727e4b7ad297674234fe82d8cda1292092"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
