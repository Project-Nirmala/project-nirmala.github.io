pkgname=nirmala-core
pkgver=0.1
pkgrel=62
pkgdesc="Nirmala system programs, init and login"
depends="nirmala-libc"
source="dist/nirmala-core-0.1-r62.tar.gz"
sha256="4ea93be181481b211700d1023e60bf7bc930f29702f26ae73bd8ccd414abcce8"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
