pkgname=sbase-bin
pkgver=0.9
pkgrel=36
pkgdesc="Portable Unix tools (sbase)"
depends="nirmala-libc"
source="dist/sbase-bin-0.9-r36.tar.gz"
sha256="6ff703a68274d02aa5c19cd5095aa1e93d5ca30aede682dccde3ff3c52642eca"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
