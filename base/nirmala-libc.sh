pkgname=nirmala-libc
pkgver=0.1
pkgrel=62
pkgdesc="C library, dynamic linker, headers and startup files"
depends="nirmala-base"
source="dist/nirmala-libc-0.1-r62.tar.gz"
sha256="6b1d2a28ca86591d72a3ee52f72a132284569a1efe9688d19383011d67d94cbf"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
